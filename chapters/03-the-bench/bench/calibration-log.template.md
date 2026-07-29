<!-- calibration-log.template.md: repo-authored, from the notes format the book prints
     at ch03:174-187. Not a named DELIVERABLE in the book, but ch12's Day-6 block closes
     when you and the judge agree nine times in ten, and the twenty hand-grades have to
     live somewhere. One log per rubric. -->

# Judge calibration — <dimension> rubric

Grade twenty diffs yourself first. Write your verdicts down before you look at the
judge's, because otherwise you will talk yourself into agreeing with it.

| # | diff | mine | judge | agree? |
|---|------|------|-------|--------|
| 1 |      |      |       |        |
| 2 |      |      |       |        |

Agreement: __ / 20 = __%

Ship at roughly 90% or better. Below that, do not touch the judge. Every disagreement
below is a sentence missing from the rubric.

## Disagreements, and the sentence each one added

```
you: PASS   judge: FAIL   01-webhook-idempotency.t3
  -> added an optional field to the 202 body
  -> rubric never said whether additive changes count. It does now.
```

That block is the book's own example (ch03:184). Yours go under it, in the same shape.

Round 2 agreement after the rubric edits: __ / 20
