# Chapter 5: Put every rule on trial

Nothing truncates your `CLAUDE.md`. The 200-line figure is a target. The hard cap belongs
to a different file: `MEMORY.md` loads the first 200 lines or the first 25KB, whichever
comes first, and silently drops the rest.

So the cost of a long instruction file is adherence, not truncation, and the question is
never "is this true and useful?" Almost everything in your file is. It is whether a rule is
worth what it costs the rules around it.

## Free wins before you spend a trial

```
/doctor
```

Thirty seconds, typically the easiest 20%, no bench time. What it cannot tell you is
whether a rule **works**. That is the rest of the chapter.

## What you build

`bench/SCORECARD.md`: one row per rule, one number per row, and the zero that got each
deleted rule deleted. Trial one rule at a time, and triage first so the trials land on the
suspects rather than the obvious keeps.

## The rung, before the rule

![A decision graph for where a rule belongs. Four questions in sequence, each with a yes
branch. Could a machine check this? goes to a lint rule, compiler flag or CI check. Is one
violation unacceptable? goes to a PreToolUse hook in .claude/settings.json. Is it a team
non-negotiable? goes to managed policy, which cannot be opted out of. How often is it
relevant? fans out three ways: one directory to .claude/rules/ with paths frontmatter,
this whole repo to ./CLAUDE.md, every repo you open to ~/.claude/CLAUDE.md. The caption
reads: writing the same rule a third time, louder, means the wrong rung.](../../docs/images/where-a-rule-goes.png)

A `CLAUDE.md` line is influence: it is delivered as a user message after the system
prompt, and it counts for about as much as typing "please don't touch the migrations" at
the start of a session. A path-scoped rule is the same influence, delivered only when
relevant. A `PreToolUse` hook is enforcement, and Chapter 6 builds it.

`rules/billing.md` is the book's, verbatim. The `paths:` frontmatter is the entire
mechanism. A rule file without it loads unconditionally and looks identical in your editor.

If you are writing the same rule more forcefully for the third time, you are on the wrong
rung.

## The one-file fix, and its precondition

If you maintain a `CLAUDE.md` and an `AGENTS.md`, Claude Code has been reading only the
first. Import it with `@AGENTS.md`, or symlink:

```bash
ln -s AGENTS.md CLAUDE.md
```

That fails for exactly the person this section is for:

```
ln: CLAUDE.md: File exists
```

Move or delete `CLAUDE.md` first, after salvaging anything worth keeping. Either fix saves
you a maintenance burden, not tokens.

## Done when

Every rule remaining in your file has a number next to it in the scorecard, and you can
say what happens to your constraint pass rate without it. Your file is smaller than it was
this morning.

If nothing got cut, either you have an unusually disciplined file or your bench is not
sensitive enough to detect what your rules do. The second is much more common.

## Where it goes

| This repo | Your machine |
|---|---|
| `rules/billing.md` | `.claude/rules/<name>.md`, with its own `paths:` |
| `SCORECARD.template.md` | `bench/SCORECARD.md` |

It sits under a plain `rules/` directory here rather than `.claude/rules/`. `GOTCHAS.md`
explains why.

When a rule comes back with a zero, do not delete it reflexively. Ask whether it was a
prohibition that should have been a standard. "Write code that reads like the surrounding
code" is shorter than a list of prohibitions and correct in more situations. Rewrite it
that way and trial it again.
