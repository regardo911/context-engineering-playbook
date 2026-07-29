# Chapter 10: The team bundle

Storing context is solved; it is a file. Keeping it true is not. Old information is worse
than nothing. Nothing makes the agent go look; a stale fact makes it confident instead.

## What you build

A one-page production-context bundle scoped to **one** upcoming change, and an ownership
table where every row names an owner, an update trigger, and a check that would fail.

The bundle is worth exactly as much as the material in it that is **not in the repo**. If
it runs longer than a page you have started including things the agent could have found.

## Then break it on purpose

Edit one line to be wrong. Something specific: change a retry count from three to five.
Run a task that depends on it.

Does the agent catch it, or build on a false premise? If it builds on it, that line has no
verification path, and it either needs the check that would catch it or it needs to leave.

## The trap that will waste your afternoon

Auto memory is machine-local. Those files are not shared across machines, so a team bundle
built on it works for you, demos fine, and does not exist for anybody else. Team context
lives in exactly three places, all checked in or deployed:

| Surface | Path | What belongs there |
|---|---|---|
| Project | `./CLAUDE.md` or `./.claude/CLAUDE.md` | most things, reviewed like code |
| Path-scoped | `.claude/rules/*.md` with `paths:` | anything about one directory |
| Managed policy | an OS path, deployed rather than committed | rules where an individual opt-out would be an incident |

Managed policy cannot be excluded by individual settings, which is why it is the team
surface and why it is wrong for style preferences. Use it for anything else and you have
created a file a hundred developers cannot fix and one platform team maintains forever.

## Done when

A second person's agent produces work consistent with yours from the same bundle, and your
deliberately staled line gets caught rather than trusted.

If the staled line sailed through, fix that before you roll this out to anyone. Then bench
it, with and without, five trials. A team artifact deserves the same trial as a personal
one and gets it less often, because nobody wants to be the person who measured the shared
document.

## Where it goes

Both templates go in your repository, next to the code they describe rather than in a docs
folder. A doc in a folder is the first thing that goes stale.

## The limit this chapter does not fix

Some context is not missing from the window. It is not written down anywhere, by anyone,
and a lot of it is not writable. A bundle narrows that gap. It does not close it.
