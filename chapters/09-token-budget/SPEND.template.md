<!-- SPEND.template.md: Chapter 9 steps 3 and 6. Copy to bench/SPEND.md. A story, not a
     formula: a spreadsheet of per-token arithmetic is unreadable a week later. -->

# Spend model — <repo>, "<one repeatable workload>"

Billing world: __            (API-metered invoice, or a Pro/Max seat allowance)
Model: __                    Tokenizer generation recorded because Ch9 says so.
Trials: one run, __ turns.

On a subscription the units here are tokens and rate-limit percentage, not dollars. Your
cost of waste is hitting the limit at 3pm on a Thursday.

## Before

```
Startup ledger, paid on every request:  ______ x __ turns  = ______ tokens
Files re-read (rot-check.sh):           ______
Failed attempts retained:               __ failures at turn __, carried to turn __
New work (everything else):             the actual point of the session

/usage says:  __
/usage flags: __
```

## Per-technique attribution

| Change | From Ch | Effect on the same workload |
|--------|---------|-----------------------------|
|        |         |                             |
|        |         |                             |
| **Net**|         | **__**                      |

Apply the techniques one at a time. A bundle that helps tells you nothing about what to
keep.

## After, then the quality check

Re-measure on real work, not a re-enactment. Then bench it, __ trials:
constraint __% before, __% after. A cost reduction that cost you quality is not a win.

## Caching

Check your most-read file against the minimum cacheable length for your model **first**.
Below that floor nothing is cached and no error is returned. The floor for your model:
__ (verify it at the source; the book refuses a per-model table and so does this file).

Write costs 1.25x on the five-minute cache, 2x on the one-hour. A read costs about a
tenth. Break-even is one read, then two. Those ratios are durable. Prices are not, so do
not write one here.

---

## The author's, for shape only

From ch09:207 and ch09:234, about a service that does not exist.

```markdown
Startup ledger, paid on every request:  8,595 x 14 turns  = 120k tokens
Files re-read (rot-check.sh):           schema.ts x6, processor.ts x4
  -> ~34k tokens of material the agent had already seen
Failed attempts retained:               3 failures at turn 20, carried to 60
  -> paid on 40 subsequent requests
```

| Change                          | From Ch | Effect on the same workload      |
|---------------------------------|---------|----------------------------------|
| Trimmed CLAUDE.md               | 5       | startup ledger 8,595 -> 7,145    |
| Schema fetched via schema-scout | 8       | parent re-reads 6 -> 0           |
| Reset at 3 corrections          | 6       | failures carried 40 turns -> 6   |
| Cached the standing prefix      | 9       | cache-miss flag stopped firing   |
| **Net**                         |         | **fill at turn 14: 71% -> 44%**  |
