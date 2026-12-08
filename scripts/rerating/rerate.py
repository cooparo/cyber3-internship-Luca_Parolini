#!/usr/bin/env python3
"""Second-coder check for the gap-analysis workbooks.

blind.csv holds a second, independent set of ratings for a random sample,
made by a generative AI tool (Claude Opus 5.5) without the workbooks.

ratings.csv is a transcription of the coverage, confidence and gap-type
columns of the three Drive workbooks, read on 3 December 2026.

Usage:
  rerate.py stats                      summary used in the Methodology chapter
  rerate.py sample [--frac F] [--seed S] > blind.csv
                                       stratified random sample to re-rate blind
  rerate.py score blind.csv            agreement between original and re-rating
"""
import argparse
import csv
import math
import random
import sys
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).parent
ORDINAL = ["FULL", "PARTIAL", "RELATED", "NONE"]
SCALE = ORDINAL + ["N/A"]


def load(name):
    with open(HERE / name, newline="") as f:
        return list(csv.DictReader(f))


def unit_id(r):
    return f"{r['framework']}|{r['domain']}"


def stats(_):
    rows = load("ratings.csv")
    by_analysis = defaultdict(list)
    for r in rows:
        by_analysis[r["analysis"]].append(r)

    print(f"Units: {len(rows)}")
    for a, rs in by_analysis.items():
        c = Counter(r["coverage"] for r in rs)
        print(f"  {a:8} n={len(rs):3}  " + "  ".join(f"{k}={c[k]}" for k in SCALE))

    print("\nGap types by coverage rating:")
    pairs = Counter((r["coverage"], r["gap_type"]) for r in rows)
    for (cov, gap), n in sorted(pairs.items(), key=lambda x: (SCALE.index(x[0][0]), x[0][1])):
        print(f"  {cov:8} {gap:18} {n}")

    print("\nConfidence recorded:")
    for f in dict.fromkeys(r["framework"] for r in rows):
        c = Counter(r["confidence"] or "(empty)" for r in rows if r["framework"] == f)
        print(f"  {f:18} " + ", ".join(f"{k}={v}" for k, v in c.items()))

    print("\nRatings that break the coding rules:")
    for r in rows:
        problem = None
        if r["coverage"] == "FULL" and r["gap_type"] != "No gap":
            problem = "FULL with a gap type"
        elif r["coverage"] != "FULL" and r["gap_type"] == "No gap":
            problem = "below FULL with No gap"
        elif r["coverage"] == "NONE" and r["gap_type"] == "Scope difference":
            problem = "NONE (in scope) but gap type says out of scope"
        elif r["coverage"] == "N/A" and r["gap_type"] != "Scope difference":
            problem = "N/A without Scope difference"
        if problem:
            print(f"  {r['framework']:18} {r['domain']}  {r['coverage']:8} {r['gap_type']:18} {problem}")


def sample(args):
    rows = load("ratings.csv")
    domains = {d["domain"]: d for d in load("domains.csv")}
    rng = random.Random(args.seed)
    picked = []
    for a in dict.fromkeys(r["analysis"] for r in rows):
        rs = [r for r in rows if r["analysis"] == a]
        picked += rng.sample(rs, math.ceil(args.frac * len(rs)))
    rng.shuffle(picked)

    out = csv.writer(sys.stdout)
    out.writerow(["unit", "framework", "domain", "name", "objective", "rerating", "gap_type", "note"])
    for r in picked:
        d = domains[r["domain"]]
        out.writerow([unit_id(r), r["framework"], r["domain"], d["name"], d["objective"], "", "", ""])


def alpha(pairs, metric):
    """Krippendorff's alpha for two coders and no missing values."""
    values = [v for p in pairs for v in p]
    n = Counter(values)
    total = len(values)
    if len(n) < 2:
        return float("nan")

    if metric == "nominal":
        def delta(c, k):
            return 0.0 if c == k else 1.0
    else:
        order = [v for v in ORDINAL if v in n]

        def delta(c, k):
            i, j = sorted((order.index(c), order.index(k)))
            s = sum(n[order[g]] for g in range(i, j + 1))
            return (s - (n[c] + n[k]) / 2) ** 2

    observed = sum(2 * delta(a, b) for a, b in pairs) / total
    expected = sum(n[c] * n[k] * 2 * delta(c, k) for c, k in combinations(n, 2)) / (total * (total - 1))
    return 1 - observed / expected


def score(args):
    original = {unit_id(r): r for r in load("ratings.csv")}
    with open(args.blind, newline="") as f:
        redo = [r for r in csv.DictReader(f) if r["rerating"].strip()]

    pairs = [(original[r["unit"]]["coverage"], r["rerating"].strip().upper()) for r in redo]
    for _, v in pairs:
        if v not in SCALE:
            sys.exit(f"Unknown rating {v!r}; use one of {SCALE}")

    agree = sum(a == b for a, b in pairs)
    ordinal = [(a, b) for a, b in pairs if a in ORDINAL and b in ORDINAL]
    print(f"Units re-rated: {len(pairs)}")
    print(f"Exact agreement: {agree}/{len(pairs)} ({agree / len(pairs):.0%})")
    print(f"Krippendorff's alpha, nominal, all five ratings: {alpha(pairs, 'nominal'):.3f}")
    print(f"Krippendorff's alpha, ordinal, FULL..NONE only (n={len(ordinal)}): {alpha(ordinal, 'ordinal'):.3f}")
    na = [(a, b) for a, b in pairs if "N/A" in (a, b)]
    print(f"Units with N/A in either rating: {len(na)}, of which agreeing: {sum(a == b for a, b in na)}")

    print("\nDisagreements:")
    for r, (a, b) in zip(redo, pairs):
        if a != b:
            print(f"  {r['unit']:30} original {a:8} re-rating {b}")


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(required=True)
    sub.add_parser("stats").set_defaults(func=stats)
    s = sub.add_parser("sample")
    s.add_argument("--frac", type=float, default=0.15)
    s.add_argument("--seed", type=int, default=20261203)
    s.set_defaults(func=sample)
    s = sub.add_parser("score")
    s.add_argument("blind")
    s.set_defaults(func=score)
    args = p.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
