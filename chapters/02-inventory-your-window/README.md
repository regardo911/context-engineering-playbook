# Chapter 2: Inventory your window

## What you build

`context-inventory.md`: one real session's window, every line item sorted into
instructions, tools, conversation history and retrieved material, as percentages summing
to 100. Chapter 9 asks for this file again.

## The commands

```
/context
/context all
```

Neither is wrapped here and neither should be. `/context all` is the one that tells you
which specific skill descriptions and which specific tools cost what.

Step 6 wants one number no slash command gives you: the price of a document you are
considering pinning. That script lives in chapter 9, because pricing one file and
comparing two tokenizers are the same three lines:

```bash
../09-token-budget/count-two-models.sh <the file you are thinking of pinning>
```

Read its first line and ignore the second until Chapter 9. It needs a Console API key,
which a Pro or Max plan is not, and without one it exits 1 rather than printing `null`
and exiting 0.

Nothing else here is a script. The work is reading a grid and sorting it by hand.

## Done when

You can state, in percentages that sum to 100, what is occupying your window right now,
and point at the largest occupant you did not choose to put there.

If your project `CLAUDE.md` is not the biggest thing you personally control, you have an
unusual setup.

## On your own project

Copy `context-inventory.template.md` to `context-inventory.md` in a repo you actually
work in, so the numbers are the ones you actually pay.

Then stop. Do not start cutting. You have a list of line items and no way to tell which
of them are earning their seat, and the rule you are about to delete might be the only
thing keeping the agent out of your migrations. That is Chapter 3.
