#!/usr/bin/env bash
# guard.sh — Chapter 6, step 5, transcribed from the book character for character.
# Its destination is ~/.claude/guard.sh, wired by settings.hooks.json. Silence is an
# abstention, not an approval, which is why the common path prints nothing.
# One test, one reason. Deny destructive DB commands outright.
input=$(cat)
cmd=$(jq -r '.tool_input.command // ""' <<<"$input")

if grep -qiE 'drop (table|database)|truncate |delete from .* where 1=1' <<<"$cmd"; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "Destructive database command blocked by guard.sh."
    }
  }'
fi
exit 0
