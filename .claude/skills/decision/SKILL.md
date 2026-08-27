---
name: decision
description: Appends a decision to decisions/log.md (append-only). Use when the conversation reaches an agreement worth remembering ("we decided that...", "from today we do...").
---

# Decision — the decision journal

Append AT THE END of `decisions/log.md` (never edit old entries):

```
## YYYY-MM-DD — [title]
- **Decision:** ...
- **Why:** ... (context + rejected alternatives)
- **Consequences:** ...
```

If the decision changes how the OS operates → also update `CLAUDE.md`. Commit: `docs: decision — <title>`.

**Checklist before committing:**
- Does this decision change the scope, permissions or write target of ANY connection? → update `connections.md` (the connection entry + a permission-journal row) IN THE SAME session, same commit. A permission registry that lags behind decisions is poisoning in the one file whose only job is to tell the truth.
- Is the "Why" field a story invented after the fact for a decision already made? If so, say so in "Consequences" instead of hiding it.
- Is it cheaply reversible, or a bet with no exit? If the answer is uncomfortable, write it into "Consequences" rather than omit it.
