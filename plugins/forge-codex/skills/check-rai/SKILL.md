---
name: "check-rai"
description: "Check work for responsible AI readiness against Australia's AI Ethics Principles, with a government (DTA AI policy) or industry (Guidance for AI Adoption) overlay and an agentic overlay. Covers documents, code and described use cases. AFK check, HITL review, advisory only. Use when user runs $check-rai, work designs or builds an AI use case, or the cited sources are due for their quarterly review (--review-sources)."
metadata:
  category: code-quality
  origin: Adapted from Glen Sanders (Forge / https://github.com/glensanders-gdev/Forge)
---

# Responsible AI Check

Check whether a piece of work that uses AI is **ready** for responsible use under Australian
Government standards. The 8 AI Ethics Principles are the spine. A profile adds the framework that
applies, and the agentic overlay adds the agent controls. The output is a living report. **The check
grants nothing.** It is a readiness check that routes work to the instrument that does decide.

`[AFK]` scan and assess · `[HITL]` review findings · `[HITL]` source updates need `CONFIRM`.

## Modes

| Invocation | Does |
|------------|------|
| `$check-rai [path or text]` | Check documents, a codebase, or a use case described in chat |
| `$check-rai --profile aps\|industry` | Set the profile for this run, overriding the report's recorded one |
| `$check-rai --review-sources` | Run the quarterly source review. Read [REVIEW-SOURCES.md](REVIEW-SOURCES.md) and follow it instead of the steps below |

## Process

1. **Check source freshness.** Read the `next_review` date in [SOURCES.md](SOURCES.md). If it has
   passed, open the report with a ⚠️ banner naming the date and suggest `--review-sources`. Carry on
   with the check either way. *Done when* the banner is in place or the date is confirmed current.
2. **Load policy and history.** Read any organisation AI policy the project points to, because it takes
   precedence over this skill. Read `docs/rai-report.md` if it exists, and reuse its profile and
   open findings. *Done when* the precedence policy (or its absence) and prior findings are known.
3. **Settle the profile.** Use `--profile`, then the report's recorded profile. Failing both, ask once:
   `aps` if the work is for a non-corporate Commonwealth entity, otherwise `industry` (the default).
   Add the `agentic` overlay when step 4 finds agents, tools or autonomous actions, and say so.
   *Done when* one profile is set, with or without the overlay.
4. **Inventory the AI use.** Build the inventory exhaustively from whatever input was given: each AI
   use case, what it decides or influences, who it affects, its data, and its degree of autonomy. For
   code, follow the signals in [CHECKS.md § Code signals](CHECKS.md#code-signals). *Done when* every
   AI touchpoint found is listed with a location, file:line or document section.
5. **Screen scope and indicative risk.** For each use case, run [CHECKS.md § Screen](CHECKS.md#screen).
   *Done when* each use case has a scope verdict and an **indicative** tier, with its reasons.
6. **Run the checks.** Run every check for the spine, the profile and any overlay in
   [CHECKS.md](CHECKS.md). Mark each one Met, Partial, Gap or Not evidenced, citing the evidence and
   its source ID. *Done when* the Check Results table in [FORMAT.md](FORMAT.md) has one row for every
   check, and the Summary counts are taken from that table.
7. **Write the report** to `docs/rai-report.md` in the format in [FORMAT.md](FORMAT.md). For a use case
   described in chat with no project, show the report in chat instead. *Done when* the report is saved
   or shown.
8. **`[HITL]` Review.** Present the Gaps one at a time, highest tier first. Record the human's
   decision for each: Fix, Accept with rationale, Defer with a date, or Expert review. *Done when*
   every Gap has a recorded decision.

## Rules

- **Advisory.** The verdict vocabulary is readiness, never approval. For `aps` work, always name the
  DTA AI impact assessment tool as the instrument that decides (see [SOURCES.md](SOURCES.md), S3).
- **Indicative tiers round up.** The highest single rating sets the overall tier, and uncertainty
  takes the higher rating. This follows the DTA tool's own rule.
- **Cite or cut.** Every finding names a source ID from SOURCES.md and the evidence location. A
  claim with no source is removed, not softened.
- **Escalate complexity.** Flag novel, high-tier or legally uncertain use cases for subject-matter or
  legal review rather than resolving them.

## Never

- Never describe work as "compliant", "approved" or "RAI-approved", or present this report as the DTA AI impact assessment.
- Never assess, score or rank people, bids or suppliers. Check the AI system only.
- Never send the work under check to an external service. `--review-sources` fetches only the URLs in SOURCES.md.
- Never write to SOURCES.md, or create a scheduled reminder, without a typed `CONFIRM`.
- Never reproduce personal or customer data from the work in the report. Cite its location instead.

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| No AI use found | Report "no AI use case found", list where you looked, and stop. Never invent a use case |
| Organisation AI policy conflicts with a check | The organisation's policy wins. Record the conflict in the report |
| `next_review` passed | Banner the report and carry on. Stale sources lower confidence; they don't block the check |
| Profile unclear (for example a Commonwealth company) | Ask. `aps` binds non-corporate Commonwealth entities only; others are encouraged to apply it |
| Evidence missing for a check | Mark it Not evidenced, not Gap. Absence of evidence is a question for the human |
| A source URL fails during `--review-sources` | Mark that source *unverified*. A failed fetch never counts as "no change" |
