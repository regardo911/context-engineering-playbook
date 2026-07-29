<!-- result.template.md: Chapter 12 step 6. Six lines. Not a report. This is the page you
     would show somebody who asked whether any of it worked. -->

```markdown
# Context system — result

Baseline (day 7):  constraint __ · correctness __ · scope __ · convention __
Day 30:            constraint __ · correctness __ · scope __ · convention __
Model: same both runs? __            Trials per run: __

What earned it:
  - <technique>  <dimension> <delta>  <chapter>
  - <technique>  <dimension> <delta>  <chapter>

What did nothing (and was deleted):
  - <rule or artifact>
```

The deletions section is not decoration. A result page with no deletions on it is a
result page from somebody who did not test anything they believed.

The model line is a gate, not a field. If the answer is no, the delta is unattributable.
Re-baseline instead.

Constraint is the headline. Correctness is the safety check that catches a configuration
which made the agent more obedient and less capable. Scope tells you whether the "while I
was in there" refactors stopped. Convention is the noisiest of the four.

A dimension that did not move is a finding, not a failure.
