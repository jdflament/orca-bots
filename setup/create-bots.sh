#!/usr/bin/env bash
# Print the offer for Blue, the reviewer bot. Run from Red's chat after Red exists.
# Pass another display name as the first argument if you want one.
# Nothing is created until the owner presses "Create bot" on the card.
# If the bot folder is not `blue`, map it in ~/.config/orca-bots/folders as `reviewer=<folder>`.
# Then: `bash setup/install.sh` installs the SOULs from roles/.
set -euo pipefail
ORCA="${ORCA_CLI_COMMAND:-/Applications/Orca.app/Contents/Resources/bin/orca}"
NAME="${1:-Blue}"

printf '%s bot create --offer --name %q --purpose %q --agent opencode2 --json\n' "$ORCA" "$NAME" \
  "Merge gate: reviews every worker PR with fresh context, never writes code."
