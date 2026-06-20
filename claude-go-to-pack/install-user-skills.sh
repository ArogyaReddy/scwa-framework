#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills"
for d in "$ROOT/.claude/skills"/*; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  rm -rf "$HOME/.claude/skills/$name"
  cp -R "$d" "$HOME/.claude/skills/$name"
  echo "Installed $name -> $HOME/.claude/skills/$name"
done
