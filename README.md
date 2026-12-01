# Agent System

This is a small set of shared rules and role guides for AI coding agents. A lead turns a request into a plan, builders make the changes, and a reviewer from a different AI family checks the work. For example, a change written by a Codex agent can be reviewed by a Claude agent.

| Folder | What it holds |
| --- | --- |
| `rules/` | Shared rules for all projects and agents |
| `skills/` | Role guides, shared references, and an example project profile |
| `templates/` | Starter files for a project's lead orders, owner rules, and agent instructions |

## Install and update

Copy the HTTPS URL from the GitHub repository's **Code** button. Open a terminal and run these commands after replacing `REPO_URL` with that URL.

```sh
git clone REPO_URL ~/.agent-system && bash ~/.agent-system/install.sh
```

The installer links the role guides and shared resources into `~/.claude/skills` and, if `~/.codex` exists, into `~/.agents/skills` for Codex. Claude Code gets a line in its existing instructions that loads the shared rules. If Codex already has an `AGENTS.md`, add a line there telling it to read `~/.agent-system/rules/RULES.md` at the start of every project.

Run `bash ~/.agent-system/install.sh --update` to get the latest version. Add `--dry-run` to preview the actions. If you set `AGENT_SYSTEM_HOME` during install, use the same setting for updates and use that folder in the commands above.

**Owner setting.** By default, agents assume you are not a programmer. To change this, add a line such as `Owner setting: I am a programmer; technical detail and questions are welcome.` to your own `~/.claude/CLAUDE.md`. For Codex, add it to `~/.codex/AGENTS.md` only if you had that file before installing. Otherwise the installer made it a link to the shared rules, so put the line in each project's `AGENTS.md` instead. Updates never overwrite your own files.

## Use it in a project

The shared rules and role guides apply to every project. Keep your project's commands, checks, and standing decisions in its own `AGENTS.md`. Use `LEAD.md` for project-specific lead orders and `OWNER_RULES.md` for decisions the owner wants recorded. Copy the matching [starter files](templates/) to the project.

From the `skills/` folder, copy [`profiles/example.md`](skills/profiles/example.md) to `profiles/<your project>.md` and fill it in.

The guides mention `cr`, a separate tool that runs the work loop. This repo contains the guides and shared rules. You can use them without `cr` by keeping a short written record of the plan, assignments, reviews, and handoffs.
