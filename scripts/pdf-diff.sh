#!/usr/bin/env bash
# Word-level diff of the text of two PDFs.
# Usage: scripts/pdf-diff.sh old.pdf new.pdf > changes.diff
# Removed words appear as [-word-], added words as {+word+}.
set -euo pipefail

old=$1
new=$2
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# Extract text and drop lines that change on every build without being
# content: running headers, bare page numbers, table-of-contents leaders.
extract() {
  pdftotext "$1" - \
    | grep -v -E '^(Internship Report|Cyber Security) ' \
    | grep -v -E '^[0-9ivxA-Z]{1,5}$' \
    | grep -v -E '(\. ){4,}' \
    | sed 's/[[:space:]]\+$//' \
    | cat -s
}

extract "$old" > "$tmp/old.txt"
extract "$new" > "$tmp/new.txt"

git diff --no-index --word-diff=plain --unified=1 "$tmp/old.txt" "$tmp/new.txt" \
  | sed '1,4d' || true
