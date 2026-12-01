---
name: cr-diagnose
description: Diagnose a failure with an exact failing reproduction before choosing a fix.
---

# Diagnose

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

Any role may diagnose within its own permissions: reviewers and the orchestrator reproduce, probe and report the cause and the
proposed regression test; only a builder on an approved spec changes product code.

1. **Reproduce exactly.** Run one command that shows the failure through the real entry point. Record commit, command, output and
   exit. If you cannot reproduce it, say what is missing; do not guess a fix.
2. **Shrink it.** Remove one input or step at a time, rerunning each time, until everything left is needed. Keep production's
   permissions, user, environment and start method; anything you change is noted as a limit of the proof.
3. **Hypotheses before probing:** as many distinct ones as the failure warrants (an obvious typo needs one; an unclear failure
   needs several), each with one changed variable and the result that would disprove it.
4. **Probe one variable at a time.** Keep a table: hypothesis, command, real output, verdict. The surviving cause must hold when
   the change is reversed.
5. **The fix (builder only)** goes at the seam where the bug is, with a test there that fails on the old code for the intended
   reason and passes on the new.
6. **Re-run** the original command and the nearby cases most likely to share the cause. Remove temporary instrumentation.
7. **Report** the confirmed cause (only once the probes show it), the before/after outputs, and anything still unproven.

On the third failure on the same work, stop and follow the [consultation path](../cr-consult-expert/SKILL.md#asking)
with the report and all three receipts.
