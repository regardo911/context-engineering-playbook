#!/usr/bin/env bash
# rot-sweep.sh — Chapter 6, step 4. The book prints the loop:
#
#     for f in ~/.claude/projects/*/*.jsonl; do
#       echo "--- $f"; ./rot-check.sh "$f" 3 5
#     done | less
#
# This is that loop with a ranked summary on top, so your worst session is the first
# thing you see instead of the thing you scroll to. The ranking is repo-authored. The
# three symptoms underneath it are the book's.
#
# Reads only files you already have. No key, no account, no network. Writes nothing.
#
# usage: rot-sweep.sh [projects-dir] [read-threshold] [fail-run-threshold]
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DETECTOR="$HERE/chapters/06-rot-detector-and-gate/rot-check.sh"
FIXTURES='chapters/06-rot-detector-and-gate/fixtures'

DIR="${1:-$HOME/.claude/projects}"
READS="${2:-3}"
FAILRUN="${3:-5}"

[ -x "$DETECTOR" ] || { echo "rot-sweep: $DETECTOR is missing or not executable" >&2; exit 1; }

TILDE='~'
tidy() { printf '%s' "${1/#$HOME/$TILDE}"; }
REL_DETECTOR='chapters/06-rot-detector-and-gate/rot-check.sh'

if [ ! -d "$DIR" ]; then
  echo "rot-sweep: no such directory: $(tidy "$DIR")"
  echo
  echo "Your Claude Code transcripts live in ~/.claude/projects, one directory per"
  echo "project, written as JSONL. If that path does not exist on this machine, pass"
  echo "the one that does. To see the shape of the output first:"
  echo
  echo "  ./rot-sweep.sh $FIXTURES"
  exit 0
fi

sessions=$(find "$DIR" -maxdepth 2 -name '*.jsonl' -type f 2>/dev/null | sort)

if [ -z "$sessions" ]; then
  echo "rot-sweep: no .jsonl transcripts under $(tidy "$DIR")"
  echo
  echo "Nothing to sweep yet. Work a session in Claude Code and come back. Meanwhile,"
  echo "the two committed fixtures sit at the detector's documented boundaries:"
  echo
  echo "  ./rot-sweep.sh $FIXTURES"
  exit 0
fi

echo "rot-sweep over $(tidy "$DIR")"
echo "thresholds: repeated read >= $READS, failed-call run >= $FAILRUN"
echo

rows=""
total=0
while IFS= read -r f; do
  total=$((total + 1))
  out=$("$DETECTOR" "$f" "$READS" "$FAILRUN" 2>/dev/null)
  r=$(printf '%s\n' "$out" | awk '/^== repeated reads/{s=1;next} /^== /{s=0} s && NF {print $1; exit}')
  fr=$(printf '%s\n' "$out" | awk '/^== longest run/{getline; print $1+0; exit}')
  ms=$(printf '%s\n' "$out" | grep -c '^  MISSING' || true)
  r=${r:-0}; fr=${fr:-0}; ms=${ms:-0}
  flag=" "
  if [ "$r" -ge "$READS" ] || [ "$fr" -ge "$FAILRUN" ]; then flag="FLAG"; fi
  rows="${rows}${flag}|${r}|${fr}|${ms}|$(tidy "$f")|${f}
"
done <<< "$sessions"

flagged=$(printf '%s' "$rows" | grep -c '^FLAG' || true)

printf '%-5s %6s %8s %8s  %s\n' "" "reads" "fail-run" "missing" "session"
printf '%s' "$rows" | sort -t'|' -k1,1r -k3,3nr -k2,2nr \
  | awk -F'|' 'NF>=5 {printf "%-5s %6s %8s %8s  %s\n", $1, $2, $3, $4, $5}'

echo
echo "$total sessions scanned, $flagged over a threshold."
echo
echo "Columns: the most times one file was read; the longest run of consecutive failed"
echo "tool calls; how many referenced paths are gone from disk. Read the top row first."
echo
if [ "$flagged" -gt 0 ]; then
  # the raw path, not the ~-abbreviated one: a tilde inside quotes does not expand
  worst=$(printf '%s' "$rows" | sort -t'|' -k1,1r -k3,3nr -k2,2nr | head -1 | cut -d'|' -f6)
  echo "Open the worst one in full:"
  echo "  ./$REL_DETECTOR \"$worst\" $READS $FAILRUN"
  echo
fi
echo "A flag is a symptom, not a verdict. Whether a flagged session was really rot,"
echo "and whether a file read six times needed to be: unknown, you have to look. If"
echo "every session here reads some file four times, four is your normal and your"
echo "threshold should be higher. Pass it as an argument and sweep again."
