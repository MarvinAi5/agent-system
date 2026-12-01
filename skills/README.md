# Agent System role skills (v10, 2026-11-28)

One short skill per role. Every job reads THIS file and `profiles/<project>.md` first.
The [shared rules](references/work-rules.md) cover authority, routing, the three-failure stop and the daily storage check.
Follow [storage habits](references/storage.md#every-job) for scratch.

| Role (loop step) | Skill | Ends with |
|---|---|---|
| Orchestrator (lead) | cr-orchestrate | — |
| Expert consultation (including direct worker questions; report-only advice) | cr-consult-expert | flow reply below |
| Planner / spec writer (plan, spec) | cr-spec | `Status: ...` |
| Plan / spec reviewer (plan-review, spec-review) | cr-review-plan | `Verdict: ...` |
| Builder (build) | cr-build | `Status: ...` |
| Build procedure evaluator (when assigned) | cr-evaluate | `Verdict: EVALUATED` |
| Code reviewer (code-review) | cr-review-code | `Verdict: ...` |
| Attack reviewer (attack-review) | cr-review-attack | `Verdict: ...` |
| UI reviewer (ui-review: owner-facing changes) | cr-review-ui | `Verdict: ...` |
| CI / installer reviewer (ci-review: runtime, packaging, CI or install changes) | cr-review-ci | `Verdict: ...` |
| Final reviewer (final) | cr-review-code, final mode | `Verdict: ...` |
| Diagnosis (any role, within its permissions) | cr-diagnose | — |
| Delivery (lead) | cr-deliver | — |

Each `cr-*/SKILL.md` file defines a role skill. The lead manages installed skill links. Consultation uses the saved Expert route.

## Shared contract for every job
- **Flow report endings.** The report ending determines the next handoff. The orchestrator
  shows the owner where work stands. A malformed ending holds the step until the author corrects it.
  - Writers end with one `Status: DONE`, `Status: BLOCKED: <reason>` or `Status: QUESTION: <question>`.
  - Reviewers end with `Findings: HIGH h, MEDIUM m, LOW l` followed by one `Verdict: CLEAN` or `Verdict: NEEDS-FIX`.
    Count open findings using decimal integers without leading zeroes. Use CLEAN when HIGH and MEDIUM are both zero
    and NEEDS-FIX when either is above zero. In ordinary reviews, CLEAN with open LOW findings routes to FIX LOW ONLY.
    Final review triggers fixes only for HIGH or MEDIUM findings.
    A blocked review file contains only `Status: BLOCKED: <reason>`: no heading, hash or evidence; put evidence in the check-in file.
  - The evaluator ends with its EVAL row and `Verdict: EVALUATED`.
  - Expert flow replies give one `Reason:`, `Risks:` and `Disproving check:` line each, followed by one
    `Chosen option: <offered label>`, `Recommendation: <action>` for an open question, or `Owner needed: <class>: <question>`,
    and end with `Status: DONE`. The expert advises, never chooses a privileged option (`waive-check`, `accept-finding`, `change-scope`, `change-spend`); reply `Owner needed:` for it.
- **Blocking questions (writers only).** When one answer is needed to proceed, end the report with the question block.

  ```text
  Question classification: technical|scope|priority|money|uncertain
  Options seen:
  - A: <effect of choosing A> (action type: technical|waive-check|accept-finding|change-scope|change-spend)
  - B: <effect of choosing B> (action type: <one of the same types>)
  Status: QUESTION: <the question in one line>
  ```

  Pick one classification and one action type per option. Include `Options seen:` when presenting options, with at least
  one option and unique labels of one to three uppercase letters or digits. Use the block only with `Status: QUESTION`.
  Put no lines, including blank ones, between the options and the Status line. A reviewer who needs an answer
  to finish uses the one-line blocked report with `Expert question:` or `Owner question:` in its reason and
  records evidence and head in the check-in.
- **Question routing.** Follow [cr-consult-expert](cr-consult-expert/SKILL.md) for the worker and
  lead paths. Send owner decisions to the owner with the options and effects.
- **Non-blocking questions** go in ordinary prose, for example `Open question 1: …`. Reserve column one for actual
  machine fields. Indent or quote examples of `Status:`, `Verdict:`, `Findings:`, `Question classification:` and
  `Options seen:`, including inside code fences. Save reports as UTF-8 with LF line endings and no encoding signature.
  Write each machine field literally and leave no trailing whitespace on it.
- **Report path and ALLOWED FILES** always come from the job brief.
- **The candidate:** reviewers and builders confirm the clone is at the named commit with no uncommitted changes to tracked files
  (`git rev-parse HEAD`, `git status --porcelain`), and write the full commit hash near the top of the report, except in a blocked review.
- **Proof words:** PASS (ran and completed with the expected result), FAIL (ran, wrong result), INCOMPLETE (crashed, timed out,
  cancelled), NOT RUN (did not run; say why). Zero tests run, skipped deciding tests, or a crash are never PASS.
- **Required vs optional checks:** the spec names the required checks. A required check that is FAIL, INCOMPLETE or NOT RUN blocks:
  a writer ends `Status: BLOCKED: <check> not run because <why>`; a reviewer raises a finding at least MEDIUM and cannot say CLEAN.
- **Findings:** `F1, F2, ...` each with severity HIGH / MEDIUM / LOW, place (file:line or section), what is wrong, the smallest fix,
  and REAL (seen on the candidate, with command and output) or PLAUSIBLE (predicted, with the probe that would settle it).
  `Verdict: CLEAN` means no open HIGH or MEDIUM.
- **Findings stay on the change:** a finding about code or text the change did not touch is tagged PRE-EXISTING and does not block
  (list it once, briefly), unless this change relies on it, calls it, or makes it worse - then it is not pre-existing and blocks like any finding. In round 2 and later, first mark each earlier finding FIXED or NOT FIXED, then review only what changed
  since the last round, and raise no new LOW findings.
- **Reviews belong to one commit.** A review covers the commit it names. When code, inputs, environment or base change, the reviews
  whose ground changed are stale and are re-run (only those affected, not every review).
- **Proportion:** heavy checks are in references/risky-checks.md and apply only where that file says.


## Owner decisions

| Decision | Writer classification | Action type when offered | Expert `Owner needed:` class |
|---|---|---|---|
| Scope change | `scope` | `change-scope` | `scope` |
| Priority | `priority` | — | `priority` |
| Spend | `money` | `change-spend` | `money` |
| Permission | `scope` | — | `permissions` |
| Waive a check | `scope` | `waive-check` | `risk` |
| Accept a finding or risk | `scope` | `accept-finding` | `risk` |

## Expert questions

In the next report, above its ending, record each resolved question with its consultation ID, answer reference,
action and reason, and check result or pending check. A reviewer also records it in the check-in file.
For direct expert questions, follow the [consultation record](cr-consult-expert/SKILL.md#asking).

At the end, read `lessons/<skill>.md` if it exists ([lessons](lessons/README.md)).
