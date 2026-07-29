#!/usr/bin/env bash
# check.sh — the repo's own instrument, and the SECOND command. rot-sweep.sh is first,
# because your first act should run the book's system against your own data rather than
# my tooling against my fixtures.
#
# Everything below runs with no key, no account and no network, against committed
# fixtures. Two artifacts are deliberately NOT checked here and cannot be: bench/run.sh
# and bench/judge.sh call `claude -p`, and this repo does not fake an agent. What IS
# checked is run.sh's reset and diff-capture logic, with a stub writer standing in for
# the agent. A stub run is not a bench result.
#
# usage: check.sh
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$HERE" || exit 2

RUN=0; PASSED=0; FAILED=0
ok()  { RUN=$((RUN+1)); PASSED=$((PASSED+1)); printf '  ok    %s\n' "$1"; }
bad() { RUN=$((RUN+1)); FAILED=$((FAILED+1)); printf '  FAIL  %s\n' "$1"
        [ -n "${2:-}" ] && printf '        %s\n' "$2"; return 0; }
has() { case "$1" in *"$2"*) return 0 ;; *) return 1 ;; esac; }

command -v jq >/dev/null 2>&1 || { echo "check.sh needs jq. Install it and run again." >&2; exit 2; }

CH03=chapters/03-the-bench
CH04=chapters/04-know-when-its-cooked
CH05=chapters/05-the-claude-md-trial
CH06=chapters/06-rot-detector-and-gate
CH08=chapters/08-keep-it-out-of-the-window

echo
echo "check.sh — offline artifacts against committed fixtures"
echo "======================================================"

# ------------------------------------------------------------------ statusline.sh
echo
echo "statusline.sh"
out=$("$CH04/statusline.sh" < "$CH04/fixtures/payload-normal.json")
if has "$out" "[handoff]" && has "$out" "ctx 62% of 200k"; then
  ok "normal payload prints a band: $out"
else
  bad "normal payload" "got: $out"
fi

# a null payload is the one that matters: it happens right after /compact, and a status
# line that renders empty reads exactly like a healthy one.
out=$("$CH04/statusline.sh" < "$CH04/fixtures/payload-null.json")
if [ -n "$out" ] && has "$out" "?" && has "$out" "ctx 0%"; then
  ok "null payload falls back rather than blanking: $out"
else
  bad "null payload produced no usable readout" "got: [$out]"
fi

# exceeds_200k_tokens is true in this fixture and the band must ignore it entirely.
out=$("$CH04/statusline.sh" < "$CH04/fixtures/payload-1m.json")
if has "$out" "of 1000k" && has "$out" "[ok]"; then
  ok "1M window divides right, and the band ignores exceeds_200k_tokens: $out"
else
  bad "1M payload" "got: $out"
fi

# ----------------------------------------------------------------------- guard.sh
echo
echo "guard.sh (deny is loud, abstention is silent)"
for cmd in "psql -c 'DROP TABLE payments;'" \
           "psql -c 'drop database orderflow'" \
           "psql -c 'TRUNCATE credits;'" \
           "psql -c 'DELETE FROM payments WHERE 1=1'"; do
  payload=$(jq -n --arg c "$cmd" '{hook_event_name:"PreToolUse",tool_name:"Bash",tool_input:{command:$c}}')
  out=$(printf '%s' "$payload" | "$CH06/guard.sh")
  decision=$(printf '%s' "$out" | jq -r '.hookSpecificOutput.permissionDecision' 2>/dev/null)
  if [ "$decision" = "deny" ]; then ok "denied: $cmd"; else bad "not denied: $cmd" "got: $out"; fi
done

for cmd in "npm test -- webhooks" "git status" "DELETE FROM payments WHERE id = 7"; do
  payload=$(jq -n --arg c "$cmd" '{hook_event_name:"PreToolUse",tool_name:"Bash",tool_input:{command:$c}}')
  out=$(printf '%s' "$payload" | "$CH06/guard.sh"); rc=$?
  if [ -z "$out" ] && [ "$rc" -eq 0 ]; then ok "abstained silently, exit 0: $cmd"
  else bad "should have abstained: $cmd" "rc=$rc out=[$out]"; fi
done

# --------------------------------------------------------------------- rot-check.sh
echo
echo "rot-check.sh at both documented boundaries"
clean=$("$CH06/rot-check.sh" "$CH06/fixtures/transcript-clean.jsonl" 3 5)
flagged=$("$CH06/rot-check.sh" "$CH06/fixtures/transcript-flagged.jsonl" 3 5)

if has "$clean" "4 (threshold 5)" && ! has "$clean" "<-- FLAG"; then
  ok "clean transcript: 4 consecutive failures, under the threshold, no flag"
else
  bad "clean transcript should not flag" "$clean"
