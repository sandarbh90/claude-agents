#!/usr/bin/env bash
# Installs the Claude Code subagents.
#   ./scripts/install.sh                  -> ~/.claude/agents (all your projects)
#   ./scripts/install.sh ../web-e2e-tests -> <repo>/.claude/agents (that project only)
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
if [[ $# -ge 1 ]]; then TARGET="$1/.claude/agents"; else TARGET="$HOME/.claude/agents"; fi
mkdir -p "$TARGET"
cp "$HERE"/agents/*.md "$TARGET"/
echo "Installed agents to $TARGET:"; ls -1 "$TARGET"
