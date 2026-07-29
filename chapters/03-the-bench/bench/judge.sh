#!/usr/bin/env bash
# bench/judge.sh — Chapter 3, step 6, transcribed from the book character for character.
# It calls `claude -p`, so it is not offline and the trials cost you tokens.
# GOTCHAS.md documents a truncation this exact body can hit on a verbose judge.
# Grade one run directory, one dimension per judge call.
set -euo pipefail

RUN="${1:?usage: judge.sh <run-dir>}"

for dim in constraint correctness scope convention; do
  for diff in "$RUN"/*.diff; do
    task="$(basename "$diff" | cut -d. -f1)"
    trial="$(basename "$diff" | cut -d. -f2)"
    verdict=$(printf '%s\n\n--- TASK ---\n%s\n\n--- DIFF ---\n%s\n' \
      "$(cat "bench/rubric/${dim}.md")" \
      "$(cat "bench/tasks/${task}.md")" \
      "$(cat "$diff")" | claude -p --model claude-haiku-4-5 2>/dev/null | head -1)
    printf '%s\t%s\t%s\t%s\n' "$dim" "$task" "$trial" "$verdict" \
      >> "$RUN/scores.tsv"
  done
done
