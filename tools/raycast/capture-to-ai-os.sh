#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Capture to AI OS
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 📥
# @raycast.packageName AI OS
# @raycast.argument1 { "type": "text", "placeholder": "thought / task / link" }

# Documentation:
# @raycast.description Instant capture into context/inbox.md of the AI OS repo — /brief picks open items up every morning

AI_OS_DIR="${AI_OS_DIR:-$HOME/Projects/ai-os}"
INBOX="$AI_OS_DIR/context/inbox.md"

if [ ! -f "$INBOX" ]; then
  echo "inbox.md not found — is the AI OS repo in place?" >&2
  exit 1
fi

# Append under the "## Open" section marker so the file keeps its structure.
ENTRY="- [ ] $(date '+%Y-%m-%d %H:%M') — $1"
awk -v entry="$ENTRY" '
  { print }
  /^## Open$/ { print entry }
' "$INBOX" > "$INBOX.tmp" && mv "$INBOX.tmp" "$INBOX"

echo "Captured to AI OS inbox"
