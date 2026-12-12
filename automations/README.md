# Automations

Optional. Create disabled, inspect, run once, then enable. Every automation wakes the coordinator, so you keep one chat. The coordinator creates these per project after `onboard`, with the owner's go.

```bash
ORCA=/Applications/Orca.app/Contents/Resources/bin/orca
REPO=owner/repo   # scope with in=owner/repo
```

## PR opened

```bash
$ORCA automations create --name "Coordinator: PR opened" --bot "<coordinator name>" \
  --on "github.pull_request_opened in=$REPO" --runs-in chat --results-to none \
  --prompt "A PR opened. If a worker owns it, ask the reviewer to gate it. Report only if the owner must act." \
  --disabled --json
```

## Queue sweep (catches what events miss)

The precheck exits non-zero (skip, no tokens) when there is nothing to do.

```bash
$ORCA automations create --name "Coordinator: queue sweep" --bot "<coordinator name>" \
  --trigger "0 */2 * * *" --runs-in chat --results-to none \
  --precheck "test \"\$(gh pr list --repo $REPO --json number --jq length)\" -gt 0" \
  --prompt "Sweep: red CI, conflicts, green PRs to merge under the standing authorization, stalled workers. Hand each to its worker; stay silent if nothing changed." \
  --disabled --json
```

## Watch a PR (the coordinator runs this itself)

One wait on CI, conflicts, reviews, comments, merge and close for that PR. Needs the GitHub connector.

```bash
$ORCA automations watch-pr owner/repo#123 --bot "<coordinator name>" \
  --prompt "Send each failure or review comment to the PR's worker; say when it is ready to merge" --json
```

## Cleanup (daily)

Closes idle terminals and removes worktrees whose PR is merged or closed, never one with a live worker or uncommitted work. The prompt is `cleanup.md`, which `setup/install.sh` copies to `~/.config/orca-bots/automations/`.

```bash
$ORCA automations create --name "Coordinator: cleanup" --bot "<coordinator name>" \
  --trigger "0 18 * * *" --runs-in new --results-to none \
  --prompt "Read ~/.config/orca-bots/automations/cleanup.md and do it." \
  --disabled --json
```

Check `orca automations create --help` for the event names your Orca build supports.

## Manage

```bash
$ORCA automations list --json
$ORCA automations run <id> --json      # manual test, bypasses precheck
$ORCA automations edit <id> --enabled --json
$ORCA automations runs --id <id> --json
$ORCA automations remove <id> --json
```

Never enable before a manual `run` produces a report you approve. Prefer events over schedules; every schedule gets a `--precheck`.
