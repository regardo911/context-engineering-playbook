<!-- BASELINE.template.md: Chapter 3, step 8. Copy to bench/BASELINE.md and fill in.
     The model line is not optional: ch11 and B4 both turn on it, and a delta measured
     across two different models is not a delta. -->

# Baseline — <repo>

Config: A-current (my `CLAUDE.md` as it stands)
Trials per task: __
Tasks in the set: __        (how many were harvested from real failures: __)
Model: __
Judge model: __

| Dimension   | Pass rate | Passed / total |
|-------------|-----------|----------------|
| constraint  | __%       | __ / __        |
| correctness | __%       | __ / __        |
| scope       | __%       | __ / __        |
| convention  | __%       | __ / __        |

Spread across the five trials, constraint only: __ , __ , __ , __ , __

Judge calibration: agreed with me on __ of 20 hand-graded diffs.
Consistency spot-check: __% of diffs sent through the judge twice; disagreements: __

## What this is not

Not a target and not a grade. It is the number the next run gets compared against.
Whether __% constraint is good is not a question this file can answer, and it is not
a question anybody else's number can answer either.

## Re-take this when

- the model changed
- the context files changed materially
- the tool shipped a behavior change to compaction or the status-line contract
