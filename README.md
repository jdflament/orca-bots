# Orca bots

Two Orca bots and eight shared skills for one person shipping their own GitHub projects. Correct something once and every agent follows it. Everything personal lives in one local `OWNER.md`, never here. **No secrets.**

## Bots

| Bot | Role | Job |
| --- | --- | --- |
| <img src="assets/avatars/coordinator.png" width="48"> **Red** | Coordinator | The owner's only contact. Plans, dispatches workers, keeps items, verifies CI and Blue's verdict, merges under the standing authorization, reports. Never writes or reviews code. |
| <img src="assets/avatars/reviewer.png" width="48"> **Blue** | Reviewer | The merge gate. Reviews every worker PR with fresh context, never writes code, reports only to Red. |

Red and Blue are the player and the rival from the first-generation games. The names stay inside Orca: code, commits, PRs and issues never mention bots. Role folders and skills use the neutral names `coordinator` and `reviewer`.

Workers are not bots: Red starts one per task in its own worktree, and the worker owns its PR until checks are green.

## Skills

Open [Agent Skills](https://agentskills.io/specification) format: `SKILL.md` with `name` and `description`, details in `references/` loaded on demand. Any agent that reads skills can use them.

| Skill | Used by | What |
| --- | --- | --- |
| `work` | Workers | Scope, own worktree, plan before big changes, screenshots, own the PR until green |
| `code-quality` | Workers and Blue | What good code is; `references/` for TypeScript and React |
| `review` | Blue | Review process, ranked findings, verdict |
| `ui-check` | Workers and Blue | Browser pass, screenshots, one design pass |
| `voice` | Everyone | The owner's tone for PRs, issues and docs |
| `onboard` | Red | New repo to project profile |
| `learn` | Red and Blue | A correction becomes a one-line rule in the right layer |
| `setup-bots` | Red | Installer |

## Rule layers

A rule lives in exactly one layer. `learn` proposes it to the owner before applying.

1. `OWNER.md`: how this owner wants things (voice, worker cap, standing authorization, sensitive actions).
2. Global `CLAUDE.md` / `AGENTS.md`: the owner's rules for every repo.
3. Repo `AGENTS.md`: rules for one repo.
4. Skill references: language and framework rules, each with a source.

Bot `MEMORY.md` holds facts, never rules.

## Install

1. In Orca, create a bot named Red.
2. In its chat: "install orca-bots from https://github.com/jdflament/orca-bots".

Manually:

```bash
git clone https://github.com/jdflament/orca-bots ~/orca-bots
bash ~/orca-bots/setup/install.sh        # skills, OWNER.md, SOULs
$EDITOR ~/.config/orca-bots/OWNER.md
bash ~/orca-bots/setup/create-bots.sh    # prints the offer for Blue: run it in Red's chat
bash ~/orca-bots/setup/install.sh        # again, once Blue exists
```

Then upload the avatars in each bot's settings (Orca has no CLI for avatars) and follow `setup/bootstrap.md`.

Update: tell Red "update the bots". `setup/sync.sh` updates a bot's SOUL.md and OWNER.md only while the local copy still matches the last applied one; a locally edited file is kept and the new version is saved next to it as `*.orca-bots.conflict`. `install.sh` never overwrites a skill folder it did not install.

## Agent

opencode2 for every bot and worker; Claude only while its tokens last. `node setup/set-agent.mjs [agent]` switches every bot. Behaviour lives in skills, so it does not change with the agent.

## Layout

| Path | Purpose |
| --- | --- |
| `roles/<role>/SOUL.md` | Canonical SOUL per role (`coordinator` = Red, `reviewer` = Blue) |
| `skills/` | The skills above |
| `templates/` | `OWNER.md` and an optional `AGENTS.md` marker block |
| `automations/` | Optional Orca automations, all waking Red |
| `assets/avatars/` | Bot avatars |
| `setup/` | Install, sync, bot offer, agent switch, validator (`python3 setup/validate.py`) |

## Avatars

Gen 1 trainer sprites, upscaled: `coordinator.png` is Red, `reviewer.png` is Blue (recoloured blue). Sprites © Nintendo / Game Freak / The Pokémon Company; personal use only.

## License

MIT. See [LICENSE](LICENSE).
