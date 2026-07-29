# Chapter 3: The bench

## Don't point this at a repository with uncommitted work

`bench/run.sh` runs these two lines inside **your** repository, once per trial:

```bash
git checkout --quiet bench-base -- .
git clean -qfd -e bench
```

The first discards uncommitted changes to tracked files. The second deletes untracked
files and directories. Together they will destroy work you have not committed, twenty
times in a row, without asking.

That pair is also the most important thing in the script: without it, trial two starts
from trial one's edits and every number after that is fiction. So it ships exactly as
printed and the warning lives here.

Commit first. Then tag `bench-base`.

![The bench pipeline, left to right. A task file feeds run.sh, which does six things in
order: reset to bench-base, git clean -e bench, copy the config, claude -p, git add -A -N,
git diff. Orange markers sit beside three of those six lines. The diffs feed judge.sh,
which grades constraint, correctness, scope and convention with one call each; that writes
scores.tsv, which score.sh turns into four pass rates shown as blanks. Underneath, the
three marked lines are named as the orderings that fail silently.](../../docs/images/bench-pipeline.png)

## The three orderings that fail silently

Two of these fail silently, which means the bench runs clean and measures nothing.

The `cp` sits **after** the reset. Move it above the loop and the reset reverts your
config before every trial, so A and B are byte-identical and the bench reports no
difference no matter what you changed.

The `-e bench` keeps the clean from deleting the directory you spent an afternoon
building, because `bench/` is untracked at `bench-base`.

The `git add -A -N` runs **before** the diff. `git diff` alone reports nothing for a task
whose deliverable is a file that did not exist, which is the shape of task 02.

`check.sh` proves all three offline, against the `orderflow` fixture, with a stub writer
standing in for `claude -p`.

## The commands

```bash
bench/run.sh <config-name> [trials]     # needs your own Claude Code
bench/judge.sh <run-dir>                # needs your own Claude Code
bench/score.sh <scores.tsv>             # runs bare
```

`run.sh` and `judge.sh` call `claude -p`. The trials cost you tokens and this repo does
not fake them: no simulated agent, no generated `scores.tsv`, no invented diff.

`score.sh` runs bare. Against the committed synthetic fixture:

```
$ bench/score.sh fixtures/scores.sample.tsv
constraint    50.0%  (3/6)
convention    33.3%  (2/6)
scope         66.7%  (4/6)
correctness   83.3%  (5/6)
```

That is arithmetic over a fixture written by hand to exercise the scorer. Not a result,
not a benchmark, not anybody's pass rate. The row order is undefined, by the way:
`awk`'s `for (d in n)` has no defined iteration order and the book hedges with "prints
something like". Sorting it would be a change to a printed script, so it stays.

## What ships here, and what does not

`rubric/constraint.md` is the book's, verbatim, and it is the only rubric the book prints.
`correctness.md`, `scope.md` and `convention.md` are written to the spec at ch03:238 and
each says so in its own header. Not the author's words.

`tasks/01-webhook-idempotency.md` is the book's, verbatim, and it is a **format demo**.
Tasks 02 and 03 are written to that format from prose descriptions.

All three tasks are invented, and that matters: a bench built on borrowed failures is
exactly the thing the book tells you not to build. Delete them. Yours come out of your own
transcripts.

`configs/` ships empty of configs. A starter `CLAUDE.md` from somebody else's repo is what
Appendix A opens by telling you not to paste.

## Done when

You have run the same task set twice, changing only the context configuration, and you
have two sets of four numbers with five trials behind each. You can say which dimension
moved, by how much, and whether the spreads overlap.

If your answer to "did it help" is "no detectable difference", the bench is working
correctly. That result is the most valuable experience it will give you, and it is the
reason most people never build one.

## On your own project

The whole directory goes in your repository at `bench/`, checked in and reviewed like code.

1. Copy `bench/` across, then `git tag bench-base` on a clean commit.
2. Harvest twenty tasks from `~/.claude/projects/`, one file each, one explicit boundary
   each. Twelve real ones beat twenty with eight fictions in them, as long as you remember
   your noise floor got worse.
3. Calibrate each rubric by hand against twenty diffs before you trust a number.
   `calibration-log.template.md` is where those go.
4. Fill in `BASELINE.template.md`, including the model. A delta measured across two
   different models is not a delta.

Twenty is the floor for a reason that is arithmetic rather than dogma: at ten tasks one
flip moves your score ten points, and run-to-run variation is comfortably that large on
its own.
