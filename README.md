# Context Engineering: the playbook repo

**Stop guessing why your agent got worse. In one afternoon you can have real numbers on
your own sessions: what your context is costing you, which of your rules have earned their
place, and exactly when a good session went bad. Eleven instruments, one folder per
chapter, every one of them pointed at your work instead of somebody's benchmark.**

In plain English: the instructions and files you feed Claude Code can quietly work against
it, and this repo helps you prove it either way using your own transcripts. You don't need
to know what a bench, context rot or a `PreToolUse` hook is yet. Pick your line below and
each chapter folder teaches its piece as you reach it.

![Diagram of the repository's structure. Chapter 3, the bench, sits at the top left and
eight orange arrows fan out from it to chapters 4, 5, 6, 8, 9, 10, 11 and 12, under the
caption "every other chapter is gated on it". Along the bottom, two containers divide the
artifacts: "in your configuration" holds CLAUDE.md, .claude/rules/, .claude/agents/ and
.claude/settings.json, while "in your repository" holds the bench directory.](docs/images/system.png)

The companion repository to *Context Engineering: The 30-Day Claude Code Playbook*, from
[youcanbuildthings.com](https://youcanbuildthings.com).

[![check](https://github.com/regardo911/context-engineering-playbook/actions/workflows/ci.yml/badge.svg)](https://github.com/regardo911/context-engineering-playbook/actions/workflows/ci.yml)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

## Start here

Pick the line that sounds like you. Almost everything here runs with no key and no
account. The two exceptions are Chapter 3's bench and `count-two-models.sh`, called out
where they come up and listed in full [further down](#what-you-need-to-run-this).

### "Just show me something, on my own machine, right now"

Two minutes. No key, no account, no network, and it writes nothing. This reads the Claude
Code transcripts already sitting on your disk and ranks your worst sessions first:

```bash
git clone https://github.com/regardo911/context-engineering-playbook.git
cd context-engineering-playbook
./rot-sweep.sh
```

That is Chapter 6, step 4. It swept 390 sessions in about 40 seconds on the machine this
was built on.

The same command against the two committed fixtures, reproducible exactly:

```
$ ./rot-sweep.sh chapters/06-rot-detector-and-gate/fixtures
rot-sweep over chapters/06-rot-detector-and-gate/fixtures
thresholds: repeated read >= 3, failed-call run >= 5

       reads fail-run  missing  session
FLAG       4        5        1  chapters/06-rot-detector-and-gate/fixtures/transcript-flagged.jsonl
           0        4        0  chapters/06-rot-detector-and-gate/fixtures/transcript-clean.jsonl

2 sessions scanned, 1 over a threshold.
```

Both thresholds are arguments, because your normal is not mine. If every session you have
reads some file four times, then four is your baseline and six is your threshold:
`./rot-sweep.sh ~/.claude/projects 6 5`.

A flag is a symptom, not a verdict: open the session it names and see. The chapter that
fixes what you find is one row away in [the map below](#the-chapters).

### "I'm working through the book"

Start at [Chapter 2](chapters/02-inventory-your-window/) and work forward. Chapter 1
produces no file: its three-minute diagnostic marks a turn in a transcript you already
have, and Chapters 4 and 6 ask you to bring that session back. That is why there is no
`01-` folder.

Do Chapter 3 before you skip ahead. The book's own verdict on it: *"the least exciting
chapter in the book and every other chapter is gated on it."* It is also the one place you
need more than the files on your disk. The bench runs trials through your own Claude Code,
and those trials cost you tokens. Everything else here runs bare.

### "I finished the book and I just want the files"

Go straight to [what goes where](#what-goes-where). Every artifact is here under the
book's own name, the five shell scripts transcribed character for character, and every
template still carrying its blanks.

## What goes where

Copy what you need into your own project. Each chapter README repeats its destination and
the exact command.

| Chapter | Copy this | To here, on your machine |
|---|---|---|
| 4 | `chapters/04-know-when-its-cooked/statusline.sh` | `~/.claude/statusline.sh` |
| 4 | `chapters/04-know-when-its-cooked/settings.statusline.json` | merged into `.claude/settings.json` |
| 5 | `chapters/05-the-claude-md-trial/rules/billing.md` | `.claude/rules/<name>.md` |
| 6 | `chapters/06-rot-detector-and-gate/guard.sh` | `~/.claude/guard.sh` |
| 6 | `chapters/06-rot-detector-and-gate/settings.hooks.json` | merged into `.claude/settings.json` |
| 8 | `chapters/08-keep-it-out-of-the-window/agents/schema-scout.md` | `.claude/agents/<name>.md` |
| 2, 4, 5, 7, 8, 9, 10, 11, 12 | every `*.template.md` | `bench/` in your own repository, filled in |

`chmod +x` anything you copy. A hook command that is not executable fails silently, which
is the one failure mode Chapter 6 exists to prevent.

Your transcripts live at `~/.claude/projects/`, one JSONL directory per project. That is
what `rot-sweep.sh` reads.

## The chapters

Chapter 3 is the hinge. Build the bench first and the nine chapters after it have
something to measure against; skip it and you are back to opinions.

| Chapter | What you build | The command | Success looks like |
|---|---|---|---|
| [02 inventory your window](chapters/02-inventory-your-window/) | `context-inventory.md`, four buckets, percentages summing to 100 | `/context all`, by hand | you can name the largest occupant you did not choose to put there |
| [03 the bench](chapters/03-the-bench/) | 20 tasks, 4 rubrics, runner, judge, `BASELINE.md` | `bench/run.sh <config> [trials]` | two sets of four numbers, five trials each, and you can say whether the spreads overlap |
| [04 know when it's cooked](chapters/04-know-when-its-cooked/) | a status line, and three thresholds you can defend | `./statusline.sh < payload.json` | your gauge crosses into watch before you feel anything go wrong |
| [05 the CLAUDE.md trial](chapters/05-the-claude-md-trial/) | a smaller instruction file, and a scorecard behind every surviving rule | `/doctor`, then bench runs | every remaining rule has a number next to it |
| [06 rot detector and gate](chapters/06-rot-detector-and-gate/) | `rot-check.sh` and a `PreToolUse` gate | `./rot-check.sh <session.jsonl> [reads] [failrun]` | it flags a real event you did not notice, and the hook denies a command you try on purpose |
| [07 handoff packet](chapters/07-handoff-packet/) | a numbered packet, and the verification prompt that consumes it | no command; three files and a habit | a fresh session resumes real work and its verification catches a stale item |
| [08 keep it out of the window](chapters/08-keep-it-out-of-the-window/) | a worker with a return contract, and a retrieval policy | `/context` before and after delegating | parent fill rises by the size of the return, not the size of the reading |
| [09 token budget](chapters/09-token-budget/) | a spend model with per-technique attribution | `./count-two-models.sh <file>` | a before and an after for identical work, in your billing world's units |
| [10 team bundle](chapters/10-team-bundle/) | a one-page production-context bundle, and an ownership table | no command; break one line on purpose | a line you deliberately staled gets caught rather than trusted |
| [11 triage](chapters/11-triage/) | the routine that tells you none of this applies | no command; four questions | you correctly triage a failure that is not a context problem |
| [12 thirty-day plan](chapters/12-thirty-day-plan/) | the plan on your calendar, and a six-line result page | `bench/run.sh`, one more time | a defended delta, or a defended no-change |

## What you need to run this

Most of what is here runs on a laptop with no key, no account and no network. Which tier
you are in decides what you can do in the next ten minutes:

| Tier | What it needs | Which artifacts |
|---|---|---|
| **Runs bare** | no `.env`, no key, no account, no network | `rot-sweep.sh`, `rot-check.sh`, `statusline.sh`, `guard.sh`, `score.sh`, `check.sh`, every template, every fixture, CI |
| **Needs your own Claude Code** | the paid tool you bought the book to use | `bench/run.sh`, `bench/judge.sh` |
| **Needs a Console API key** | a key from the Console. A Pro or Max plan is not one | `count-two-models.sh` |

`run.sh` and `judge.sh` are the two exceptions and they are the honest part. They call
`claude -p`, the trials cost you tokens, and this repo does not fake them: no simulated
agent, no generated `scores.tsv`, no invented diff or verdict. **Nothing here tests what
your agent produces. Only you can, on your own work, and that is the whole argument of the
book.**

So `check.sh` cannot cover those two. What it does prove about `run.sh` is its reset and
diff-capture logic, offline, against a committed fixture, with a stub writer standing in
for the agent. A stub run is not a bench result.

## Why nothing here sits at a live `.claude/` path

This repo ships a hooks block that executes `~/.claude/guard.sh`. A tracked
`.claude/settings.json` would attach a command hook to anybody who opened the clone in
Claude Code, pointing at a script that may not exist on their machine. So the config
artifacts sit under plain directory names and you copy them yourself. `GOTCHAS.md` has the
reasoning.

It is also not a starter kit, and the book is the reason why. There is no filled-in
`CLAUDE.md` to paste, no recommended threshold, no pre-answered scorecard. Appendix A
opens with *"Do not paste any of this"*, and the reason is what the book spends a chapter
measuring: a file full of rules that are true, that nobody trialled, and that dilute each
other. The blank is the point. Your number goes in it.

## Before you run the bench

`bench/run.sh` runs `git checkout bench-base -- .` and `git clean -qfd -e bench` inside
**your** repository, once per trial. Don't point it at a tree holding uncommitted work you
care about. [Chapter 3](chapters/03-the-bench/) walks the setup first.

## Checks

```bash
./check.sh
```

Second command, not first, on purpose. Your first act should run the book's system against
your own data rather than my tooling against my fixtures.

It runs every genuinely offline artifact against its committed fixtures, reports how many
checks ran and passed, and exits non-zero if any fail or if zero ran. CI runs the same file
on a machine that is not the author's, which is what makes the "runs bare" claim above
worth anything.

Things that bit during the build, with the command output that proves each one, are in
[GOTCHAS.md](GOTCHAS.md).

## Contributing

Fixes welcome, features are out of scope. [CONTRIBUTING.md](CONTRIBUTING.md) explains why
in about a hundred words.

## License

MIT. See [LICENSE](LICENSE).

Educational software that accompanies the book. Provided as-is, with no warranty.
