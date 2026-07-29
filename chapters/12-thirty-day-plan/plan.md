# The 30-day plan

Days are relative. Day 1 is whenever you start. The build order is not the reading order:
it front-loads measurement, and puts the free permanent wins early so that stopping after
two weeks still leaves you most of the value.

Copy each **Closes when** into the calendar entry itself.

## Week 1: instrument and baseline

- [ ] **Day 1.** The context inventory (ch02). `/context`, `/context all`, four buckets,
      percentages summing to 100.
      *Closes when:* you can name the largest occupant you did not choose to put there.
- [ ] **Day 2.** The status line and thresholds block (ch04).
      *Closes when:* your gauge agrees with `/context` and has a `// 0` fallback on every field.
- [ ] **Days 3-4.** Harvest twenty bench tasks from real failures in your transcripts.
      The most tedious work in the plan and the reason everything else is trustworthy.
      *Closes when:* twenty tasks exist, each with exactly one explicit boundary, none invented.
- [ ] **Day 5.** Write the four rubrics, the runner, and the judge.
      *Closes when:* `run.sh` completes one task end to end and resets cleanly between trials.
- [ ] **Day 6.** Calibrate the judge by hand against twenty diffs.
      *Closes when:* you and the judge agree at least nine times in ten. Below that, fix
      the rubric, not the judge.
- [ ] **Day 7.** Run the baseline.
      *Closes when:* `BASELINE.md` holds four pass rates, a trial count, and the model you ran on.

## Week 2: your file, and your rot rules

- [ ] **Day 8.** Run `/doctor` and take the free wins.
      *Closes when:* the derivable content is gone and you have not spent a bench run on it.
- [ ] **Days 9-11.** The rule trial (ch05). Triage into keeps, suspects and cuts; trial
      only the suspects, one at a time.
      *Closes when:* `SCORECARD.md` gives every surviving rule a number, and your file is
      smaller than it was on day 8.
- [ ] **Day 12.** The rot detector (ch06). Inspect your own JSONL first, then write it.
      *Closes when:* it flags a real event in a session you had already forgotten.
- [ ] **Day 13.** The `PreToolUse` gate.
      *Closes when:* it denies a destructive command you deliberately try to run.
- [ ] **Day 14.** Write the reset trigger and finalize the threshold bands.
      *Closes when:* `THRESHOLDS.md` has a number in every row and a bench result next to it.

## Week 3: survive the boundary, then stop crossing it

- [ ] **Day 15.** The handoff packet template and its verification prompt.
      *Closes when:* both files exist, numbered items, nothing derivable in the template.
- [ ] **Days 16-17.** Use them for real, at your hand-off band, on work you actually care about.
      *Closes when:* a verification pass catches at least one stale item.
- [ ] **Day 18.** Your first subagent with an explicit return contract.
      *Closes when:* the parent's fill rises by roughly the size of the return rather than
      the size of the reading.
- [ ] **Day 19.** Bench the split.
      *Closes when:* quality held. If it did not, the return contract dropped something and
      you fix it here rather than discovering it in a month.
- [ ] **Days 20-21.** The retrieval policy.
      *Closes when:* every context artifact you own is classified pinned, fetched or never,
      with a reason per row.

## Week 4: money, team, and knowing when to stop

- [ ] **Days 22-23.** The spend model. One repeatable workload, measured with instruments
      you already built.
      *Closes when:* you can say where the tokens went, in the units of your billing world.
- [ ] **Day 24.** The caching pass. Check the minimum cacheable length *before* you place a
      breakpoint, because below it nothing caches and nothing complains.
      *Closes when:* `/usage` stops flagging cache misses.
- [ ] **Days 25-26.** Re-measure and attribute.
      *Closes when:* `SPEND.md` has a before, an after, and a per-technique table rather
      than a single aggregate improvement.
- [ ] **Day 27.** The team bundle and its ownership table.
      *Closes when:* every row has an owner, a trigger, and a check that would fail.
- [ ] **Day 28.** Deliberately stale one line of the bundle and see whether it gets caught.
      *Closes when:* it does. If it does not, that line needs a verification path or it
      needs to leave.
- [ ] **Day 29.** The triage routine and the maintenance budget.
      *Closes when:* both are written where you will see them when something goes wrong,
      with a number in the budget and a consequence attached.
- [ ] **Day 30.** Re-run the bench.
      *Closes when:* you have your delta and can attribute it.

## Notes on running it

**Cut from the back if you have to.** Week 1 alone leaves you a gauge and a bench. Weeks 1
and 2 leave you a measured instruction file, the best return per hour in the book.

**Block the time before you pick a start date.** Week 1 is roughly six hours, front-loaded;
days 3 and 4 want two hours each and will expand if you let them. Weeks 2 to 4 are closer
to an hour a day.

**Then set triggers, not review dates.** Four events re-run the bench and nothing else
does: the model changed, your context files changed, you had a bad week, or somebody wants
you to adopt a practice you doubt.
