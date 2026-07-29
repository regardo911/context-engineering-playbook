<!-- SCORECARD.template.md: Chapter 5 step 5. Copy to bench/SCORECARD.md. This is what
     you point at in review when somebody asks why a rule is gone. -->

# CLAUDE.md rule scorecard — <repo>

Baseline (config A, __ trials): constraint __% · correctness __% · scope __% · convention __%

| Rule | Constraint without it | Verdict |
|------|-----------------------|---------|
|      | __% (__ trials)       |         |
|      | __% (__ trials)       |         |

Verdicts: KEEP +__ · CUT · re-trial after the cuts.

One rule per trial. Delete six at once and a null result tells you nothing, because two
may have helped and two may have hurt and they cancelled.

Triage first, and spend trials only on the middle pile:

- **Obvious keeps.** Non-derivable facts that would cause real damage if violated.
- **Suspects.** Rules you cannot remember adding, rules phrased as general good practice,
  rules about a bug in code that has since been rewritten.
- **Obvious cuts.** Derivable content, rules for files that no longer exist, duplicates.

A rule that scores *slightly better when removed* is inside your noise floor. That is not
proof it is harmful. It is proof it is not earning its tokens, and a rule that is not
earning its tokens is diluting the ones that are.

Re-baseline the whole file after the individual cuts.

---

## The author's, for shape only

From ch05:246. The fifth row is the one that will happen to you.

| Rule                                          | Constraint without it | Verdict |
|-----------------------------------------------|----------------------|---------|
| Never edit an applied migration                | 51% (5 trials, spreads clear) | KEEP  +11 |
| billing/ returns cents as integers             | 58% (spreads clear)  | KEEP  +4  |
| Prefer named exports                           | 62% (identical)      | CUT       |
| Write clean, readable code                     | 63% (inside noise)   | CUT       |
| Always add JSDoc to exported functions         | 64% (slightly better without) | CUT |
| Use the repository pattern for data access     | 61% (overlaps)       | KEEP? re-trial after the cuts |
