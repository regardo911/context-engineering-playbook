#!/usr/bin/env bash
# statusline.sh — Chapter 4, step 1, transcribed from the book character for character.
# Its destination is ~/.claude/statusline.sh. It is not there yet, and this repo will
# never put it there for you. See the ch04 README.
# The three band numbers are the author's placeholders, not recommendations.
# Reads the Claude Code status line payload on stdin.
set -uo pipefail
input=$(cat)

model=$(jq -r '.model.display_name // "?"'                        <<<"$input")
pct=$(  jq -r '.context_window.used_percentage // 0'              <<<"$input")
size=$( jq -r '.context_window.context_window_size // 200000'     <<<"$input")
five=$( jq -r '.rate_limits.five_hour.used_percentage // 0'       <<<"$input")

# YOUR bands. Defend them in bench/THRESHOLDS.md, then edit these three numbers.
band=ok
awk "BEGIN{exit !($pct >= 45)}" && band=watch
awk "BEGIN{exit !($pct >= 60)}" && band=handoff
awk "BEGIN{exit !($pct >= 75)}" && band=STOP

printf '%s | ctx %.0f%% of %dk [%s] | 5h %.0f%%' \
  "$model" "$pct" "$((size / 1000))" "$band" "$five"
