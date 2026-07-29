# Chapter 9: The token budget

## Say which billing world you are in first

It invalidates most of the advice in this genre.

API-metered, and every token has a price that adds up to an invoice. Pro or Max, and your
marginal cost for the next thousand tokens is not a dollar figure at all. You draw against
a rolling five-hour allowance and a weekly one. Those are the `rate_limits` fields your
status line has been showing since Chapter 4. Your cost of waste there is hitting the
limit at 3pm on a Thursday, which is worse than money because you cannot buy your way out
until the window rolls.

`SPEND.template.md` asks for it on line one.

## The one artifact here that needs a key

```bash
./count-two-models.sh <file>
```

A Console API key in `ANTHROPIC_API_KEY`. **A Pro or Max plan does not give you one.**
Without it:

```
count-two-models.sh: line 23: ANTHROPIC_API_KEY: set this to a Console API key. A Pro or Max subscription is not one.
```

Exit 1. That is the point of the guard: an unset key makes the API return an auth error,
`jq` renders it as the word `null`, and you get no clue and a zero exit. `GOTCHAS.md` has
the reproduction, because the book's own version of that guard does not stop the script.

Run it against your own `CLAUDE.md` before comparing any two measurements. Newer models
use a tokenizer that produces roughly 30% more tokens for the same text. Change models
mid-experiment and your before-and-after measures the tokenizer, not your technique,
because the two effects are about the same size.

```bash
YOUR_MODEL=<what you run> ./count-two-models.sh CLAUDE.md
```

## Run the attributor you already have first

```
/usage        # aliased /cost; press d or w for the last day or week
```

What it cannot do is attribute a change to **your** technique. It holds no before. You do,
and that is the deliverable.

## Done when

You have a before and an after for identical work, in the units of your billing world, and
you can attribute the difference to named techniques rather than to a general improvement.

Then sanity-check on the bench, five trials. A cost reduction that cost you quality is not
a win, and the Chapter 5 scorecard will tell you which cut did it.

`SPEND.template.md` goes to `bench/SPEND.md`.
