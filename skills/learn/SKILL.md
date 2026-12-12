---
name: learn
description: >-
  Turn an owner correction or a repeated review finding into a one-line rule
  in the right layer, proposed to the owner before it is applied.
---

# Learn

The owner corrects something once; every agent follows it. Rules live where agents read them, not in bot memory.

## Steps

1. Name the kind of mistake, not the case (e.g. called it done without using the changed screen). Write one line for that kind: imperative, checkable, no story. Fix the step that let it through. Do this for your own misses too, unasked.
2. Pick the layer, narrowest that covers it:
   - `OWNER.md`: how this owner wants things (voice, sensitive actions, who can ask).
   - Global `CLAUDE.md` / `AGENTS.md`: the owner's rules for every repo.
   - Repo `AGENTS.md`: rules for one repo.
   - A `code-quality` reference: a language or framework rule, with a source link.
3. Check the rule is not already there or contradicted. Update in place instead of adding a twin.
4. Write an eval case that reproduces the mistake: a small synthetic input in `evals/fixtures/` and `evals/cases/<name>.yaml` (format in `evals/cases/`). Run `evals/run.sh evals/cases/<name>.yaml` without the rule and with it: it must fail, then pass. No company code, names, ticket ids or personal data; the repo is public.
5. Propose it to the owner: the line, the file, the eval case and both runs, the reason. Apply only on their go.
6. Make it live; a merged PR changes nothing on the machine. In the clone (`~/orca-bots` by default): `git switch main && git pull --ff-only && bash setup/install.sh`. An `OWNER.md` rule goes in `~/.config/orca-bots/OWNER.md`, then the same install. A failed command or a `SKIPPED`, `CONFLICT` or `missing` line means not live: tell the owner and keep the item open.

## Triggers

- The owner corrects you or a worker.
- The reviewer flags the same problem on two PRs.

## Never

- Put a rule in a bot's `MEMORY.md`. Memory holds facts, not rules.
- Apply a rule before the owner agrees.
- Edit an installed copy (`~/.agents/skills`, a bot's `skills/`, `SOUL.md` or `OWNER.md`): the next install overwrites it or stops on a conflict.
- Invent a source for a `code-quality` rule; link a page you opened.