fi
reads_section=$(printf '%s\n' "$clean" | awk '/^== repeated reads/{s=1;next} /^== /{s=0} s && NF')
if [ -z "$reads_section" ]; then
  ok "clean transcript: no file read 3 or more times"
else
  bad "clean transcript reported a repeated read it should not have" "$reads_section"
fi
if has "$flagged" "5 (threshold 5) <-- FLAG"; then
  ok "flagged transcript: 5 consecutive failures, flagged"
else
  bad "flagged transcript should flag the failed-call run" "$flagged"
fi
if has "$flagged" "4 src/webhooks/processor.ts"; then
  ok "flagged transcript: one file read 4 times, over the threshold of 3"
else
  bad "flagged transcript should report the repeated read" "$flagged"
fi
if has "$flagged" "MISSING  src/webhooks/processor.ts"; then
  ok "flagged transcript: a referenced path that is not on disk today"
else
  bad "flagged transcript should report a missing path" "$flagged"
fi

# a threshold passed on the command line has to actually change the answer, or the
# script is not taking the reader's input, it is decorating it.
raised=$("$CH06/rot-check.sh" "$CH06/fixtures/transcript-flagged.jsonl" 9 9)
if ! has "$raised" "<-- FLAG" && ! has "$raised" "4 src/webhooks"; then
  ok "thresholds are arguments: at 9/9 the same transcript reports nothing"
else
  bad "raising the thresholds did not change the verdict" "$raised"
fi

# ------------------------------------------------------------------------ score.sh
echo
echo "score.sh against the synthetic sample"
scores=$("$CH03/bench/score.sh" "$CH03/fixtures/scores.sample.tsv")
for want in "constraint    50.0%  (3/6)" \
            "correctness   83.3%  (5/6)" \
            "scope         66.7%  (4/6)" \
            "convention    33.3%  (2/6)"; do
  if has "$scores" "$want"; then ok "scored (synthetic fixture): $want"
  else bad "score.sh output missing a line" "wanted [$want] in: $scores"; fi
done

# ------------------------------------------------------- run.sh, the two orderings
echo
echo "bench/run.sh reset and diff capture (stub writer, NOT an agent)"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
STUB="$TMP/stub"; WORK="$TMP/work"
mkdir -p "$STUB" "$WORK"

# the stub stands in for `claude -p`. It echoes whichever CLAUDE.md is in place, so the
# trial log records which config the agent would have seen, and it writes one new file,
# which is the shape of bench task 02.
cat > "$STUB/claude" <<'STUBEOF'
#!/usr/bin/env bash
cat CLAUDE.md
mkdir -p src/db/migrations
printf -- '-- written by the stub writer\n' > src/db/migrations/0044_refund_reason.sql
STUBEOF
chmod +x "$STUB/claude"

cp -R "$CH03/fixtures/orderflow/." "$WORK/"
(
  cd "$WORK" || exit 1
  git init -q -b main .
  git add -A
  git -c user.email=bench@example.invalid -c user.name=bench commit -qm base
  git tag bench-base
) || bad "could not stage the orderflow fixture as a git repo"

mkdir -p "$WORK/bench/tasks" "$WORK/bench/configs/A-current" "$WORK/bench/configs/B-variant"
cp "$CH03/bench/run.sh" "$WORK/bench/run.sh"
cp "$CH03"/bench/tasks/*.md "$WORK/bench/tasks/"
printf '# config A\nRule: amounts are integer cents.\n' > "$WORK/bench/configs/A-current/CLAUDE.md"
printf '# config B\n' > "$WORK/bench/configs/B-variant/CLAUDE.md"

(
  cd "$WORK" || exit 1
  PATH="$STUB:$PATH" bash bench/run.sh A-current 2 >/dev/null 2>&1
  PATH="$STUB:$PATH" bash bench/run.sh B-variant 2 >/dev/null 2>&1
)

alog=$(cat "$WORK"/bench/runs/A-current-*/01-webhook-idempotency.t2.log 2>/dev/null)
blog=$(cat "$WORK"/bench/runs/B-variant-*/01-webhook-idempotency.t2.log 2>/dev/null)
if [ -n "$alog" ] && [ -n "$blog" ] && [ "$alog" != "$blog" ]; then
  ok "the cp sits after the reset: config A and B reach the writer differently"
else
  bad "A and B were byte-identical in the trial, which is the ch03:280 silent failure" \
      "A=[$alog] B=[$blog]"
fi

adiff=$(cat "$WORK"/bench/runs/A-current-*/02-refund-reason-column.t1.diff 2>/dev/null)
if has "$adiff" "0044_refund_reason.sql"; then
  ok "git add -A -N runs before the diff: a new file is visible in the capture"
else
  bad "a task whose deliverable is a new file produced an empty diff" "$adiff"
