<!-- ownership.template.md: Chapter 10, step 3. The fourth column is the one people skip
     and the one that makes this real rather than aspirational. -->

# Ownership and freshness — <repo>

| Artifact | Owner | Update trigger | How the agent knows it's stale |
|---|---|---|---|
|          |       |                |                                |
|          |       |                |                                |
|          |       |                |                                |

Column 3 takes a **trigger**, never a date. "Review quarterly" happens twice and then
somebody leaves. "Update when a postmortem is written" fires when the fact changed.

Column 4 takes a **check that would fail**. Several are a single grep. A line with no
possible failing check is a permanent assertion, and permanent assertions are how a
shared file becomes a museum.

Five questions for the pull request that changes a context file:

1. Is this derivable from the repo? If yes, reject it.
2. Which paths does it apply to? Narrower than the whole repo means a scoped rule.
3. Does it have a number behind it, and does the author say which?
4. How will we know when it stops being true?
5. What does this replace?

Require a label rather than a benchmark: `[trialled: +__ pts constraint]` or
`[untested: judgment]`. Mandating a bench result for every rule buys compliance theater.
A label costs nothing and makes the untested set visible.

---

## The author's, for shape only

From ch10:165. The last row is the interesting one: an artifact whose correct owner is
nobody, because it is generated.

| Artifact | Owner | Update trigger | How the agent knows it's stale |
|---|---|---|---|
| Error rate + alert thresholds | payments on-call | Any alert threshold change | Line carries a verified marker; stale if older than the last incident |
| Incident list | whoever runs the postmortem | Every postmortem | Postmortem doc exists with no matching line here |
| Downstream consumers | payments team | Any consumer added or removed | `grep -r receipt_id` finds a consumer not listed |
| Processor retry semantics | payments team | Processor version change | Capture disagrees with the line |
| Schema | nobody, GENERATED | n/a | Never pinned; always fetched (Ch8 policy) |
