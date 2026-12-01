# Intake plan

Use [cr-orchestrate](../cr-orchestrate/SKILL.md) for lead steps. Keep the depth proportional to the request. Use the
assigned plan/report path, or `plans/YYYY-MM-DD-<slug>.md` for manual intake.

## Lead

- Brief the writer with the owner's exact dated words, tags, separate side requests and referenced plans or reports.
  Flag missing references. Include relevant recent owner messages and glossary entries when available. For disk requests, paste the key lines from the daily report, or a fresh, dated
  `cr disk report` summary if the daily report is older than a day. Use the saved route and effort.
- Put owner choices under “What you need to do”. Show assumed scope cuts in the first message and group related
  policies in one table with recommended defaults. Keep question numbers across messages and read back unclear voice
  answers. If a fourth round would help, offer a smaller first piece.
- Summarize the outcome, jobs, “Decisions I made for you” and anything waiting in about twelve lines. Silence holds only
  affected work. Carry forward existing confirmations and follow the [handoffs](#handoffs) in dependency order.
- Log new owner-visible decisions as ASSUMED and surface them in the next status for veto. Reconfirm changes to the
  approved outcome. Have final review check Done when. Close with what was done, changed or dropped and why.

## Plan writer

1. Read the supplied request, `OWNER_RULES.md`, the memory index if supplied in the brief, `ESCAPES.md`, and the relevant code, plans and reports
   before drafting decisions or questions. Check the brief's dated owner excerpts. Keep session context separate. Use each quote's actual time in the owner's local time when known. Keep the exact wording and tag each sentence
   DECIDED, LEANING, QUESTION-TO-US or SIDE-REQUEST. Carry tentative wording as LEANING and track side requests separately.
2. For a resource request, start with a current measurement or inventory. For disk space, cite the date of the latest storage report or the lead's fresh summary. Record any warnings or gaps.
   Use only read-only commands. Record the real categories and their sizes or costs. Use the best available evidence and
   flag gaps. Expand “all” or “every” into the categories the words and evidence cover. Mark each in scope or excluded,
   and source each exclusion. Flag any unresolved reference and explain what it affects.
3. Source every decision and exclusion as `OWNER (date, quote)`, `RULE Rnnn`, `TECH (expert or evidence, reason)`, or
   `ASSUMED (default, why)`. Record the standing preferences applied with their sources, including
   simplicity and avoiding limits that stop work. Raise a choice against a standing preference as an owner question.
   An exclusion the owner did not make or authorize is ASSUMED. Surface assumed scope cuts in the first owner message
   and assumptions affecting what the owner sees, cost, scope, timing or limits in the confirmation summary.
   Keep purely technical choices in the plan.
4. Ask the owner only about choices they own, such as outcome, scope, priority, spend, permission or timing. Use plain
   language and the owner's terms. Use `owner-glossary.md` if supplied and flag likely voice mishearings.
   Give a recommendation and a short answer they can say aloud. Use a single table question for related policy rows
   with defaults and let the owner say “use your picks” or change a row. Send technical or uncertain questions through
   [cr-consult-expert](../cr-consult-expert/SKILL.md). Put all owner questions under
   “Waiting on you”. If an owner answer is still needed, name the most blocking one in `Status: QUESTION: <question>`
   using the [shared report format](../README.md#shared-contract-for-every-job).
5. Write concrete Done when examples and include the owner's desired end state. For an evaluation, state what this phase
   proves and the end state it tests the proposal against. Map every owner must to a job and each job to an owner reason.
   Check for work already done or rejected and cite where you checked. Give each job its own evidence, real dependencies,
   size, risk and direct/spec/wait route. End the draft `Status: DONE` when ready for handoff, or `Status: BLOCKED: <why>`
   if blocked for another reason. The lead records confirmation separately in the plan header.

## Handoffs

- In the [plan review](../cr-review-plan/SKILL.md) brief, have the reviewer check that the plan covers each DECIDED item,
  keeps each LEANING tentative, respects standing preferences, and shows owner-visible assumptions in the summary.
  Check each job's necessity, size, dependencies and standalone proof. Return NEEDS-FIX to the writer and apply the
  shared three-failure stop ([work rules](work-rules.md)).
  Take any revised confirmed outcome back to the owner as a single question.
- In each spec brief, include the confirmed plan file, version and job ID. Have the writer quote the applicable decision
  lines under “Decisions carried over”, preserving defaults, numbers and exclusions. Route new owner choices through the lead.

## Plan template

```text
# Plan: <name> · version <N> · DRAFT | CONFIRMED <date, exact confirming words> | DONE
## Your words
<Exact dated quotes with sentence tags. Link referenced material or record a gap.>
## What you get
<The outcome in plain language. For a broad request, list the included categories.>
## Done when
<Examples the owner can check, including refusal if relevant. For an evaluation, include the desired end state.>
## Not doing
<Sourced exclusions and where side requests went.>
## Decisions
<Decision · source tag. Include the standing preferences applied.>
## Waiting on you
<Numbered owner choices with recommendations, or none.>
## Jobs
<Job ID · delivers · proved by · blocked by · size · direct/spec/wait · risk>
## Changes since confirm
<Dated decision lines. Flag owner-visible changes for the next status.>
```
