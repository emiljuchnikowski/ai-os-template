# Raycast → AI OS bridge (optional, macOS)

Two Raycast Script Commands that connect fast one-shot work (Raycast) with the OS context (this repo).

## One-time setup
1. If your OS repo lives somewhere other than `~/Projects/ai-os`, either edit `AI_OS_DIR` at the top of both scripts or export `AI_OS_DIR` in your shell profile.
2. Raycast → Settings → Extensions → **Add Script Directory** → point at `<repo>/tools/raycast`. The two commands appear immediately; assign hotkeys or aliases (suggested: `ask` and `cap`).

## Commands

| Command | What it does | Mode |
|---|---|---|
| **Ask AI OS** (`ask-ai-os.sh`) | Runs `claude -p "<question>"` inside the repo, so the answer uses CLAUDE.md, `context/`, memory and skills. Output shows in the Raycast window. | fullOutput (takes ~10–60 s) |
| **Capture to AI OS** (`capture-to-ai-os.sh`) | Appends `- [ ] YYYY-MM-DD HH:MM — <text>` to `context/inbox.md` under `## Open`. Instant. | compact |

## Limits (by design)
- **Ask AI OS is read-only in practice**: `claude -p` runs non-interactively, so permission prompts auto-deny — mutations (files, git, sending anything) belong in a full Claude Code session.
- **Capture does not commit** — entries live in the working tree; the next supervised session carries them into git history.
- Inbox processing rules live in `context/inbox.md`; `/brief` reads open items every morning.
