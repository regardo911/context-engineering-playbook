# Chapter 7: The handoff packet

## The step every homemade version skips

You already have a version of this: a scratchpad, a doc you keep meaning to update, four
paragraphs you paste into every fresh session.

The missing one: **the receiving session's first job is not to continue the work. It is to
check the packet against the repository and report what is stale.**

Skip that and you install one session's errors as the next one's starting premises,
compressed. Whatever would have let anyone notice is stripped out too. Verification is
cheap because the repository cannot lie.

## Two files, no command

`handoff.template.md` is the packet. Numbered items, always, because verification reports
per item and you need stable identifiers across sessions.

`handoff-verify.md` is the prompt you paste as the first message of the fresh session,
above the packet. It is the book's, verbatim, and its last two lines do most of the work:
without them the agent writes a dutiful report and then starts working, so you never read
it. Appendix A1 prints a shorter variant; this is the ch07 form the BUILD STEP names.

## After the report, do not type "carry on"

That sounds free and it undoes the pass, because it invites the model to reconstruct the
working state from vibes rather than from the artifact you just checked.

Update STALE items in place **in the file**, keeping their numbers. Promote any confirmed
assumption into Decisions with a note on how. Then send two lines:

```markdown
Packet updated: item __ corrected to __, item __ promoted to a decision
(confirmed by __).

Start with item __. Nothing else.
```

"Do item 13" beats "continue", and naming the item means that if the agent does something
else you find out immediately rather than three tool calls later. Those last two words
earn their place.

An assumption that came back STALE is not a small correction. It is a change to the
design, and it belongs at the top of the next-three list.

## Done when

A fresh session resumes real work without you re-explaining the project, and its
verification pass catches at least one stale item.

If your first three passes come back completely clean, either you are unusually
disciplined or your packet is too vague to be checkable. Look for a claim no command could
confirm, and rewrite it until one can.

## On your own project

Both files live in your repository, checked in. They are not configuration and they do not
belong under `.claude/`.

Do it once for real, at a boundary you were crossing anyway. Not a drill. Write the packet
**before** you cross your hand-off band, then `/clear`, paste the prompt, paste the packet,
and read the report before letting it do anything.

Once the shape has stabilized, `PreCompact` can write the skeleton to disk with the git
state filled in. Do not automate it before you know what yours needs.

One side effect worth having on purpose: writing the packet finds bugs. The assumptions
section makes you write down each thing you have been believing without checking.
