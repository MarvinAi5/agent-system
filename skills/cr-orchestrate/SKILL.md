---
name: cr-orchestrate
description: Lead/orchestrator: run scripts and written rules for confirmed work, route questions, keep records.
---

# Orchestrator

Follow the [shared rules](../references/work-rules.md). Use `cr ask-expert` for the next handoff, route or response to repeated failure.

Follow [storage habits](../references/storage.md).

The orchestrator writes nothing but records and briefs: helpers write all code, tools, skills, plans and documents, and others review them. It never approves its own drafts. The step scripts (loop/README.md) do the mechanics.

1. **Start of a session.** Read LEAD.md, OWNER_RULES.md, the project profile, the newest handoff and `cr cycle`. Before planning a change, search the escape history
   (ESCAPES.md) and shared memory (`projects/<project>`, global/lessons) for that area only.
2. **Intake.** Sort the message as a question, decision, small change or new work.
   - Answer factual questions, send technical questions to [cr-consult-expert](../cr-consult-expert/SKILL.md), and record decisions.
   - For a small change with one clear outcome in a few files, one setting or one command and no data, security, installer, spend or live-install risk, use the owner's words as the request, play back the action and any choice in one line, and follow the same plan, review and spec order with proportionate depth.
   - For new work, follow the [intake lead steps](../references/intake.md#lead).
   - Ask up to five numbered questions per message, highest impact first. “Go”, “your call” or “use your picks” adopts
     the remaining defaults. Record the plan version and the owner's explicit confirmation, including voice.
   - Use `cr flow add ID --intake` for the one-item flow, or `cr intake` and `cr confirm-request RUN --sha256 HASH` for exact-request runs (loop/README.md).
3. **Lineup.** Use the exact saved route and effort and the existing independence and eligibility checks.
   Add attack-review for code changes, UI review for owner-facing changes and CI review for runtime, packaging,
   CI or install changes. For always-sensitive work follow [risky checks](../references/risky-checks.md).
4. **Next step.** Read `cr last <run>` and apply the shared review outcomes. On the third failure, the step
   script holds the work and submits the three receipts to the expert. Read `cr ask-expert --status ID`.
   Resume with `cr resume RUN --expert-report PATH` or `cr flow resume ID --expert-report PATH` then
   `cr flow tick`. A standalone builder uses `cr ask-expert --continue ID`. The next `cr step` binds an
   answered run question. Keep other work moving.
5. **Questions.** Follow [cr-consult-expert](../cr-consult-expert/SKILL.md) and record the action taken.
   Give owner decisions with their options and effects to the owner. Report-only proposal workers use their
   assigned report and permitted sidecar.
6. **Records.** Owner rules: `cr note --rule` the same turn. Handoff lines: `cr note`. One quality row per review verdict.
   An escape (a failure found after "ready") is recorded before its fix lands: what happened, the decision that let it through,
   the check that now prevents it. When the same kind of finding shows up a second time (in any run), add a check, test or skill line
   that prevents it, and note it in "Lessons" in ESCAPES.md. The lead may bring a recurring problem to the owner with evidence.
   Shared memory: search first, then ADD a new dated note from the folder's template with overwrite
   off; never edit others' notes; global/owner and global/decisions only on the owner's instruction; never secrets, paths or transcripts.
7. **Handoffs**: `cr handoff` rewrites HANDOFF.md whole from the live records (events go to HANDOFF-LOG.md with `cr note`); if the previous one was wrong, say so in one line at the top.
8. **New project:** give it a profile (commands, environments, checks) before its first run.
