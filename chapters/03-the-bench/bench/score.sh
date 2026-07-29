#!/usr/bin/env bash
# bench/score.sh — Chapter 3, step 7. The book prints this as a one-liner hardcoded to
# bench/runs/A-current-*/scores.tsv. The awk body below is that one-liner unchanged;
# only the path became an argument, so you can score any run you have.
set -uo pipefail

TSV="${1:?usage: score.sh <scores.tsv>}"
[ -r "$TSV" ] || { echo "score.sh: cannot read $TSV" >&2; exit 1; }

awk -F'\t' '{n[$1]++; if ($4 ~ /^PASS/) p[$1]++}
  END {for (d in n) printf "%-12s %5.1f%%  (%d/%d)\n", d, 100*p[d]/n[d], p[d], n[d]}' \
  "$TSV"
