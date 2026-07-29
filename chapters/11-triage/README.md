# Chapter 11: When this is the wrong answer

This chapter argues against the other ten, and the artifact it produces is a routine for
deciding that the other ten do not apply.

"Context rot" has become an explanation that absorbs every complaint, and an explanation
that fits every observation is a way of not investigating.

## Two files, both short, both written once

`TRIAGE.template.md` is four questions ordered cheapest-first, each with a command behind
it. Run them **before** you touch a context file. `BUDGET.template.md` is a weekly cap with
a named consequence, because a cap with no consequence is a wish.

The routine ends in "this is not a context problem" more often than anywhere else. Only
question 3 sends you back into the book. A tool that mostly tells you it does not apply is
a good tool.

## The fourth rung

![A decision graph for where a rule belongs. Four questions in sequence, each with a yes
branch. Could a machine check this? goes to a lint rule, compiler flag or CI check. Is one
violation unacceptable? goes to a PreToolUse hook in .claude/settings.json. Is it a team
non-negotiable? goes to managed policy, which cannot be opted out of. How often is it
relevant? fans out three ways: one directory to .claude/rules/ with paths frontmatter,
this whole repo to ./CLAUDE.md, every repo you open to ~/.claude/CLAUDE.md. The caption
reads: writing the same rule a third time, louder, means the wrong rung.](../../docs/images/where-a-rule-goes.png)

Chapter 5 gave you three rungs. The fourth sits outside the book entirely and is
frequently the right one: **if the constraint is mechanically checkable, put it in the
toolchain instead of the context.**

A rule about not using `any` is a compiler flag, not a `CLAUDE.md` line.

What is left after that filter is the good stuff: things that are true but not checkable.

## Done when

You correctly triage a failure that is **not** a context problem, and you do not spend an
afternoon rewriting a file that was never the cause.

The routine has to produce at least one "this is not a context problem" exit in its first
month, or you are not being honest with it.

Both files go to `bench/`, next to the thresholds and the scorecard, so they are in the
directory you open when something feels wrong. Not a notes app.

## The two things no context file fixes

Sometimes the codebase is the problem, and the tell is that each version of your rule is
longer than the last. You cannot write down a rule nobody on your team could state. Go
have the argument first.

And the bench measures four dimensions on tasks that finish in minutes, all with fast
feedback. Reading a rising constraint pass rate as evidence that your architecture is
healthy is a category error no measurement discipline protects you from.
