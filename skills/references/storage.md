# Storage habits

## Every job

- Work in your job scratch or a `$TMPDIR` folder you name, within ALLOWED FILES.
- Put `KEEP` in a folder that must stay.
- List scratch as `left: <paths and sizes>` before the report ending. For a one-line blocked review, use the check-in instead. Follow the project's cleanup schedule.

## Lead only (cr-orchestrate)

- The scheduled storage job updates the storage report and tidies idle prompt caches and known temp folders unchanged for 24 hours.
  Finished checkouts need six hours of grace, a clean worktree, and all local branches and tags published to origin.
- Runs: preview with `cr close RUN`, then `cr close RUN --apply`. Leftovers: preview with `cr storage tidy`, then `cr storage tidy --apply ID`.
  Undo with `cr storage restore ID` for storage moves or `cr trash restore PATH` for run trash. Use `cr trash purge --now` only with the owner's yes.
- The three tidy classes start on: `idle-prompt-cache`, `known-temp` and `finished-checkout`. Preview any other class with
  `cr storage preview CLASS` before `cr storage enable CLASS`. Turn a rule off with `cr storage disable CLASS`.
- Set alerts in the `space` rows of the storage control directory's `retention.tsv`. The `days` field of each `space-levels`
  row holds alarm and warning thresholds in GB.
