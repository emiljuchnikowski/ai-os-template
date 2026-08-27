# AI OS Template

A file-based **AI Operating System** you run inside [Claude Code](https://claude.com/claude-code). One git repository holds everything the AI needs to work *for* you instead of just chatting *with* you: who you are, what you're aiming at, what it may touch, and what it knows how to do.

This template is the sanitized skeleton of a working personal setup ([emiljuchnikowski](https://github.com/emiljuchnikowski)'s AI OS), built on the **4C / 3M** frameworks from Nate Herk's course and [nateherkai/AIS-OS](https://github.com/nateherkai/AIS-OS) (MIT). All personal content has been cut out — what remains is the structure, the starter skills, and the safety model.

## The idea in 30 seconds

- **Everything is files and folders.** Context lives in markdown, decisions in an append-only log, capabilities in skills. Git is the memory.
- **Context is king, not the model.** A well-fed repo beats a clever prompt. Work inside the OS by default, not in the browser.
- **The OS is a mentor, not a chatbot.** It should push back, remember agreements, and get one lever better every week.

## The 4 Cs — where things live

| Layer | Location | Test that it works |
|---|---|---|
| **1. Context** | `context/` | A fresh session answers "what does my company do and who do I work with?" without searching |
| **2. Connections** | `connections.md` | "What's on my calendar tomorrow?" → live data, no pasting |
| **3. Capabilities** | `.claude/skills/` | A short command produces a finished artifact |
| **4. Cadence** | schedules | Something useful happens without you asking — added **only after** the workflow works manually |

Build them in that order. Cadence comes last on purpose.

## Quick start

1. **Use this template** (GitHub "Use this template" button) or clone it, then open the folder in Claude Code.
2. Do a find-and-replace pass on the `[bracketed placeholders]` in `CLAUDE.md` — name, domains, out-of-scope areas.
3. Run **`/onboard`** — the OS interviews you and fills `context/` (profile, north star, domains, voice samples).
4. Connect **one** external system (calendar is a good first), record it in `connections.md`, test it live.
5. Next morning, run **`/brief`**. From then on: `/audit` weekly, `/level-up` weekly, `/decision` whenever something is agreed, `/session-handoff` before ending a long session.

## Starter skills

| Skill | What it does | Rhythm |
|---|---|---|
| `/onboard` | Interview that fills gaps in `context/` | once, then after audits |
| `/brief` | Morning brief: calendar, tasks, deadlines, inbox → suggested day plan | daily |
| `/audit` | 4C scoring per domain + truth checks ("does my OS still tell the truth?") | weekly |
| `/level-up` | 3M interview (Mindset → Method → Machine) ending in ONE shipped automation | weekly |
| `/decision` | Appends an agreement to `decisions/log.md` | as it happens |
| `/skill-builder` | Turns a session you just did (or a goal) into a new skill | when a process repeats ≥2× |
| `/session-handoff` | State dump before `/clear` or switching tools | end of long sessions |

Two starter agents in `.claude/agents/`: **context-curator** (maintains `context/` after big sessions) and **os-auditor** (read-only auditor used by `/audit`).

## The safety model (bike method)

Like teaching a kid to ride a bike: training wheels first, one freedom at a time.

- Every connection starts **read-only**. Permissions widen one at a time, after a trust period.
- **Outbound actions** (email, messages, mutations in external systems) always require your confirmation.
- **Scheduled jobs only read and report.** Every exception gets an explicit, narrow write-target list recorded in `CLAUDE.md` *before* the job first runs.
- Skills earn autonomy through **trust phases** (propose → execute-and-review → autonomous); see `/skill-builder`.
- **Secrets never live in the repo.** Tokens go in your OS keychain or the tools that need them.

The deeper principle: **instructions ≠ capabilities**. Don't rely on the model promising to behave — don't give the tool the permission in the first place.

## Repository map

```
CLAUDE.md            ← operating manual: who you are, the rules, the skill index
README.md            ← this file
connections.md       ← registry of external connections + permission-change journal
context/             ← the knowledge layer (yours to fill; any language)
  profile.md         ← who you are
  north-star.md      ← the one goal + metrics + 90-day priorities
  inbox.md           ← quick-capture inbox (see tools/raycast)
  company|personal|growth|content/   ← domain folders — rename to fit your life
  books/             ← source texts you distill into reference skills (gitignored content)
decisions/log.md     ← append-only decision journal
archives/            ← nothing is deleted, things are moved here
.claude/skills/      ← capabilities (the 7 starters)
.claude/agents/      ← subagents (context-curator, os-auditor)
tools/raycast/       ← optional macOS quick-entry bridge (ask / capture)
```

## Conventions that keep it healthy

- **Append-only journals** — never rewrite old decisions or audit reports.
- **Archives, never deletion** — stale content moves to `archives/` with a date prefix.
- **Commit often**, messages in English (`feat:`, `docs:`, `chore:`). Git = memory.
- **One automation per week** (`/level-up`), not ten half-finished ones.
- **Content language is yours** — the original this template comes from keeps context in Polish and manuals/configs in English. Pick your split and write it into `CLAUDE.md`.

## Credits

- Method: "The Four Cs of an AIOS" — Nate Herk, and [nateherkai/AIS-OS](https://github.com/nateherkai/AIS-OS) (MIT).
- Structure extracted from a working AI OS by [Emil Juchnikowski](https://github.com/emiljuchnikowski).

MIT licensed — see [LICENSE](LICENSE).
