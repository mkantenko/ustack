#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
agents="$HOME/.agents/skills"
claude="$HOME/.claude/skills"
antigravity="$HOME/.gemini/config/skills"
mkdir -p "$agents" "$claude" "$antigravity"

for dir in "$repo"/skills/*/; do
  name="$(basename "$dir")"
  for target in "$agents/$name" "$claude/$name" "$antigravity/$name"; do
    if [[ -e "$target" && ! -L "$target" ]]; then
      echo "skip $target: a real directory is in the way" >&2
      continue 2
    fi
  done
  ln -sfn "$repo/skills/$name" "$agents/$name"
  ln -sfn "$agents/$name" "$claude/$name"
  ln -sfn "$agents/$name" "$antigravity/$name"
  echo "linked $name"
done
