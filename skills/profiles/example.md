# Example project facts

Repository: `example-team/garden-notes`. Garden Notes is an example app for tracking garden tasks. The main branch is protected. Work on a separate branch and use a pull request.

## Routing and project material

The lead assigns a builder and a reviewer from different AI families. Read the project's lead orders and owner rules before starting.

## Checks

Run `make check` from the project folder. Run `make test-ui` when a change affects the screen. Both commands must pass before delivery.

## Database

The app uses SQLite. Tests create a disposable database with sample garden entries.

## Live install

The owner approves live updates. Use the test setup for installation checks.

## Pull requests

Explain what changed, list the checks you ran, and say what risk remains.

## Owner's devices and design

Check the app on a phone and a desktop browser. Put today's garden tasks at the top of the page.

## Where things are

Build and run instructions are in the project README. Project rules are in `AGENTS.md` and the test plan is in `TEST_PLAN.md`.
