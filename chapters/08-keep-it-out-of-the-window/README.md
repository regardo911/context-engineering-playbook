# Chapter 8: Keep it out of the window

## What you build

A worker with a return contract, and a policy saying which of your artifacts get pinned
and which get fetched. Subagents put the work outside the window, retrieval puts the
material outside. Either way the parent stays small.

## The contract is the whole thing

A worker is only a saving if what comes back is small. Read 6,100 tokens, hand back 5,000
tokens of narrative, and you have paid for a second window to hold a paraphrase.

`agents/schema-scout.md` is the book's, verbatim. Three choices in it are deliberate.

The `tools:` list is a **scope, not a convenience**: a worker that cannot read application
code cannot come back with an opinion about it. That is the structural fix for a vague
brief and it beats asking for restraint.

The model is the smallest one that can do the job.

`source:` is in the contract, so that when two workers disagree you have something to
adjudicate with rather than two authoritative-looking claims.

And the `UNKNOWN:` escape hatch. Without an explicit failure format, a worker that cannot
answer will improvise something plausible and you will not be able to tell the
improvisation from the answer.

## The bill nobody mentions

Every subagent loads the full `CLAUDE.md` hierarchy on entry, so your instruction file is
paid **once per worker**, and that cost is invisible in the parent's gauge. Explore and
Plan skip the hierarchy entirely, which makes them the cheapest workers available.

## Run it

No script here. The chapter is an agent definition, a measurement, and a table.

```
/context          # in the parent, before delegating
/context          # again after the result comes back
```

The parent's fill should rise by roughly the size of the return, not the size of the
reading. Over about 2,000 tokens and your return contract is too loose.

Then bench the split, five trials, with and without the worker. That catches the failure
where a condensed return dropped the one detail the parent needed. A flat window with a
worse pass rate is not a win.

## Done when

The parent's fill stays close to flat while the delegated work completes, your bench shows
no loss on the affected task, and your agent reads the current version of a file rather
than a remembered one.

If the parent's fill jumped, read the return contract again. It is almost always the
contract.

## Where it goes

| This repo | Your machine |
|---|---|
| `agents/schema-scout.md` | `.claude/agents/<name>.md` |
| `RETRIEVAL.template.md` | `bench/RETRIEVAL.md` |

The agent file sits under a plain `agents/` directory here. See `GOTCHAS.md`. Rewrite it
for your own schema before you use it; it names files in a service that does not exist.

## When not to split

Split when you can name the fields you want back, and not before. Still saying "go look
into X and tell me what you find"? You are not delegating, you are hoping.
