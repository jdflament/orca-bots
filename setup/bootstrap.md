# Bootstrap checklist

The coordinator does all of this through the `setup-bots` skill; this list is for checking or doing it by hand.

1. **Coordinator**: create it in Orca's Bots sidebar under any name.
2. **Install**: `bash setup/install.sh` (skills, `~/.config/orca-bots/OWNER.md`, SOULs, `~/.config/orca-bots/automations/`; every skill is also copied into each bot's `skills/` folder, which is what Orca's Skills section lists). Re-run after every `git pull`. It also removes the old `ob-*` skills.
3. **Owner profile**: fill `~/.config/orca-bots/OWNER.md`; renamed bot folders go in `~/.config/orca-bots/folders` as `role=folder`.
4. **Reviewer**: `bash setup/create-bots.sh <name>` prints the offer; run it, press **Create bot**, then `bash setup/install.sh` again.
5. **Names and avatars**: set them in each bot's settings (local only).
6. **Agent**: `node setup/set-agent.mjs` puts every bot on opencode2 (pass `claude` to switch).
7. **Permissions**: allow routine commands; keep force-push, posts and deletes on ask.
8. **Connectors**: GitHub on the coordinator and the reviewer.
9. **Automations**: create only what you need from `automations/README.md`, test with `run`, then enable.