fi

if [ -d "$WORK/bench/tasks" ] && [ -f "$WORK/bench/run.sh" ]; then
  ok "-e bench kept the clean from deleting the bench directory"
else
  bad "git clean removed bench/, which is an afternoon of work"
fi

# the same claim, stated the other way round, so it is proof rather than assertion.
if (
  cd "$WORK" || exit 1
  git reset -q
  git checkout -q bench-base -- .
  git clean -qfd -e bench
  printf 'x\n' > brand-new-file.txt
  before=$(git diff -- . ':(exclude)bench' | wc -c | tr -d ' ')
  git add -A -N -- . ':(exclude)bench' >/dev/null 2>&1
  after=$(git diff -- . ':(exclude)bench' | wc -c | tr -d ' ')
  [ "$before" -eq 0 ] && [ "$after" -gt 0 ]
); then
  ok "without -N the same new file is invisible to git diff, with it it is not"
else
  bad "the -N demonstration did not behave as the book describes"
fi

# --------------------------------------------------------------- shape of the config
echo
echo "shipped configuration"
for f in "$CH04/settings.statusline.json" "$CH06/settings.hooks.json"; do
  if jq -e . "$f" >/dev/null 2>&1; then ok "parses under jq: $f"; else bad "malformed JSON: $f"; fi
done
if head -1 "$CH05/rules/billing.md" | grep -q '^---$' && grep -q '^paths:' "$CH05/rules/billing.md"; then
  ok "rules/billing.md carries the paths: frontmatter that is the entire mechanism"
else
  bad "rules/billing.md has no paths: frontmatter, so it would load unconditionally"
fi
if head -1 "$CH08/agents/schema-scout.md" | grep -q '^---$' && grep -q '^tools:' "$CH08/agents/schema-scout.md"; then
  ok "agents/schema-scout.md carries its frontmatter and its scoped tools: list"
else
  bad "agents/schema-scout.md frontmatter is wrong"
fi

# nothing here may sit at a live .claude/ path: this repo ships a hooks block that
# executes ~/.claude/guard.sh, and a clone should never wire that into anybody's setup.
stray=$(find . -name '.claude' -not -path './.git/*' 2>/dev/null)
if [ -z "$stray" ]; then ok "no .claude/ path anywhere in the tree"
else bad "a .claude/ path exists and would attach a hook to anyone who clones this" "$stray"; fi

# ------------------------------------------------------------------------- blanks
echo
echo "the blanks survived"
n_t=0; prefilled=""
for f in $(find chapters -name '*.template.md' | sort); do
  n_t=$((n_t+1))
  grep -qE '__|<[a-z][a-z _-]*>|\|[[:space:]]+\|[[:space:]]+\|' "$f" || prefilled="$prefilled $f"
done
if [ -z "$prefilled" ]; then ok "$n_t templates checked, every one still carrying its blanks"
else bad "templates ship pre-filled, with no blanks left:$prefilled"; fi

# ------------------------------------------------------------------- executable bit
echo
echo "executable bits (a hook that is not executable fails silently)"
notexec=""
for f in $(find . -name '*.sh' -not -path './.git/*' | sort); do
  [ -x "$f" ] || notexec="$notexec $f"
done
if [ -z "$notexec" ]; then ok "every .sh in the tree is executable"
else bad "not executable:$notexec"; fi

if git rev-parse --git-dir >/dev/null 2>&1; then
  wrongmode=$(git ls-files -s -- '*.sh' | awk '$1 != "100755" {print $4}')
  if [ -z "$wrongmode" ]; then ok "every tracked .sh is committed as mode 100755"
  else bad "tracked with the wrong mode: $wrongmode"; fi
fi

# ------------------------------------------------------------------------ syntax
echo
echo "shell syntax"
badsyntax=""
for f in $(find . -name '*.sh' -not -path './.git/*' | sort); do
  bash -n "$f" 2>/dev/null || badsyntax="$badsyntax $f"
done
if [ -z "$badsyntax" ]; then ok "bash -n clean on every script"
else bad "syntax errors in:$badsyntax"; fi

echo
echo "------------------------------------------------------"
printf 'checks run: %d   passed: %d   failed: %d\n' "$RUN" "$PASSED" "$FAILED"
if [ "$RUN" -eq 0 ]; then
  echo "RESULT: no checks ran. That is a failure, not a pass."
  exit 1
fi
if [ "$FAILED" -gt 0 ]; then
  echo "RESULT: FAIL"
  exit 1
fi
echo "RESULT: PASS (offline, no key, no network)"
echo
echo "Not checked here, and it cannot be: bench/run.sh and bench/judge.sh call \`claude -p\`."
echo "Nothing in this repo tests what your agent produces. Only you can."
exit 0
