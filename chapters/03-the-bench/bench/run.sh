#!/usr/bin/env bash
# bench/run.sh — Chapter 3, step 5, transcribed from the book character for character.
# It resets your working tree. Read the ch03 README before you point it anywhere real.
# Run every task N times under one context configuration.
set -euo pipefail

CONFIG="${1:?usage: run.sh <config-name> [trials]}"
TRIALS="${2:-5}"
OUT="bench/runs/${CONFIG}-$(date +%s)"
mkdir -p "$OUT"

for task in bench/tasks/*.md; do
  name="$(basename "$task" .md)"
  prompt="$(awk '/^# Prompt/{f=1;next} /^# Notes/{f=0} f' "$task")"
  for i in $(seq 1 "$TRIALS"); do
    git checkout --quiet bench-base -- .
    git clean -qfd -e bench
    cp "bench/configs/${CONFIG}/CLAUDE.md" ./CLAUDE.md
    claude -p "$prompt" > "$OUT/${name}.t${i}.log" 2>&1 || true
    git add -A -N -- . ':(exclude)bench' ':(exclude)CLAUDE.md'
    git diff -- . ':(exclude)bench' ':(exclude)CLAUDE.md' > "$OUT/${name}.t${i}.diff"
  done
done

echo "$OUT"
