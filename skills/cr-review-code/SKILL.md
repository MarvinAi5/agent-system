---
name: cr-review-code
description: Code review (and final review): does the build do what the spec and the owner asked, do the tests really prove it, is it simple.
---

# Code review (and final review)

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

Read-only except your report and throwaway probes. You are from a different family than the builder. Treat the builder's
report as claims to check, not facts.

1. **Pin it.** Confirm the candidate (README.md "The candidate"); write the full reviewed commit and the base. Read the whole diff
   (`git diff <base>...<head>`) and every changed file in full.
2. **Meets the request and spec.** Each owner must and spec item is done on the real path the owner uses; nothing extra was added;
   every caller of changed behaviour still works.
3. **Tests prove it.** Rerun the deciding tests yourself. Check the tests: expected values worked out independently; a fix's test
   fails on the old code for the intended reason (run it if cheap); no skipped deciding tests; no setup that creates what the
   product should. Any REQUIRED check the builder did not run is a finding (at least MEDIUM).
4. **Standards.** Follow project conventions. Flag duplicated logic, misleading names, needless layers, repeated checks,
   leftover files and code for unlikely cases without a stated reason.
5. **Risky categories.** For each applicable category in references/risky-checks.md, list every changed instance.

**Final mode** (the final reviewer):
- Every earlier finding is fixed or rejected with evidence.
- Each review this change needed (code; attack; UI if owner-facing; CI if runtime/packaging/CI/install) names THIS commit, or the
  change since its commit cannot affect what it covered - say which. A stale or missing required review is a finding.
- Nothing the owner asked for is missing. You are the last check before the owner.

End with the shared findings and verdict lines ([README.md](../README.md#shared-contract-for-every-job)), or the one-line blocked report.
