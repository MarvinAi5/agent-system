---
name: cr-build
description: Build the approved spec on the run branch: failing test first, real entry point, honest report.
---

# Build

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

Work only in the clone, on its branch; change only the spec's ALLOWED FILES (including its NEW files). Never push.

1. **Read the spec against the code** before editing. If the spec is wrong about the code, stop and record what differs.
   If one answer would unblock you, follow the [shared question format and routing](../README.md#shared-contract-for-every-job)
   and end `Status: QUESTION: <question>`. For a mismatch that cannot be resolved with one answer, end `Status: BLOCKED: <what differs>`.
2. **Red first** (executable behaviour). For a fix, run the spec's failing test on the unchanged code and confirm it fails for the
   intended reason, not a crash or setup error. For new behaviour, write tests whose expected values are worked out independently.
3. **Build the smallest thing** that meets the spec (RULES.md "Writing simple code").
4. **Green.** Run the spec's checks and the existing tests of the files you touched, in the foreground; record each command, exit
   code and counts. Run the real entry point at least once (documents: check the document directly).
5. When a fix changes a caller, consumer or shared boundary, test that next-door use too.
6. **Risky change?** Run the risky checks the spec names (references/risky-checks.md).
7. **Commit** on the run branch with the identity already configured; confirm `git status --porcelain` is clean for tracked files;
   report the final full commit hash.
8. **Report** the changed files, the commands with their real results (README.md proof words), what you did not run and why, and
   anything you are unsure of. If review findings were attached, list each as fixed (how) or rejected (evidence).
9. **End.** Use the shared question block if one answer still blocks the build. End `Status: DONE` only if every REQUIRED
   check is PASS. If a check still blocks completion, end `Status: BLOCKED: <check> <FAIL|INCOMPLETE|NOT RUN> because <why>`.

When something fails unexpectedly, use cr-diagnose before trying a second fix. A failed job counts once toward the shared
three-failure stop. If the diagnosed fix still fails, end `Status: BLOCKED: <reason>` with the evidence.
