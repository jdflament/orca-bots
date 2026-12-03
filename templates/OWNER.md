# Owner profile

Every bot reads this file first. Keep it short; it lives outside the repo (default `~/.config/orca-bots/OWNER.md`) and `setup/sync.sh apply` copies it into each bot folder. No secrets. Comments show filled examples; replace them.

## Who
- Name, GitHub login:
- Timezone, working days:

## Voice (read by the `voice` skill)
- Length, tone, language, terms kept in another language:
- Shortcuts:
<!-- Plain, 2-4 sentences, 1-2 GitHub links as proof. "tldr" = cut in half again. -->

## Code principles
- Your global rules file (CLAUDE.md / AGENTS.md), with its path:
<!-- ~/.claude/CLAUDE.md. Repo conventions decide file locations; design follows code-quality. -->

## Work
- Worker cap (one at a time unless files do not overlap):
- Agent for bots and workers, and the fallback:
- Issues: who writes them, how feedback is grouped:
<!-- 1. opencode2, Claude only while its tokens last. The coordinator writes issues; similar feedback goes into one issue, one PR may close several. -->

## Standing authorization (the coordinator acts and tells)
- Merge when CI is green and the reviewer says `merge`, through the repo's merge queue, never `--admin`:
- PR bodies, replies and resolving threads on bot PRs; rebasing bot branches; re-running CI.
<!-- yes, every repo I hand over -->

## Sensitive actions (always ask)
- force-push, deleting branches or data, new paid services, secrets, CI or release workflow changes, major dependency bumps, comments on other people's issues or PRs, issues or PRs nobody requested, changes to this repo.
<!-- Everything must run for free: no paid certs or services. -->

## Projects
- Repos or folders:
