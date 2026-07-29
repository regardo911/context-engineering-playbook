<!-- handoff.template.md: Chapter 7 step 1. Copy to handoff.md. Numbered items, always:
     verification reports per item, and you need stable identifiers across sessions. If
     item 4 is deleted, do not renumber 5 through 9. Gaps are free. -->

# Handoff — <repo> — session __

## Objective
1. __

## Non-goals
2. __
3. __

## State
4. Branch `__`, last commit `__`.
5. Files touched: __

## Decisions
6. __
   Why: __

## Assumptions NOT verified
7. __

## Already run
8. __
9. __

## Read these first
10. __
11. __

## Next three
12. __
13. __
14. __

---

**Never in the packet.** Failed attempts: carry the lesson instead, in positive form,
stated as a fact about the system with no wreckage attached. Anything unverified stated
in the narrative voice: it goes under assumptions, flagged, or you have built a machine
for laundering guesses into facts across session boundaries. Anything the receiving
session can read off disk. The conversation.

**Never rewrite it whole.** Update items in place and append. Whole-document rewriting
erodes precisely the details you wrote it for, and the erosion is invisible because
nothing is ever deleted on purpose.

The assumptions section should shrink over a feature's life. If verification comes back
clean three times running, shorten the packet.

---

## The author's, for shape only

The fifteen-item packet at ch07:219, about a service that does not exist. Copy the shape
and the numbering discipline. Do not copy a fact.

```markdown
# Handoff — orderflow — session 3

## Objective
1. Add idempotency keys to the webhook handler so retries from the processor
   do not double-credit an account.

## Non-goals
2. Not touching the retry backoff policy. Decided against it, see item 6.
3. Not migrating the legacy billing/ path in this piece of work.

## State
4. Branch `feat/webhook-idempotency`, last commit `a3f21c9`.
5. Files touched: src/webhooks/processor.ts, src/db/migrations/0043_idem.sql

## Decisions
6. Idempotency key is stored in a new table, not a column on payments.
   Payments rows are updated in place by two other code paths; a column
   there would be clobbered.

## Assumptions NOT verified
7. Assuming the processor sends the same Idempotency-Key header on retry.
   Read this in their docs. Have not observed it in a real retry.

## Already run
8. `npm test -- webhooks` green as of commit a3f21c9.
9. Migration applied on local only. Not on staging.

## Read these first
10. src/webhooks/processor.ts
11. src/db/schema.ts
12. docs/processor-webhooks.md

## Next three
13. Wire the key through from the header to the new table.
14. Backfill decision: do we need one? Ask before assuming no.
15. Integration test with a forced duplicate delivery.
```

No prose summary of what the code does. No account of the two approaches that failed. No
transcript.
