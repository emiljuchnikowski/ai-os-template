# Connections — registry

Principle (bike method): one connection at a time, read-only at the start, permissions widened only after a trust period.
An entry = what it's for, scope, how to test it, status. This file is a *claim about reality* — `/audit` checks it weekly, so keep it true.

## Active

### [Example] Google Calendar (connector)
- **For:** daily schedule — which calendars count, which are noise.
- **Scope:** read-only (creating events only with confirmation).
- **Test:** "what's on my calendar tomorrow?" → live list of events.
- **Status:** ⏳ to connect

> Copy the block above for every connection you add. Delete it once you have real entries.
> Typical candidates: calendar, notes/wiki (Notion, Obsidian), task manager (Todoist, Linear, Jira), email (via an automation layer such as n8n — credentials live there, never in the OS), GitHub, time tracking, accounting.

## To connect (priority order, one at a time)

1. [next connection]
2. [the one after]

## Permission-change journal

Every scope change gets a row — this is the audit trail the bike method depends on.

| Date | Connection | Change | Reason |
|---|---|---|---|
| YYYY-MM-DD | all | start read-only | bike method |
