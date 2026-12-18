#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${COPILOT_HOME:-$HOME/.copilot}"

mkdir -p "$DEST/agents" "$DEST/skills"
cp "$SRC"/agents/*.agent.md "$DEST/agents/"
for skill in "$SRC"/skills/*; do
  [ -d "$skill" ] || continue
  rm -rf "$DEST/skills/$(basename "$skill")"
  cp -R "$skill" "$DEST/skills/"
done

echo "Instalado em $DEST"
echo "Agente: mobile-feature | Skills: $(ls "$SRC/skills" | wc -l | tr -d ' ')"
