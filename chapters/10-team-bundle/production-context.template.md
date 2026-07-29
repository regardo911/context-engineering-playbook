<!-- production-context.template.md: Chapter 10 step 2. One page, hard limit. If it does
     not fit, you have included derivable material. -->

# Production context — <the one thing about to be touched>
Scope: changes to __. Not general system context.

- __                                                          [verified: __, __]
- __                                                          [verified: __, __]
- __                                                          [verified: __, __]

The useful date is **when somebody last checked it was still true**, not when it was
written. A fact with a date can be evaluated. A fact without one is uniformly
true-looking, which is what makes stale context worse than absent context.

**In:** runtime behavior the repository cannot show. Error rate and what normal looks
like. The last two incidents. Which downstream consumers parse which fields. The retry
semantics the vendor actually uses, as opposed to what their docs claim. The one alert on
this path and its threshold.

**Out:** everything about the rest of the system, full log dumps, the general
architecture, and anything the agent can read out of the repository itself.

Auto memory cannot carry this. Those files are not shared across machines or cloud
environments, so a bundle built on it works for you, demos fine, and does not exist for
anybody else. Shared context lives in three places: the checked-in project `CLAUDE.md`,
`.claude/rules/`, and managed policy.

---

## The author's, for shape only

From ch10:146. The last line is the most valuable one in it, and it is the kind of thing
no generated document ever contains.

```markdown
# Production context — orderflow webhook handler
Scope: changes to src/webhooks/**. Not general system context.

- Error rate is 0.3% steady; anything above 1% pages.        [verified: R.O., run 84]
- Two incidents in the last quarter, both duplicate delivery
  during processor retries. Postmortems: INC-214, INC-231.   [verified: R.O., run 84]
- Downstream: the reconciliation job parses `receipt_id`
  out of the 202 body. Changing that body breaks it silently. [verified: T.M., run 84]
- The processor retries 3x with jitter, NOT the fixed backoff
  their docs describe. Confirmed by capture, not documentation. [verified: T.M., run 81]
- Alert `webhook-dup-credit` fires on >2 credits per account
  per hour. It has never fired. Nobody knows if it works.     [verified: R.O., run 84]
```
