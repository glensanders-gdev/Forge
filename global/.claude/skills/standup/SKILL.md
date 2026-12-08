---
name: standup
category: session
standalone: true
description: Summarise the last session, state today's goals, and surface any blockers. Use when user wants a session summary, runs /standup, or wants to orient themselves at the start of a working session.
---

# Standup

Generate a concise standup summary from the project's living documents. No input required from the user — draw from existing files.

## Process

**Step 0 — Resolve active company:** Read `~/.claude/preferences.md`. If `active_company:` is set, use that value in place of `[active_company]` throughout this run. If not set, skip all company-config reads and apply defaults.

1. Read `~/.claude/priorities.md` — global feature priority order.
2. Read the current release plan<!--forge-only--> at `~/.claude/pi/[current-pi]/plan.md`<!--/forge-only--> — release dates and Go/No Go dates.
3. Read `docs/DEVLOG.md` — most recent entry only.
4. Read `docs/kanban.md` — current In Progress, Blocked, and top Backlog items.
5. Read `docs/prd/active/` — identify the feature currently in flight, check Delivery Type and Due Dates for deadline risk.
6. **Read company config** — `~/.claude/companies/[active_company]/config.md` (if set):
   - `freeze_periods` — check if today or any release date in the next 14 days is near a freeze
   - `freeze_warning_days_ahead` — use configured lead time (default 14 days)
   - `teams[].timezone` and `teams[].locale` — note any team locales for holiday awareness
7. **Run automatic checks:**
   - If today is within 5 days of a Go/No Go date → flag it
   - If today is within 3 days of an internal due date → flag deadline risk
   - If today is within 7 days of an external due date → flag deadline risk
   - If Delivery Type is Fixed Deadline or Fixed Both → run scope check summary
   - Run `/feature-flag check` — surface any flags past their removal date
   - If within `freeze_warning_days_ahead` of a freeze period → flag it
   - If today is a likely public holiday for any configured team locale → note it
   - If `~/.claude/skills/check-rai/SOURCES.md` exists and its `next_review` date has passed → flag that the responsible AI sources are due for review. If the file is missing, skip silently
   <!--forge-only-->- Read `~/.claude/forge-version`. Read `Forge staleness warning (days)` from `~/.claude/preferences.md` (default 30 if not set). If `updated:` date (falling back to `installed:` for older stamps) is more than that many days ago → flag with version and age. If file is missing, skip silently.<!--/forge-only-->
8. Produce the standup report.
9. Ask: "Are these the right goals for today, or do you want to adjust?"

## Output Format

```markdown
## Standup — YYYY-MM-DD

### ⚠️ Flags (if any)
- 📋 Go/No Go for [release ID] due [date] — [N days away]
- 🔴 [Feature] deadline at risk — [N days to internal/external due date]
- 🟡 Fixed Deadline feature — scope check summary below
- 🚩 Overdue feature flags: [FF-NNN flag-name (N days overdue), ...]
- ❄️ Freeze period approaching: [reason] — [window] ([N days away])
- 🗓️ Public holiday check: [locale] — verify team availability for [date]
- 🧭 Responsible AI sources overdue for review since [next_review] — run /check-rai --review-sources
<!--forge-only-->- 🔧 Forge v[version] installed [N] days ago — run /update-forge to check for newer skills<!--/forge-only-->

### Yesterday
[What was completed or progressed in the last session — from DEVLOG]

### Today
[Top 1–3 tickets to work on — ordered by global priority]

### Blockers
[Any HITL tasks waiting on human input, or external dependencies]

### Feature in Flight
[Active PRD name, delivery type, target release, current completion status]
**Token spend so far:** ~Nk across N phases, N sessions (read from docs/tokens/[feature].md if exists)
**Active known issues:** [N issues from docs/known-issues.md — list KI-NNN titles, or "None"]

### Scope Check (Fixed Deadline features only)
[Tickets remaining vs days to deadline — proposed options if at risk]
```

## Rules

- Keep it brief — this is orientation, not a report.
- If no DEVLOG entry exists, say so and ask the user to confirm goals from scratch.
- If there are no blockers, say "None."
- Do not begin implementation until the user confirms today's goals.

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| `DEVLOG.md` missing or empty | Note "No session history found — this may be a fresh project." Ask user to state goals directly. |
| `kanban.md` missing | Note "No kanban found." Ask user to confirm goals and whether to run `/write-prd` first. |
| `priorities.md` missing | Skip priority ordering. Surface tickets in kanban order. |
<!--forge-only-->| No active sprint in calendar | Note "No active sprint found." Suggest `/start-sprint`. |<!--/forge-only-->
| No active PRD | Note "No active PRD." State which feature is in progress based on kanban if possible. |
| Go/No Go date calculation fails | Skip deadline flag. Do not guess dates. |
