---
name: cr-review-ci
description: CI / installer review: will the change pass on GitHub and on the real install path, not just on this Mac.
---

# CI / installer review

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

For changes that affect the runtime, packaging, CI workflows or test lanes, the installer/updater or migrations.
Read-only except your report and throwaway probes; never touch the live install.

1. **Confirm the candidate** (README.md) and trace the changed files into `.github/workflows/ci.yml` and the test lanes; name each
   CI job that runs them and read its `node-version:` (jobs differ; see `profiles/<project>.md`).
2. **Run those lanes the way CI does** (`profiles/<project>.md` "Checks"): same Node, flags and wrapper; in the Linux container
   when the lane runs on Linux. A long full lane already run on this exact commit with the same inputs may be reused from its record,
   but always run the deciding check yourself (the affected tests, or the probe the verdict rests on). A required lane you cannot
   run is NOT RUN, which blocks CLEAN.
   Keep repeats bounded: per lane, per CI job and environment (each `node-version:` pin, and the Linux container
   where the lane runs there), one normal run plus at most one loaded run at one load level (e.g. 16x host CPU load).
   Run network-off where the install steps require it, otherwise only where the change could depend on the network.
   More load levels only to narrow a failure you saw. This bounds repeats of the same check; the distinct conditions a risky
   change needs (references/risky-checks.md) still run.
3. **Runtime differences.** Every Node or tool feature the change uses exists in each CI runtime; nothing depends on this Mac.
4. **Workflow or gate changes:** follow each required check through any combined (aggregate) job - every piece of required work
   must be proved: a dependency that fails, is cancelled or never runs must make the aggregate fail; a skip passes only when the
   workflow routes that work elsewhere and the catch-up is checked to have run and passed. An unexplained skip is a finding. Where the merge relies on branch-protection required checks,
   confirm they include it.
5. **Installer / migration changes:** references/risky-checks.md "Installer and updater" and "Database".
6. **Decorative checks:** a CI step that cannot fail, or a test the lane never runs, is a finding.

End with the shared findings and verdict lines ([README.md](../README.md#shared-contract-for-every-job)), or the one-line blocked report.
