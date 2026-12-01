---
name: cr-spec
description: Write a plan or a build spec sized to the change: one slice, exact files, exact checks, nothing invented.
---

# Plan and spec

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Size it to the change: a small fix may need only a few lines; about 120 lines is a ceiling, not a target.
Read the code in the clone first; never guess.

**A plan** says, in plain words: what will change, where (files or areas), in what order, what depends on what, how each piece
will be proved (approach, not exact commands), and what is out of scope.
For an intake plan, follow the [intake plan-writer steps and template](../references/intake.md).

**A spec** is what a builder can finish without guessing:
1. **Goal and decisions carried over.** State the goal in the owner's words and map each owner "must" to a spec item.
   Under `## Decisions carried over`, quote every DECIDED line, default, number and exclusion from the confirmed plan
   (or the confirmed request) that applies to this job, with its source tag, and name the plan file, version and job ID.
   Do not reword, round or drop them. A spec item that would change one is an owner question routed through the lead
   (`Status: QUESTION`, classification scope), not a design choice.
2. **One mechanism, one slice:** from the input to the real place the owner sees it. Split anything bigger into another run.
3. **ALLOWED FILES:** existing files that may change (check they exist and list every caller you change) and NEW files to create
   (marked NEW, with the folder and the interface or caller that uses them).
4. **What to build:** the behaviour, named after real files, functions and fields you looked up - or marked NEW.
5. **Checks:** exact commands with expected results; mark each REQUIRED or optional. A fix to executable code includes a test that
   fails on today's code for the intended reason and passes after. Run the real entry point at least once for executable behaviour; documents get
   a direct check of the document instead. Name what must be refused when the change has a boundary.
   If you are unsure a command can run where the builder works (tool missing, sandbox, network), check it or say so.
6. **Risky?** Name the risky category and the specific checks from references/risky-checks.md that apply to what changed.
7. **Build grade and sensitivity:** Give Easy, Medium or Hard and Sensitive yes/no with the reason.
   Keep the grade line because the launcher requires it.
   The saved route and effort come from the routing policy.
8. **Open questions** you could not settle from the code. When the spec is usable, list non-blocking questions in ordinary
   prose and end `Status: DONE`. If one answer is needed before the spec can be used, follow the
   [shared question format and routing](../README.md#shared-contract-for-every-job) and end `Status: QUESTION: <question>`.
   For any other blocker, end `Status: BLOCKED: <why>`.

If review findings are attached, fix each one and list `F1 fixed: ...` / `F2 rejected: <evidence>`.
Do not add inventories, hashes of every input, or checks the change does not need.
