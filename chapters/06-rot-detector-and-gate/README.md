# Chapter 6: The rot detector and the gate

A detector tells you afterward. A hook stops something now.

## Look at your own transcripts before you parse them

The transcript format is an internal implementation detail, not a published contract, and
it will change under you.

```bash
ls ~/.claude/projects/
SESSION=~/.claude/projects/<your-project>/<session>.jsonl

jq -r '.type // "?"' "$SESSION" | sort | uniq -c | sort -rn
jq -r 'keys_unsorted | join(",")' "$SESSION" | sort | uniq -c | sort -rn
```

`rot-check.sh` greps for `"file_path"` and `"is_error"` because that is what the author's
transcripts use. If yours differ, change the two `grep` patterns and the script still
works. The durable part is the three questions, not the field names.

## Bring the session you marked in Chapter 1

It is the ideal first target because you already know the answer. If your detector does
not light up on that session, your detector is broken. Better than a synthetic first test.

## Run it

```bash
./rot-check.sh <session.jsonl> [reads] [failrun]
```

Two committed fixtures sit exactly at the documented boundaries. The clean one:

```
$ ./rot-check.sh fixtures/transcript-clean.jsonl 3 5
== repeated reads (>= 3) ==

== longest run of consecutive failed tool calls ==
4 (threshold 5) 

== referenced paths that do not exist on disk today ==
```

And the flagged one, which trips all three symptoms:

```
$ ./rot-check.sh fixtures/transcript-flagged.jsonl 3 5
== repeated reads (>= 3) ==
   4 src/webhooks/processor.ts

== longest run of consecutive failed tool calls ==
5 (threshold 5) <-- FLAG

== referenced paths that do not exist on disk today ==
  MISSING  src/webhooks/processor.ts
```

Both thresholds are arguments. Raise them to 9 and 9 and the same transcript reports
nothing, which is what you want when your own normal turns out to be four reads.

The gate:

```bash
./guard.sh < fixtures/hook-destructive.json     # prints a deny decision
./guard.sh < fixtures/hook-benign.json          # prints nothing, exits 0
```

That asymmetry is the whole point and everybody gets it backwards. Exit 0 with no output
means the hook has no decision to report, so the call continues through the normal
permission flow. **A silent hook is an abstention, not an approval.**

Keep the gate small. One test, one reason. The moment you add a second `if`, move the
logic into a script the hook calls. A gate that grows into a parser is something you have
to debug at the worst possible moment.

## Done when

Your detector catches a real rot event in your own transcripts that you did not notice
while it was happening. And your hook denies a command you deliberately try to run.

If it does nothing, check the executable bit first. A hook command that is not executable
fails silently, which is the one failure mode this chapter exists to prevent.

## Where it goes

| This repo | Your machine |
|---|---|
| `rot-check.sh` | anywhere on your path, or `bench/rot-check.sh` |
| `guard.sh` | `~/.claude/guard.sh`, then `chmod +x` |
| `settings.hooks.json` | merged into `.claude/settings.json` |
| the reset trigger | the `## Reset trigger` section of `bench/THRESHOLDS.md` |

The hooks block merges the same way the ch04 one does:

```bash
jq -s '.[0] * .[1]' ~/.claude/settings.json settings.hooks.json > /tmp/s.json \
  && mv /tmp/s.json ~/.claude/settings.json
```

Two strikes is the vendor's number and the threads' number, which makes it a good
hypothesis and a bad place to stop. Test whether three costs you anything.

Reset means `/clear` **plus a new prompt carrying what the failed attempts taught**. Most
people only hear the first half.
