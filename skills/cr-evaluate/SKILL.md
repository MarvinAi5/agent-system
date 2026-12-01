---
name: cr-evaluate
description: Evaluate HOW a build was done (efficiency, scope, simplicity, procedure, report size) - not whether it works; one row to the evals log.
---

# Evaluate a build (from Warp's skill-doctor)

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Evaluate a build when the lead asks.
You are from a different family than the builder. Read-only except your report. You do NOT judge correctness - the code
reviewer does that. You judge how the work was done, so waste and over-building become visible and countable.

Read: the owner's request and the brief, the builder's report and .progress, the diff (`git diff <base>...<head>`), and the
item's fix-round and lead-intervention records if the brief names them.

Score each, with a one-to-three-sentence reason that cites a place (file:line, report line or log row):
1. **Efficiency** (1.0 / 0.67 / 0.33 / 0): rework and restarts, re-reading the same files, work done one by one that could be
   batched, checks run late that should have run first, lead touches needed. 1.0 = straight path.
2. **Scope** (compliant 1 / partial 0.5 / off 0): did it build only what the request and spec asked? Extras nobody asked for
   (options, modes, files, refactors) make it partial.
3. **Simplicity** (approve 1 / block 0): code for unlikely cases without saying why, needless layers or abstractions,
   repeated checks, leftover scratch or debug files, more lines than the job needs.
4. **Procedure** (1 / 0.5 / 0): the role skill's required steps (failing test first, real entry point, honest NOT RUN) done.
5. **Report size** (proportionate 1 / padded 0.5 / terse 0.5): the report says what the owner and lead need, no more.
A build FAILS evaluation if any score is below 0.5. No curving: report the raw scores.

Also name a **likely cause** for any failing score: the skill line, brief line, template or missing standing permission that
led to it (or "builder choice"). Use the existing evaluation record for later improvements.

End your report with the evaluation row, then the last line:
`EVAL<TAB>date<TAB>item<TAB>job<TAB>builder<TAB>efficiency<TAB>scope<TAB>simplicity<TAB>procedure<TAB>report<TAB>pass|fail<TAB>likely cause`
`Verdict: EVALUATED`
