#!/usr/bin/env python3
"""Compare the CIS Controls and NIST CSF 2.0 ratings with the official crosswalk.

cis_csf_refs.csv holds the CIS Controls v8.1 Informative References in the
NIST CSF 2.0 Reference Tool export, downloaded on 8 December 2026 from
https://csrc.nist.gov/extensions/nudp/services/json/csf/download?olirids=all

matches.csv is a transcription of the matching elements and coverage ratings
of the CIS v8.1 and NIST CSF 2.0 sheets of SecuraTrack_Gap_Analys. CIS
matching elements are reduced to control numbers. ST-01 is left out of the
element check because its CIS matching elements are described, not listed.

For every crosswalk pair (CIS safeguard, CSF subcategory) whose subcategory
was matched to at least one domain, the pair agrees if the safeguard's
control was matched to one of the same domains.

Usage:
  crosswalk.py
"""
import csv
import re
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).parent


def load(name):
    with open(HERE / name, newline="") as f:
        return list(csv.DictReader(f))


def expand(elements):
    """'GV.RM-01 to GV.RM-03, ID.AM-07' -> {'GV.RM-01', 'GV.RM-02', ...}"""
    out = set()
    for part in elements.split(","):
        part = part.strip()
        if not part:
            continue
        m = re.fullmatch(r"([A-Z]{2}\.[A-Z]{2})-(\d{2}) to \1-(\d{2})", part)
        if m:
            for n in range(int(m.group(2)), int(m.group(3)) + 1):
                out.add(f"{m.group(1)}-{n:02d}")
        else:
            assert re.fullmatch(r"[A-Z]{2}\.[A-Z]{2}-\d{2}", part), part
            out.add(part)
    return out


def main():
    domains = load("matches.csv")
    csf = {d["domain"]: expand(d["csf_elements"]) for d in domains}
    cis = {d["domain"]: set(d["cis_controls"].split()) for d in domains}
    rating = {d["domain"]: (d["csf_rating"], d["cis_rating"]) for d in domains}
    checked = [d["domain"] for d in domains if d["domain"] != "ST-01"]

    domains_of_sub = defaultdict(set)
    for d in checked:
        for s in csf[d]:
            domains_of_sub[s].add(d)

    pairs = load("cis_csf_refs.csv")
    agree, disagree, unplaced = [], [], []
    for p in pairs:
        control = p["cis_safeguard"].split(".")[0]
        where = domains_of_sub[p["csf_subcategory"]]
        if not where:
            unplaced.append(p)
        elif any(control in cis[d] for d in where):
            agree.append(p)
        else:
            disagree.append((p, sorted(where)))

    placed = len(agree) + len(disagree)
    print(f"Crosswalk pairs: {len(pairs)}")
    print(f"Subcategory not matched to any domain: {len(unplaced)}")
    print(f"Pairs placed in a common domain: {len(agree)}/{placed} "
          f"({100 * len(agree) / placed:.0f}%)")
    print("\nPairs not placed in a common domain:")
    for p, where in disagree:
        control = p["cis_safeguard"].split(".")[0]
        own = sorted(d for d in checked if control in cis[d]) or ["-"]
        print(f"  CIS {p['cis_safeguard']:<6} -> {p['csf_subcategory']}  "
              f"CSF in {', '.join(where)}; CIS control {control} in {', '.join(own)}")
    print("\nUnmatched subcategories:",
          ", ".join(sorted({p["csf_subcategory"] for p in unplaced})) or "-")

    print("\nDomains where the crosswalk links CIS safeguards to the CSF elements:")
    for d in checked:
        linked = sorted({p["cis_safeguard"] for p in pairs
                         if p["csf_subcategory"] in csf[d]},
                        key=lambda s: tuple(map(int, s.split("."))))
        if linked:
            print(f"  {d}  CSF {rating[d][0]:<8} CIS {rating[d][1]:<8} "
                  f"crosswalk: {' '.join(linked)}")


if __name__ == "__main__":
    main()
