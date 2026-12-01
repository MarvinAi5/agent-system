# Risky-change checks

Use these ONLY for the risky part of a change, and only the checks that fit what changed. Risky categories: database or
migrations; authentication, permissions or secrets; the installer or updater; releases; retained owner data; files the product
creates or owns; concurrency (locks, claims, queues, two callers at once); CI or test infrastructure. Unknown means risky - say so.

**Always-sensitive areas:** sign-in and secrets, safety hooks, job launchers, installers, and data migrations. A change touching any of them
always gets an attack review AND a CI review, whatever its size.

| What changed | Checks |
|---|---|
| A guard or refusal | Guard switched off (below) |
| Who may do what (auth, permissions) | Authority and refusal proof (Security) |
| Database schema, queries or grants | Database |
| Code that takes requests, claims, locks or connections, where that behaviour changed or is plausibly affected | Load and concurrency |
| CI, test lanes, Node or tool versions | Linux / CI parity |
| Installer, updater, release packaging | Installer and updater |
| Anything the owner runs, opens, types, scans or taps | Owner journey |

**Guard switched off.** In a throwaway copy, disable the new guard; confirm the change loaded and the named test fails on its
intended assertion with an independently known expected value. A crash, setup or syntax error, timeout, skip or zero tests does not
count. Switch it back, rerun, pass. Never commit the disabled version.

**Security.** An unauthorized caller is refused and nothing partial is written; secrets never reach logs, errors or loosely
permitted files; outside input never reaches a shell, query or path unescaped.

**Database.** Real PostgreSQL 17 with the shipped migrations, connected as the production login (not a superuser); read columns,
states and grants from db/migrations, never guess. Migrations: number check; fresh install and upgrade from the previous release;
a refused or failed migration leaves no partial writes; retained owner data survives and rolls back safely; grants and digests are
regenerated together (`profiles/<project>.md`).

**Load and concurrency.** 20-50 separate callers at a barrier, a burst at the limit, a slow or dropped connection, a stop halfway
and a retry. Prove the callers really contended and the losing side ran. Report what broke and at what point.

**Linux / CI parity.** Run the affected lanes in the pinned Linux container (`profiles/<project>.md`) with its documented resource settings. Compare Node
features with each CI job's runtime.

**Installer and updater.** A fresh install and an upgrade are separate proofs, on a disposable VM or account that matches the target platform, never the live
install; check restore after an injected failure.

**Owner journey.** Walk it on a real device first, covering the branches the change affects (cr-review-ui).
