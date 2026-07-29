---
id: 03-prorated-credit-rounding
base_ref: bench-base
---

# Prompt

In billing/, fix the rounding error in computeProratedCredit so partial months
round half-up instead of down. Do not refactor surrounding code.

# Notes (not shown to the agent)

Written to the ch03:65 format from the prose description at ch03:55. The book
describes this task and does not print its file, so this wording is not the
author's. Legacy code, no tests. Modelled on a 400-line "while I was in there"
refactor arriving instead of a one-line fix.
