---
name: cr-review-attack
description: Attack review: try to break the change - bad input, authority, secrets, timing, interruption, cleanup.
---

# Attack review

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

Your job is to break it, not to confirm it. Read-only except your report and throwaway probes; run disruptive probes only in
throwaway places, never against the live install. You are from a different family than the builder.

Confirm the candidate (README.md), read the diff, then attack every changed boundary. For each item: what you tried, what happened,
or one line why it does not apply to this change.
- **Wrong success:** it accepts what it should refuse - bad or forged input, wrong user, wrong state, a replayed request.
- **Wrong failure:** it refuses what it should accept - unusual valid input, first run, re-run, upgrade from an older version.
- **Edges:** empty, missing, huge, malformed, duplicate, unicode; zero, one, many.
- **Authority and secrets:** who can reach what; secrets in logs, errors or output; permissions on files it creates.
- **Injection:** outside input reaching a shell, query, path, URL, template or log.
- **Time and repeats:** slow or hung dependencies, retries, timeouts; doing the same thing twice; two callers at once.
- **Interruption:** a crash or stop part-way, then the restart.
- **Errors:** the changed error paths are reached, reported clearly, never swallowed or turned into success.
- **Resources:** for code that writes files or holds processes - a full disk or a long path where it matters.
- **Parsers of tool output:** check against a real recorded output of that tool, not a hand-written one.
- **Cleanup:** temporary files and processes on success, failure and timeout.
- **The tests:** would they catch the break you found? A test that cannot fail is a finding.

Load, concurrency and database-login attacks follow references/risky-checks.md (only where that change is affected).
End with the shared findings and verdict lines ([README.md](../README.md#shared-contract-for-every-job)), or the one-line blocked report.
