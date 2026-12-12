# Orca bots

Two Orca bots and eight shared skills for one person shipping their own GitHub projects. Correct something once and every agent follows it. Everything personal lives in one local `OWNER.md`, never here. **No secrets.**

## Bots

| Role | Job |
| --- | --- |
| **Coordinator** | The owner's only contact. Plans, dispatches workers, keeps items, verifies CI and the reviewer's verdict, merges under the standing authorization, reports. Never writes or reviews code. |
| **Reviewer** | The merge gate. Reviews every worker PR with fresh context, never writes code, reports only to the coordinator. |

The names are yours: call the bots anything. They stay inside Orca and never appear in code, commits, PRs or issues. Role folders and skills use the neutral role names.

Workers are not bots: the coordinator starts one per task in its own worktree, and the worker owns its PR until checks are green.

## Skills

Open [Agent Skills](https://agentskills.io/specification) format: `SKILL.md` with `name` and `description`, details in `references/` loaded on demand. Any agent that reads skills can use them.

| Skill | Used by | What |
| --- | --- | --- |
| `work` | Workers | Scope, own worktree, plan before big changes, screenshots, own the PR until green |
| `code-quality` | Workers and reviewer | What good code is; `references/` for TypeScript and React |
| `review` | Reviewer | Review process, ranked findings, verdict |
| `ui-check` | Workers and reviewer | Browser pass, screenshots, one design pass |
| `voice` | Everyone | The owner's tone for PRs, issues and docs |
| `onboard` | Coordinator | New repo to project profile |
| `learn` | Coordinator and reviewer | A correction becomes a one-line rule in the right layer |
| `setup-bots` | Coordinator | Installer |

## Rule layers

A rule lives in exactly one layer. `learn` proposes it to the owner before applying.

1. `OWNER.md`: how this owner wants things (voice, worker cap, standing authorization, sensitive actions).
2. Global `CLAUDE.md` / `AGENTS.md`: the owner's rules for every repo.
3. Repo `AGENTS.md`: rules for one repo.
4. Skill references: language and framework rules, each with a source.

Bot `MEMORY.md` holds facts, never rules.

## Install

1. In Orca, create the coordinator bot under any name.
2. In its chat: "install orca-bots from https://github.com/jdflament/orca-bots".

Manually:

```bash
git clone https://github.com/jdflament/orca-bots ~/orca-bots
bash ~/orca-bots/setup/install.sh        # skills, OWNER.md, SOULs, automations
$EDITOR ~/.config/orca-bots/OWNER.md
bash ~/orca-bots/setup/create-bots.sh    # prints the reviewer offer (pass a display name): run it in the coordinator's chat
bash ~/orca-bots/setup/install.sh        # again, once the reviewer bot exists
```

Renamed bot folders go in `~/.config/orca-bots/folders` as `role=folder`. Names and avatars are set in each bot's settings and stay local.

Update: tell the coordinator "update the bots". `setup/sync.sh` updates a bot's SOUL.md and OWNER.md only while the local copy still matches the last applied one; a locally edited file is kept and the new version is saved next to it as `*.orca-bots.conflict`. It also copies every skill into each bot's `skills/` folder, where Orca lists them (links are not listed); a skill folder it did not copy is never overwritten. `install.sh` never overwrites a skill folder it did not install.

## Agent

opencode2 for every bot and worker; Claude only while its tokens last. `node setup/set-agent.mjs [agent]` switches every bot. Behaviour lives in skills, so it does not change with the agent.

## Layout

| Path | Purpose |
| --- | --- |
| `roles/<role>/SOUL.md` | Canonical SOUL per role (`coordinator`, `reviewer`) |
| `skills/` | The skills above |
| `.agents/skills` | Symlink to `skills/`, so tools that scan a project's own skills folder find them |
| `templates/` | `OWNER.md` and an optional `AGENTS.md` marker block |
| `automations/` | Optional Orca automations, all waking the coordinator; `install.sh` copies the prompt files to `~/.config/orca-bots/automations/` |
| `setup/` | Install, sync, bot offer, agent switch, validator (`python3 setup/validate.py`) |
| `evals/` | Behaviour evals for skills and roles: run `evals/run.sh` with your own Claude Code login before merging a skill or role change |

## Avatars

None are shipped. Pick your own picture per bot and upload it in the bot's settings; keep personal choices out of the repo.

## License

MIT. See [LICENSE](LICENSE).
