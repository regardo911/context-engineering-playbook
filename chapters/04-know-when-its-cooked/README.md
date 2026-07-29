# Chapter 4: Know when the window is cooked

## The dumb question has an exact answer

*"How do you know context window is full or getting full?"*

`context_window.used_percentage`, in the JSON payload Claude Code already pipes to your
status line on stdin.

What no tool ships is the **threshold**. Every status line will show you 71%. None tells
you what to do at 71%.

## Run it

```bash
./statusline.sh < fixtures/payload-normal.json
```

Three fixtures, three things worth proving:

```
payload-normal.json  ->  Sonnet | ctx 62% of 200k [handoff] | 5h 18%
payload-null.json    ->  ? | ctx 0% of 200k [ok] | 5h 0%
payload-1m.json      ->  Fable | ctx 22% of 1000k [ok] | 5h 9%
```

The null one matters most. `current_usage` is null before the first API call and again
right after `/compact`, which is exactly when you look at the gauge to see how much room
you got back. Every field carries a `// 0` or `// "?"` fallback, because a status line
that crashes on a null renders as an empty bar, and an empty bar reads like a healthy one.

The 1M fixture has `exceeds_200k_tokens` set true and the band still reads `ok`. That
boolean is a fixed 200k threshold regardless of window size. On a million-token model it
fires at 20% fill and never stops. Wire it to your stop rule and you will stop at a fifth
of capacity every day until you stop believing your own gauge.

## The bands have your name on them

45, 60 and 75 are in the script because they are in the book, and the book is explicit:
*"deliberately not defaults you should keep. They are placeholders with your name on
them."* `THRESHOLDS.template.md` has three blank rows and a "Defended against" column,
and that column is the point.

## Bring the session you marked in Chapter 1

Find that session in `~/.claude/projects/`, find the turn you marked, read the input token
counts on the assistant turns around it, and divide by your window size. That is where your
agent went bad on real work, on a day you remember. If it sits below the watch band you
were planning to set, your bands are too high, and you learned that before spending an
afternoon on trials.

Then confirm on the bench: your task set from a clean session, then from one filled to
roughly 60%, then roughly 80%. Five trials each.

## Done when

At any moment you can state your fill percentage and your recent spend without guessing,
your status line agrees with `/context`, and your gauge crosses into `watch` **before** you
feel anything go wrong.

If the band changes only after you have noticed the degradation, your numbers are too high.

## Where it goes

| This repo | Your machine |
|---|---|
| `statusline.sh` | `~/.claude/statusline.sh`, then `chmod +x` |
| `settings.statusline.json` | merged into `.claude/settings.json` |
| `THRESHOLDS.template.md` | `bench/THRESHOLDS.md` |

Copy them by hand. There is no installer here on purpose: one would edit your live settings
file, and this repo does not touch it. If you want the merge done for you rather than by
you, that is one line and you can read it before you run it:

```bash
jq -s '.[0] * .[1]' ~/.claude/settings.json settings.statusline.json > /tmp/s.json \
  && mv /tmp/s.json ~/.claude/settings.json
```

The tilde in `settings.statusline.json` is unexpanded, exactly as the book prints it and
as the CLI's own bundled setup instruction writes it. Leave it alone.

If all you want is a percentage on your screen, install somebody else's status line and
skip most of this. Come back for the threshold.
