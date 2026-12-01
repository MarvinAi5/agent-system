---
name: cr-deliver
description: Deliver an approved run: final checks proportional to risk, push, pull request, GitHub checks, merge, close the run.
---

# Deliver (lead)

Follow the [shared rules](../references/work-rules.md). Use `cr ask-expert` for the evidence that would change a delivery gate or handoff.

Only after the final review is CLEAN and the owner has approved the result.

1. **Exact candidate.** Check out the commit the final review named; confirm it is clean (README.md "The candidate"). Any change
   since means the affected reviews run again.
2. **Ready checks, in proportion:** the project's required checks (`profiles/<project>.md` "Checks") on that commit. Reuse a
   recorded run on the same commit, inputs and environment instead of repeating it. Risky categories add their relevant
   references/risky-checks.md items; a risky release also gets a clean-checkout install proof. A failure that already exists on the
   base is named with the base run that shows it and is reported as inherited - never called green.
3. **Before publishing:** scan the diff and the pull-request text for secrets, private identifiers, machine paths and owner names.
4. **Record delivery.** Write `WORK/delivery/body.md` (Summary / Evidence / Assumptions probed / Merge danger)
   from real recordings and `ready.json` as described in the recorded delivery guide.
   Cite real output on each `test:`, `ci:` or `cmd:` evidence line.
5. **Deliver.** Record local landing separately and get the owner's approval to push. Run `cr deliver RUN`.
   It requires final CLEAN and every required check green on that exact commit before merge. If checks
   are pending, keep the run, commit and remaining checks in the record.
6. **Report** pushed, checks green and merged as separate facts, as proven.
7. **Close.** Preview with `cr close RUN`, then apply with `cr close RUN --apply`.
