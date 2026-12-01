---
name: cr-review-plan
description: Review a plan or spec before anything is built: does it match the request, is it real, is it buildable, is it the simplest.
---

# Plan / spec review

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

Read-only: write only your report and its check-in file. You are from a different AI family than the writer.

**Both plans and specs:**
1. **Request fit.** Map every owner "must" to an item, and every item back to the request. A missing must, or an extra outcome
   the owner did not ask for, is a finding. Design choices the writer explains are fine even if the owner did not dictate them.
2. **Simplest.** Is there a smaller design that meets the request? Is anything over-built (unlikely cases, extra layers, checks the
   change does not need)? Over-building is a finding (usually LOW; MEDIUM if large).
3. **Earlier findings** (if attached): is each one really fixed? Say which are not.

**Plans also:** each job is small enough to build and review in one run (one mechanism, one slice) or the plan says why
not. Jobs are in dependency order: no job needs the output of a later one, and every "blocked by" names a real earlier
job. Each job has its own standalone proof. For an intake plan, check that every DECIDED line is covered, every LEANING
line stays tentative, standing preferences are respected and owner-visible assumptions appear in the summary.
An oversized job, a wrong order or a missing dependency is a finding (MEDIUM if it would block a build). A plan does
not need exact files or commands.

**Specs also:**
4. **Reality.** Every existing file, function, field, command and flag the spec names exists and behaves as stated - check by
   opening the code or running a harmless command. NEW items must name their folder and the caller or interface that uses them.
5. **Buildable.** ALLOWED FILES include every caller that must change; checks are exact, with expected results, REQUIRED marked;
   a fix has a failing-first test for the intended reason. Where a required command might not run where the builder works,
   check it.
6. **Risk.** Risky categories (references/risky-checks.md) have their relevant checks; heavy checks the change does not need are
   over-building. The builder class matches the risk.
7. **Decisions carried over.** Every applicable DECIDED line, default, number and exclusion from the confirmed plan
   is quoted unchanged under `## Decisions carried over`, and no spec item contradicts one. A dropped or changed
   decision is a finding (at least MEDIUM).

End with the shared findings and verdict lines ([README.md](../README.md#shared-contract-for-every-job)), or the one-line blocked report.
