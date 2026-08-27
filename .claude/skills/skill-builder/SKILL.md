---
name: skill-builder
description: Builds a new skill by reverse-engineering a successful session, or forward from a goal. Use when a process/prompt has been repeated ≥2 times or the owner says "make this a skill".
---

# Skill-builder — session → skill

## Mode A: reverse-engineering (preferred)
We just did something end-to-end and the result was good:
1. Review the current conversation: what was the goal? what steps? which tools/connections? what questions did I ask the owner? what did we correct along the way?
2. Save it as `.claude/skills/<name>/SKILL.md` — frontmatter with `name` and `description` (the description MUST say WHEN to use the skill; that's what it's found by). Skill directory names in English.
3. Treat the first use as a test — see trust phases below.

## Mode B: build it forward
The owner describes the goal and typical tools → you draft the skill → run it on a real case → iterate. A skill may need several attempts — that's not wasted time ("every use = training").

## Trust phases (bike method — record the phase in SKILL.md)
1. **Phase 1 — hand-held:** the skill only proposes; the owner approves every step.
2. **Phase 2 — assisted:** the skill executes; the owner reviews the result before it's used.
3. **Phase 3 — autonomous:** the skill runs unsupervised; only now is it a Cadence candidate.
Phase promotion only by the owner's decision, after min. 3 successful uses. Skills with outbound actions (mail/messages/mutations) never exceed phase 2.

## After every use of any skill
Owner feedback ("this was good, this was weak") goes into SKILL.md IMMEDIATELY — a skill evolves with every use.
Commit: `feat: add/update <name> skill`.
