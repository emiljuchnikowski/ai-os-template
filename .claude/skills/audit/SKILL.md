---
name: audit
description: Weekly 4C gap report per domain + OS truth checks (read-only, scored). Use weekly (e.g. Friday) or when the owner asks "how is my AI OS doing".
---

# Audit — 4C gaps + truth checks

Read-only: change NO files except writing the report. Delegate analysis to the **os-auditor** agent (it has no write tools by design). Motto: **"does my OS still tell the truth?"** — indexes and steering files are claims about reality; the audit checks every claim against the actual state.

## Part 1 — 4C scoring
For each domain (per the list in `CLAUDE.md`), score each layer 0–5:
1. **Context** — would a fresh session answer the domain's control questions without searching?
2. **Connections** — is the domain's data reachable live (calendar, tasks, tools) without pasting?
3. **Capabilities** — is there a skill that turns a short command into an artifact for this domain?
4. **Cadence** — does anything happen without being asked? (0 is fine for the first weeks — cadence is deliberately last)

## Part 2 — truth checks
1. **Routing integrity** — every path, skill, agent and connection named in `CLAUDE.md`, `connections.md` and skills exists on disk; and the reverse: files in `context/` and `.claude/` that nothing routes to (orphans — unfindable without searching).
2. **Index truth** — declared vs actual: the skill list in `CLAUDE.md` vs `.claude/skills/`, agents vs `.claude/agents/`, domains vs `context/` folders, `connections.md` vs connections that actually work. If you build reference skills (with a `chapters/` dir), also check their wiring: every declared consumer skill must actually reference them — an unreferenced reference skill is invisible at runtime.
3. **Freshness** — classify each source and key context file: 🟢 fresh (updated on rhythm) / 🟡 drifting (rhythm slipping) / 🔴 frozen (was supposed to live, stands still) / ⚫ retired (should move to `archives/`) / 🔵 on-demand (no change is fine).
4. **Four context-failure modes** — hunt for concrete instances: **poisoning** (a false/stale fact stated as true), **bloat** (a file so big the signal drowns — segmentation candidate), **confusion** (a missing fact an agent would guess), **clash** (contradicting facts between files — name the newer source, mark the older for archiving).
5. **Expertise vs situational** — expertise context (who, goals, rules) belongs in `context/` files; situational context (states, snapshots, live data) should be fetched just-in-time via connections. Flag situational data rotting in `context/` and expertise you have to fetch from external systems.

## Report → `archives/audits/YYYY-MM-DD-audit.md`
- Table: domain × 4C with scores + total and delta vs the previous audit (start by reading the previous report in `archives/audits/`).
- Truth-check table: routing / index / freshness / failure modes / placement — 🟢🟡🔴 + one-line reason each.
- **"What would get a wrong answer today?"** — 2–3 concrete questions the owner could ask right now and get a wrong answer, with the cause (the shortest proof a gap is real).
- **Fix list awaiting approval** (bike method — the audit changes nothing), grouped: (a) quick file fixes, (b) routing/index, (c) data catch-up, (d) cadence candidates — section (d) feeds `/level-up`.
- **Rhythm check:** for each OS rhythm (brief, audit, level-up, ...) apply "never miss twice" — one miss is noise, two in a row means the rhythm is collapsing and needs action, not a note. Check it on data you already have (commits, report dates); don't build a new tracker.
- Top 3 gaps, each with one concrete corrective action (one of them = the `/level-up` candidate).
- Commit: `docs: weekly 4C audit`.
