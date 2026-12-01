---
name: cr-consult-expert
description: Ask the expert about technical choices and record the answer and check. Route owner decisions to the owner.
---

# Consult the expert

Follow the [shared rules](../references/work-rules.md).

## Asking

- Use the expert for technical or uncertain questions within approved scope. Route owner decisions and mixed options to the
  owner with their effects. Preserve safety refusals and required checks.
- Ask directly when an authorized expert child route is available. Request read-only advice and pass only approved evidence. Above
  the normal report ending, log the child ID or thread reference, exact question, answer, decision and reason, and the check or pending check.
- If no authorized expert child route is available, use the report handoff. Writers and fixers who need an answer to proceed end
  with `Question classification: technical` and `Status: QUESTION: <question>`, using the [shared options format](../README.md#shared-contract-for-every-job)
  when applicable. Reviewers write only `Status: BLOCKED: Expert question: <question>` and put the evidence and candidate head in the check-in.
  The driver, or the lead for a standalone handoff, submits the completed report with `cr ask-expert`.
- Include the exact question, approved brief, relevant head and input version, tried checks and results, and options and
  effects. On the third failure on the same work, hold it and include all three receipts. Keep unrelated work moving.

## Submitting (lead or driver)

1. Use `cr ask-expert [--role ROLE] (--run RUN | --job JOB) [--question FILE]`. The command uses the saved Expert route and
   waits for the answer. Save the returned ID and check `cr ask-expert --status ID` as needed. Use `--role` for lead-authored
   question files or when the source has no recorded role. A missing or held Expert pick leaves the work waiting.
2. To retry a failed consultation, pass a lead question file starting with `Retry consultation: ID` and
   `Correction: <what changed>` on separate lines.
3. An answered run question is bound on the next `cr step`. Resume a held run with `cr resume RUN --expert-report PATH`,
   or a held Flow item with `cr flow resume ID --expert-report PATH` then `cr flow tick`. For a standalone builder,
   `cr ask-expert --continue ID` relaunches it with the matched answer. Preserve existing approvals and exact-head evidence.
   A changed approach goes through plan or spec review. Keep affected work held if the required answer is missing or disputed.

## Answering (expert)

Give report-only advice in the [shared report format](../README.md#shared-contract-for-every-job). State the reason, risks and
disproving check, then the choice, recommendation or owner question. Use the [owner-decision table](../README.md#owner-decisions)
for the `Owner needed:` class.
Name the missing probe if the evidence cannot settle the question.
