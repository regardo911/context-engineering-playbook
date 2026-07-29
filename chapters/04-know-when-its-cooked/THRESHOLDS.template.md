<!-- THRESHOLDS.template.md: Chapter 4 step 6, with Chapter 6's reset trigger appended.
     Copy to bench/THRESHOLDS.md. Two rules in one file on purpose: they are the two that
     decide when you stop. -->

# Context thresholds — <repo>, <model>

A band with an empty "Defended against" column is a feeling with a percent sign on it.

| Band     | Fill  | What I do                                        | Defended against |
|----------|-------|--------------------------------------------------|------------------|
| watch    | __%   | Stop starting new subtasks. Finish the current one. | ________________ |
| hand off | __%   | Write the Ch7 packet now, while I still can.      | ________________ |
| stop     | __%   | New session. Do not negotiate.                    | ________________ |

Reviewed after: any model change, any CLAUDE.md trial, any month with a false-done
incident.

## Reset trigger

```markdown
Reset when EITHER fires:
- Corrections: __ on the same issue in one session.
  Defended: ______________________________________
- Detector: rot-check.sh reports a failed-call run >= __ on the live session.

Reset means: /clear, then a new prompt that carries forward what the failed
attempts taught. Not /clear and start over from the original prompt.
```

## Two facts this table depends on

Fill is input tokens only: input plus cache creation plus cache read, output excluded.

`exceeds_200k_tokens` is a fixed 200k threshold regardless of window size. Never wire it
to the stop band.

---

## The author's bands, for shape only

From ch04:226. The numbers 45, 60 and 75 are the ones shipped in `statusline.sh`, and the
book calls them *"placeholders with your name on them."* Read the right-hand column.

| Band     | Fill  | What I do                                        | Defended against |
|----------|-------|--------------------------------------------------|------------------|
| watch    | 45%   | Stop starting new subtasks. Finish the current one. | Constraint 62% -> 58% between clean and 60% fill; inside noise but trending |
| hand off | 60%   | Write the Ch7 packet now, while I still can.      | Constraint 62% -> 51% at 80% fill, five trials, spreads do not overlap |
| stop     | 75%   | New session. Do not negotiate.                    | Two false-done incidents logged above 70%; correctness claims unreliable |
