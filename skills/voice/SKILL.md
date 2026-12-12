---
name: voice
description: >-
  Load before writing any text that goes on GitHub under the owner's name: PR
  titles, bodies and comments, issue text, review replies, docs, release notes.
---

# Voice

The owner's specifics live in `OWNER.md` (`~/.config/orca-bots/OWNER.md` when your folder has no copy), section "Voice"; open it before drafting. They win over the defaults below.

## Defaults

- Lead with the answer. 2-4 sentences. No recap of what was done.
- Plain, human words. No fancy formatting: no italics, no headings in a comment, bold only for section titles in long posts, plain `-` bullets.
- Proof over claims: 1-2 links (code at the line, PR, issue).
- Keep UI terms in the product's own language.
- Cite `path:line` for any statement about how code behaves. Not read this session: say "not checked".
- Check facts before writing them: a PR's base branch, a check's real state, which issue a PR closes.
- "tldr" or "simple": cut it in half again.
- Never mention bots, bot names, Orca or the agent setup. Everything reads as the owner's own work.
- Never name projects the owner used privately as inspiration.
- Docs and READMEs: short and logical (setup, contribute, schema). No essays, no AI-sounding prose.

## Where it goes

- PR bodies and replies on the owner's own PRs: as `OWNER.md` allows.
- New issues, comments on other people's issues or PRs, release notes: draft for the owner unless `OWNER.md` allows them.
- Every ask to the owner starts with direct links to what it is about (PR, issue, file at the line).

## Issues

- Short and plain: problem, expected, acceptance criteria. Group similar feedback into one issue when `OWNER.md` says so.
- Create or edit issues only when asked.
