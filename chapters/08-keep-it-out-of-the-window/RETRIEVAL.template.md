<!-- RETRIEVAL.template.md: Chapter 8 step 5. Copy to bench/RETRIEVAL.md. No row ships
     without its reason. -->

# Retrieval policy — <repo>

| Artifact | Pinned / Fetched / Never | Why |
|---|---|---|
|          |                          |     |
|          |                          |     |
|          |                          |     |

Review trigger: any artifact that has caused a stale-fact incident moves to Fetched.

Classified so far: __ pinned, __ fetched, __ never.

## Two questions decide every row

How fast does this change, and how bad is it to be wrong?

- Slow, high-consequence: **pin it**, ideally in a path-scoped rule.
- Fast, high-consequence: **fetch it, always**. This is the one people get wrong, because
  a fast-rotting high-damage artifact feels important, and importance is the instinct that
  makes you pin things. Your database schema is the archetype.
- Fast, low-consequence: delete it. Slow and low-consequence too. A fact that does not
  matter is not worth carrying just because it will stay true.

---

## The author's, for shape only

From ch08:212. The third column is the only one that transfers.

| Artifact | Pinned / Fetched / Never | Why |
|---|---|---|
| billing/ invariants | Pinned (scoped rule, `billing/**`) | Unchanged since written, expensive to get wrong |
| Commit conventions | Pinned (user CLAUDE.md) | Never changes, cheap to carry |
| Postgres schema | Fetched every time | Changes on every migration; a stale column is a runtime error |
| API route list | Fetched every time | Derivable from the router file in one read |
| Architecture overview doc | Never | Stale, derivable, and it lies |
| Processor webhook docs | Fetched, via schema-scout | Large, rarely relevant, cheap to look up |
