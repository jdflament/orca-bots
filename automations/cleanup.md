# Cleanup

Close terminals nobody uses and remove worktrees whose work has shipped. When unsure, keep it and list it.

Only two commands may change anything: `orca terminal close --terminal <handle>` and `orca worktree rm --worktree path:<path> --json`, never with `--force` or `--delete-branch`. No rm, push, stash, prune or branch delete.

1. Live worker: any row of `orca orchestration worker-list --json` not `released`. Match it to terminals and worktrees by workspace path.
2. Terminals (`orca terminal list --json`): close one only with no live worker in its workspace, no agent mid-turn, `lastOutputAt` older than 6 hours and nothing typed at its prompt (`orca terminal read --terminal <handle> --screen` when unsure). Never your own session or a bot chat.
3. Worktrees (`orca worktree list --json`, rows with `isMainWorktree: false` only): keep one with uncommitted changes (`git -C <path> status --short`), a detached HEAD, the default branch, a live worker or an open terminal. Its PRs: `(cd <path> && gh pr list --head <branch> --state all --json number,state,url)`. Remove it when a PR is MERGED or CLOSED and none is OPEN.
4. Final message: closed terminals (title, idle time), removed worktrees (path, branch, PR link), kept candidates with the reason. Never quote a secret seen on a screen; say where it is.
