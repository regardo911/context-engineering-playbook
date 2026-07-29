#!/usr/bin/env bash
# rot-check.sh — Chapter 6, step 3, transcribed from the book character for character.
# The field names below are what the author's transcripts use. They are an internal
# implementation detail, not a published contract. Confirm yours first (ch06 README).
# Flag rot symptoms in one Claude Code session transcript.
# usage: rot-check.sh <session.jsonl> [read-threshold] [fail-run-threshold]
set -uo pipefail

SESSION="${1:?usage: rot-check.sh <session.jsonl> [reads] [failrun]}"
READS="${2:-3}"
FAILRUN="${3:-5}"

echo "== repeated reads (>= $READS) =="
grep -o '"file_path":"[^"]*"' "$SESSION" \
  | sed 's/.*"file_path":"//; s/"$//' \
  | sort | uniq -c | sort -rn \
  | awk -v n="$READS" '$1 >= n'

echo
echo "== longest run of consecutive failed tool calls =="
grep -o '"is_error":\(true\|false\)' "$SESSION" \
  | awk -v n="$FAILRUN" '
      /true/  { run++; if (run > max) max = run; next }
                { run = 0 }
      END     { printf "%d (threshold %d) %s\n", max, n,
                       (max >= n ? "<-- FLAG" : "") }'

echo
echo "== referenced paths that do not exist on disk today =="
grep -o '"file_path":"[^"]*"' "$SESSION" \
  | sed 's/.*"file_path":"//; s/"$//' | sort -u \
  | while read -r p; do [ -e "$p" ] || echo "  MISSING  $p"; done
