#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Ask AI OS
# @raycast.mode fullOutput

# Optional parameters:
# @raycast.icon 🧠
# @raycast.packageName AI OS
# @raycast.argument1 { "type": "text", "placeholder": "question for the OS" }

# Documentation:
# @raycast.description One-shot question to the AI OS — claude -p with full repo context (CLAUDE.md, context/, memory)

# Non-interactive run: read-only tools work without prompts; anything that
# mutates (files, git, external systems) belongs in a full Claude Code session.
AI_OS_DIR="${AI_OS_DIR:-$HOME/Projects/ai-os}"
cd "$AI_OS_DIR" || exit 1
export PATH="$HOME/.local/bin:$PATH"
claude -p "$1"
