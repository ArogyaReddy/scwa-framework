#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-.}"
ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$TARGET/.claude/skills"
cp "$ROOT/.claude/CLAUDE.md" "$TARGET/.claude/CLAUDE.md"
for d in "$ROOT/.claude/skills"/*; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  rm -rf "$TARGET/.claude/skills/$name"
  cp -R "$d" "$TARGET/.claude/skills/$name"
  echo "Installed $name -> $TARGET/.claude/skills/$name"
done
echo "Installed CLAUDE.md -> $TARGET/.claude/CLAUDE.md"
