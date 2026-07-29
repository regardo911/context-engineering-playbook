<!-- TRIAGE.template.md: Chapter 11, step 1. Copy to bench/TRIAGE.md, next to the
     thresholds and the scorecard, so it sits in the directory you open when something
     feels wrong. One blank: your own watch band from Ch4. -->

# Before you touch a context file, run this.

```markdown
1. Did the model or tokenizer change?
   check: deprecations page + count_tokens on CLAUDE.md, two models
   if yes -> STOP. Re-take BASELINE.md and THRESHOLDS.md. Nothing else is valid.

2. Is the window actually full?
   check: /context, or used_percentage (input-only)
   if under __% (my Ch4 watch band) -> NOT a context problem. Look at the task.

3. More than two corrections on the same issue?
   check: scrollback, or rot-check.sh failed-run count
   if yes -> this IS rot. /clear + a prompt carrying what I learned. (Ch6)

4. Can I state the deliverable in one sentence with a boundary?
   if no -> the task is too large. Split it or use a worker. (Ch8)

Tiebreaker for any two branches: run the bench. 5 trials.

Before writing ANY new rule: could a machine check this instead?
   if yes -> compiler flag, lint rule or CI check. Not the context file.

Exit condition I am allowed to reach: "this is not a context problem."
That is a valid answer and it is the most common one.
```

The order is deliberate: cheapest and most likely to be missed first, most expensive
last.

## The tally

One line per incident. No dates, just the branch you exited on and what happened. After
a month you know your own distribution, and it will not be the one you expect.

| Branch exited | What it actually was | Fixed by |
|---------------|----------------------|----------|
|               |                      |          |
|               |                      |          |

Exits so far: 1 __ · 2 __ · 3 __ · 4 __ · "not a context problem" __ of __

The routine has to produce at least one "this is not a context problem" exit in its
first month, or you are not being honest with it. What your own ratio turns out to be:
unknown, and nobody else's ratio is a substitute for counting your own.
