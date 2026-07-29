# Chapter 12: The 30-day plan, and two numbers

## Two numbers, and the second one is the point

One answer survives contact with a skeptic and it is not an argument. It is the four pass
rates you wrote into `BASELINE.md` on day 7, and the four you get re-running the same
tasks on day 30.

Same task set, same four rubrics, one isolated judge per dimension, same trial count, same
model. Change any of those and you have measured a different thing.

## The files

`plan.md` is the thirty day blocks with every closing condition, ready to copy into a
calendar. `result.template.md` is the six-line page you would show somebody.

Copy the **Closes when** line into the calendar entry itself. A block that says "Day 6:
bench" gets skipped. A block that says "Day 6: you and the judge agree nine times in ten"
gets finished, because it can be finished.

No command in this chapter. Forty minutes with a calendar, and one bench run.

## Done when

Your bench shows a defended improvement over the Chapter 3 baseline, **or a defended
no-change**, and either way you can name which techniques moved which dimension.

Four triggers re-run the bench and nothing else does: the model changed, your context files
changed, you had a week where the agent felt wrong, or somebody wants you to adopt a
practice you doubt.

## There is no example delta here

Not in this repo and not in the book, for the same stated reason: a number on that page
would invite you to compare yours against a different repository, with different tasks and
a different rubric, which is meaningless in a way that feels meaningful.

## What to commit

```bash
git add bench/
```

Plus your `CLAUDE.md`, `.claude/rules/`, `.claude/agents/` and `.claude/settings.json`
changes. Untracked instruments do not survive a laptop.

The bench moves with you. On a new repository the runner, the judge and the rubrics all
transfer unchanged. Only the task set is repo-specific, and harvesting twenty new real
failures is an afternoon you now know how to spend.
