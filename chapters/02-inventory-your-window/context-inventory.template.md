<!-- context-inventory.template.md: Chapter 2 step 7. Copy to context-inventory.md at the
     root of a real repo and fill it in from `/context all`. Chapter 9 asks for it again. -->

# Context inventory — <repo>, fresh session

Add and delete rows until this matches what your own `/context all` prints. It will not
match the list below.

| Bucket        | Component              | Tokens | %     |
|---------------|------------------------|-------:|------:|
| Instructions  | System prompt          |        |       |
| Instructions  | Project CLAUDE.md      |        |       |
| Instructions  | Skill descriptions     |        |       |
| Instructions  | ~/.claude/CLAUDE.md    |        |       |
| Instructions  | Auto memory            |        |       |
| Tools         | MCP tools (names only) |        |       |
| Retrieved     | Environment info       |        |       |
| History       | Prior turns            |        |       |
| History       | This first message     |        |       |
| **Total**     |                        |        | 100%  |

Largest occupant I did not choose to put there: ___
Largest occupant I DID choose: ___

Those two lines are the point of the exercise. Fill them in by hand.

Ambiguous rows are fine. Make the same call next time, because consistency matters more
here than correctness.

---

## The author's, for shape only

The book's worked example at ch02:202, built from a documented representative session
rather than a measurement of anybody's machine.

| Bucket        | Component              | Tokens | %     |
|---------------|------------------------|-------:|------:|
| Instructions  | System prompt          |  4,200 | 48.9% |
| Instructions  | Project CLAUDE.md      |  1,800 | 21.0% |
| Instructions  | Skill descriptions     |    450 |  5.2% |
| Instructions  | ~/.claude/CLAUDE.md    |    320 |  3.7% |
| Instructions  | Auto memory            |    680 |  7.9% |
| Tools         | MCP tools (names only) |    120 |  1.4% |
| Retrieved     | Environment info       |    280 |  3.3% |
| History       | Prior turns            |      0 |  0.0% |
| History       | This first message     |    745 |  8.6% |
| **Total**     |                        |  8,595 | 100%  |
