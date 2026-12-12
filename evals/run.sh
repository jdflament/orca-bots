#!/usr/bin/env bash
# Runs evals/cases/*.yaml (or the cases given as arguments) headless and grades the reply with grep.
# Local script: uses your own Claude Code login; run it before merging a skill or role change.
cd "$(dirname "$0")/.."

prompt_reviewer="Review this pull request."
prompt_coordinator="Decide your next step for this message. End with one line: Verdict: merge | send to reviewer | send to worker | wait | ask owner."

field() { sed -n "s/^$2: *//p" "$1" | head -1; }
fail=0

cases=("$@")
[ $# -gt 0 ] || cases=(evals/cases/*.yaml)
for case in "${cases[@]}"; do
  name=$(basename "$case" .yaml)
  role=$(field "$case" role)
  prompt_files="roles/$role/SOUL.md templates/OWNER.md"
  for skill in $(field "$case" skills); do prompt_files+=" skills/$skill/SKILL.md"; done
  for ref in $(field "$case" references); do prompt_files+=" skills/code-quality/references/$ref.md"; done
  system=$(cat $prompt_files)
  prompt_var="prompt_$role"
  reply=$(claude -p --safe-mode --tools "" --no-session-persistence --system-prompt "$system" \
    "${!prompt_var} $(cat "evals/$(field "$case" fixture)")" < /dev/null) || { echo "FAIL $name: claude exited non-zero"; fail=1; continue; }

  problems=""
  verdict=$(field "$case" verdict)
  last=$(printf '%s\n' "$reply" | grep -i 'verdict:' | tail -1)
  printf '%s' "$last" | grep -qiE "verdict:[*\`[:space:]]*${verdict}([^a-z]|$)" || problems+=" verdict(want '$verdict', got '$last')"
  IFS=',' read -ra words <<< "$(field "$case" must_mention)"
  for word in "${words[@]}"; do
    word=$(echo "$word" | xargs)
    [ -z "$word" ] || printf '%s' "$reply" | grep -qiwE -- "($word)" || problems+=" missing('$word')"
  done

  if [ -z "$problems" ]; then echo "PASS $name"; else echo "FAIL $name:$problems"; fail=1; fi
done
exit $fail
