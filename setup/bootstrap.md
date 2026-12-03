# Bootstrap checklist

Red does all of this through the `setup-bots` skill; this list is for checking or doing it by hand.

1. **Red**: create the coordinator in Orca's Bots sidebar, named Red (folder `red`).
2. **Install**: `bash setup/install.sh` (skills, `~/.config/orca-bots/OWNER.md`, SOULs). Re-run after every `git pull`. It also removes the old `ob-*` skills.
3. **Owner profile**: fill `~/.config/orca-bots/OWNER.md`; bot folders not named `red` and `blue` go in `~/.config/orca-bots/folders` as `role=folder`.
4. **Blue**: `bash setup/create-bots.sh` prints the offer; run it, press **Create bot**, then `bash setup/install.sh` again.
5. **Avatars**: upload `assets/avatars/coordinator.png` on Red and `assets/avatars/reviewer.png` on Blue.
6. **Agent**: `node setup/set-agent.mjs` puts every bot on opencode2 (pass `claude` to switch).
7. **Permissions**: allow routine commands; keep force-push, posts and deletes on ask.
8. **Connectors**: GitHub on Red and Blue.
9. **Automations**: create only what you need from `automations/README.md`, test with `run`, then enable.
10. **Retire the old fleet**: delete Captain, Reviewer, Experience and Issues in the Bots sidebar once Red and Blue run.
