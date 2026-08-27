---
name: brief
description: Morning brief — calendar, tasks, deadlines, inbox + a suggested day plan. Use in the morning or on "what's today?" / "brief".
---

# Brief — morning review + suggested plan

**Read-only.** The brief SUGGESTS a plan; the owner decides. If you later automate delivery (posting the brief somewhere on a schedule), record that write target as an explicit exception in `CLAUDE.md` Safety rules first.

## Gather (in parallel; skip unavailable connections with a note)
0. **Day of week FIRST:** run `date '+%Y-%m-%d %A'` — the day drives the rules (e.g. which topics apply Mon–Wed, what belongs to Friday). NEVER assume the day from memory or from a previous brief; a brief signed with the wrong weekday applies the wrong rules and no one notices.
1. **Calendar:** today + tomorrow. Only the calendars that matter (list them here once connected); recurring series that are long dead are noise, not plan — don't report them.
2. **Tasks** (task manager / project tool, once connected): assigned items — overdue and high-priority go to "Needs attention". Only REPORT state; don't reorder the owner's queue unless asked. Watch tool defaults that resurface archived/deleted items — filter them out explicitly.
3. **Context deadlines:** dates from `context/` (e.g. the 90-day priorities in `north-star.md`), open decisions from the latest handoff in `archives/handoffs/` (no files = skip silently).
4. **Inbox:** open items in `context/inbox.md` ("## Open") — candidates for the plan; an entry older than 3 days → escalate. READ-ONLY — checking items off belongs to supervised sessions.

## Output format (concise)
- **Today:** events with times (+ tomorrow in one sentence).
- **Needs attention:** overdue/priority tasks, calendar collisions, data gaps, external blockers ("waiting on X" — the only action for those is a nudge).
- **Focus of the day:** 1–3 items closest to the north star (`context/north-star.md`) — derived from the 90-day priorities and today's calendar, not from the task backlog.
- **Suggested plan:** prioritized list (e.g. ABCDE: A = must today, B = should, C = could, D = delegate, E = eliminate), each item on its own line.

## Evolution
Every piece of owner feedback ("don't plan X on Fridays", "this label means an external blocker") gets written into THIS file immediately — the brief learns or it decays.
