---
name: onboard
description: Interview that fills gaps in the OS context layer. Use on first setup of the OS, or whenever /audit reports gaps in the Context layer.
---

# Onboard — fill the context gaps

Don't lecture, interview. Ask ONLY about what's missing.

## Step 1: Detect gaps
Read `context/` and check which of these are empty or thin:
1. **Profile** (`profile.md`): identity, roles, work rhythm, collaboration style.
2. **North star** (`north-star.md`): one goal as a number/date/deliverable. If the owner says something vague ("grow the business"), push back — require a number, a deadline, or a deliverable.
3. **Domains** (`context/<domain>/`): per-domain basics — for company: what it does, clients, team; adapt per domain.
4. **Voice samples** (`context/content/voice.md`): HARD RULE — samples must be PASTED from real past writing, not written during the conversation. If the owner starts composing new prose, refuse: "Stop — paste raw text from a recent email/post. Text written now is already shaped by our conversation." Ask for 2 samples.
5. **90-day priorities**: each needs a number, deadline, or deliverable.

## Step 2: Interview
One question at a time, only about detected gaps. Write answers to the right `context/` files IMMEDIATELY (so the interview survives an interruption).

## Step 3: Close
- Update `CLAUDE.md` (the "Who ... is" section and the domain list) if new facts appeared.
- Show the list: what was filled, what's still missing.
- Commit: `feat: onboard — fill context gaps`.
