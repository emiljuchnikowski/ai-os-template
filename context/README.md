# Context — the knowledge layer

This folder is what makes the OS *yours*. Write it in whatever language you think in.

## What belongs here (and what doesn't)

- **Expertise context** (belongs here): who you are, goals, rules, clients and their quirks, team, pricing logic, style. Stable facts an agent should never have to guess.
- **Situational context** (does NOT belong here): live states, snapshots, today's numbers. Those are fetched just-in-time through `connections.md`. Situational data sitting in files goes stale and poisons answers — `/audit` flags it.

## Files

- `profile.md` — who you are
- `north-star.md` — the one goal, its metrics, and 90-day priorities
- `inbox.md` — quick-capture inbox (fed by `tools/raycast/capture-to-ai-os.sh`, read by `/brief`)
- domain folders (`company/`, `personal/`, `growth/`, `content/`) — rename/add/remove to fit your life, and keep the domain list in `CLAUDE.md` in sync
- `books/` — raw source texts you distill into reference skills (see its README)

## Rules

- One fact, one place. If it exists in two files, dedupe and keep a single canonical location.
- Relative dates ("next week") get converted to absolute (YYYY-MM-DD) — the context-curator agent does this.
- Stale or superseded content moves to `archives/` — never delete.
