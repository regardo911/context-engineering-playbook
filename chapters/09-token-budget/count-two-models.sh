#!/usr/bin/env bash
# count-two-models.sh — Chapter 9. The count_for function below is the book's, verbatim,
# including the `:?` guard. Without that guard an unset key returns an auth error, jq
# renders it as the word null, and the exit code is 0.
# This is the ONE artifact in the repo that needs a Console API key. A Pro or Max plan
# is not one (ch09:115). It makes two network calls and it cannot be run offline.
# usage: count-two-models.sh <file>   e.g. count-two-models.sh CLAUDE.md
set -uo pipefail

FILE="${1:?usage: count-two-models.sh <file-to-count, e.g. CLAUDE.md>}"
[ -r "$FILE" ] || { echo "count-two-models.sh: cannot read $FILE" >&2; exit 1; }

# Substitute whatever you actually run for the first id. Both are undated on purpose.
YOURS="${YOUR_MODEL:-claude-sonnet-5}"
REFERENCE="${REFERENCE_MODEL:-claude-fable-5}"

# The book's guard is the first line of count_for, below, and it is kept exactly as
# printed. It does not stop the run: count_for is called from inside a command
# substitution, so `:?` kills that subshell and nothing else. You get a loud line on
# stderr, an empty value on stdout, and exit 0, which is most of the failure the guard
# was written to prevent. GOTCHAS.md has the reproduction. Hoisting the same
# precondition to top level is what actually stops it.
: "${ANTHROPIC_API_KEY:?set this to a Console API key. A Pro or Max subscription is not one.}"

count_for () {
  : "${ANTHROPIC_API_KEY:?set this to a Console API key — a Pro/Max subscription is not one}"
  curl -s https://api.anthropic.com/v1/messages/count_tokens \
    --header "x-api-key: $ANTHROPIC_API_KEY" \
    --header "anthropic-version: 2023-06-01" \
    --header "content-type: application/json" \
    --data "$(jq -n --arg m "$1" --arg s "$(cat "$2")" \
      '{model:$m, system:$s, messages:[{role:"user",content:"ping"}]}')" \
  | jq -r '.input_tokens'
}

echo "your model:      $(count_for "$YOURS"     "$FILE")"
echo "reference model: $(count_for "$REFERENCE" "$FILE")"
echo
echo "A ratio near one means both models sit on the same side of the tokenizer"
echo "boundary and your older counts still transfer. Anything else is your"
echo "correction factor. Whether it is near one: unknown until you run this."
