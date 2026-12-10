---
name: front-gate
category: ideation
standalone: true
description: Structured intake for non-technical users submitting an idea or request for team consideration. Interprets the idea in plain language, checks it against whatever documented constraints are available (system knowledge, organisational context, contractual gate-check articles), then grills the requestor one question at a time to produce a complete Request Brief and a filled-in Request Form ready to paste into the receiving team's intake form. Output covers problem statement (what, when, where and size), objective, metrics (optional), team ask, risk of inaction, negative impacts, brief summary, and requesting business unit (optional). Use when a stakeholder or non-technical user wants to formally submit an idea or request, or runs /front-gate.
---

# Front Gate

Structured intake for non-technical idea submissions. Translates a raw idea into a complete Request Brief that a technical team can act on — without requiring the requestor to know how to write a PRD or understand the delivery pipeline.

It also fills in the **Request Form**: the receiving team's intake form, field by field, so the requestor can paste each answer straight into it. The form is built from the same answers as the brief — no extra writing for the requestor.

---

## Usage

```
/front-gate                      ← start intake (provide idea in any form)
/front-gate "idea description"   ← start with the idea pre-stated
```

---

## Phase 1 [AFK] — Interpret and Orient

1. Accept the idea in any form — conversational, bullet points, one sentence, lengthy explanation.
2. Restate the idea back in 2–3 plain sentences and confirm:
   ```
   I understand you're looking at [plain-language restatement].

   Is that a fair summary, or would you like to adjust it before we continue?
   ```
   Wait for confirmation or correction before proceeding.

3. Identify any systems mentioned (explicitly or implicitly) and note each one for the brief.<!--forge-only--> For each:
   - Search `~/.claude/knowledge/systems/` — and, when `active_company` is set in `~/.claude/preferences.md`, also `~/.claude/companies/[active_company]/knowledge/systems/` — for a matching system entry
   - If found: read `Wiki/overview.md` (What an AI Can/Cannot Do here), `Wiki/known-issues.md` (Do Not Attempt, Limitations), `Wiki/stakeholder-feedback.md` (Constraints Imposed)
   - Note any constraints relevant to the idea — carry into Phase 2, do not surface yet<!--/forge-only-->

<!--forge-only-->
4. **Company context check** — mandatory when `active_company` is set in `~/.claude/preferences.md`:
   - Read `~/.claude/companies/[active_company]/knowledge/company/context.md` (company overview and operating constraints), if present
   - Read the `## Front Gate Context` section of `~/.claude/companies/[active_company]/config.md`. Each path under `gate_check_articles` (relative to the company `knowledge/` folder) is a **mandatory check** — read every listed article in full
   - If the config has no `## Front Gate Context` section, fall back to scanning each company `knowledge/*/Wiki/_index.md` and reading any article whose topic plausibly intersects the idea
   - Note every contractual obligation, defined process, or service-level commitment the idea touches — carry into Phase 2, do not surface yet
<!--/forge-only-->

Orientation is silent — produce no output after the restatement is confirmed until Phase 2 begins.

---

## Phase 2 [HITL] — Grill

Ask one question at a time. For each question:
- Use plain, non-technical language — no jargon, no acronyms without explanation
- Provide a brief example answer to guide the requestor
- Wait for a full response before moving to the next question

<!--forge-only-->
**Constraint check:** After any answer that names a system, or that touches a process or obligation covered by the company context (Phase 1 steps 3–4), surface the relevant constraint immediately before the next question:
```
⚠️ Note: [System or company-context topic] has a known constraint — [constraint or contractual obligation, in plain language].
   Source: [file or article]. This may affect how the team can respond. Shall we note this in the brief?
```
Wait for acknowledgment, then continue. Translate contractual language into plain terms when surfacing — the requestor is non-technical.
<!--/forge-only-->

### Q1 — Problem Statement
> "What problem or pain are you trying to solve? Describe it from your customer's point of view — what's going wrong, or what opportunity are you missing out on?"
>
> *Example: "Our team spends 3 hours a week manually copying data between two systems. It's error-prone and delays reporting."*

The Request Form needs the problem statement to answer four things. After the first answer, check which are still missing and ask for each one as its own follow-up, with an example:

| Element | Follow-up question | Example |
|---------|--------------------|---------|
| What is happening? | "What exactly happens when this goes wrong?" | *"Orders are copied by hand and about 1 in 50 has a typo."* |
| When did it start? | "When did you first notice this — roughly when did it start?" | *"Since the March system change."* |
| Where is it happening? | "Where does this happen — which team, site, system or customer group?" | *"In the Melbourne order team, between the ordering and billing systems."* |
| What is the size of the problem? | "How big is it? For example, how many orders or tickets, how many customers, or how long things have been waiting." | *"About 400 orders a week, affecting roughly 120 customers; the oldest has waited 3 weeks."* |

If the requestor genuinely does not know an element, record "Not known" for it and move on — never estimate it. The size may reuse a baseline figure the requestor gives at Q3.

### Q2 — Objective
> "If this request is approved and delivered, what does success look like? What changes for the better?"
>
> *Example: "Data flows automatically, reporting is same-day, and the manual step is eliminated."*

### Q3 — Metrics *(optional)*
> "Is there a way to measure where things stand today, and where you'd like them to be after this is delivered? Numbers help the team understand the scale of the problem — but skip this if you don't have them yet."
>
> *Example: Baseline — 3 hours per week lost to manual work, 2 reporting errors per quarter. Goal — 0 hours lost, 0 errors.*

If the requestor skips or says they don't have numbers, note "Not provided" and move on — do not press.

### Q4 — What Is Needed from the Team
> "What are you asking the team to actually do? Is this a new tool, a change to an existing process, a report, something built from scratch?"
>
> *Example: "We need the IT team to build an automated connection between System A and System B."*

### Q5 — Risk & Cost of Doing Nothing
> "What happens if this request is not acted on? What does the situation look like in 6 or 12 months if things stay as they are?"
>
> *Example: "The manual process will only grow as volume increases — we estimate 6 hours per week by year-end. One bad copy already caused a reporting error this quarter."*

### Q6 — Negative Impacts
> "Are there any risks or downsides to doing this? Who or what might be disrupted, and what would the team need to plan for?"
>
> *Example: "The integration would need a short downtime to set up. Teams relying on the current manual process would need retraining."*

### Q7 — Brief Summary
> "In a single sentence or a short title — how would you describe this request to a senior leader who has 30 seconds to read it?"
>
> *Example: "We are requesting an automated data integration between System A and System B to eliminate a 3-hour weekly manual task and improve reporting accuracy."*

If the answer runs past one sentence, offer a one-sentence version in the requestor's words and ask them to confirm it.

### Q8 — Requesting Organisation *(optional)*
> "Which business unit is lodging this request? Skip this if you're not sure."
>
> *Example: "Customer Operations."*

If the requestor skips, note "Not provided" and move on. The form field is a dropdown whose options this skill does not know: record the answer as given and tell the requestor to choose the matching option — never invent or guess an option name.

---

## Phase 3 [AFK] — Draft Brief

Compile all answers into the formats defined in `FORMATS.md` in this skill directory: the Request Brief, then the Request Form.

- Write the brief in the requestor's voice — plain language, not the AI's voice
- Place any unresolved system constraints or contractual flags in a prominent warning block at the top
- Build the Request Form only from the answers already given — it adds no new content and never paraphrases an answer beyond trimming it to fit the field

---

## Phase 4 [HITL] — Review

Present the full draft to the requestor:

```
Here is your Request Brief, followed by the Request Form ready to paste into the team's intake form. Please review both and let me know if anything needs to change.

[brief content]

[request form content]

Does this accurately represent your request? (yes / edit / cancel)
```

If "edit": ask which section or form field to revise, apply the change to both the brief and the form wherever that answer appears, then re-present both in full.
If "cancel": discard without writing to disk — use this when the brief itself is wrong. For a change of mind after approval, use Discard in Phase 5.

---

## Phase 5 [HITL] — Submission

Present the decision gate immediately after Phase 4 approval:

```
What would you like to do with this brief?

  [1] Submit to Jira  — flag for team submission via Jira
  [2] Save as draft   — save locally to submit or refine later
  [3] Discard         — exit without saving

Enter 1, 2, or 3.
```

### Option 1 — Submit to Jira

Save the brief, with the Request Form after it, to `docs/requests/YYYY-MM-DD-[slug].md` with `status: pending-jira` in frontmatter.
Create `docs/requests/` if it does not exist.

Confirm:
```
✅ Brief saved and flagged for Jira submission: docs/requests/YYYY-MM-DD-[slug].md

The receiving team or company integration will raise the Jira ticket.
```

### Option 2 — Save as Draft

Save the brief, with the Request Form after it, to `docs/requests/YYYY-MM-DD-[slug].md` with `status: draft` in frontmatter.
Create `docs/requests/` if it does not exist.

Confirm:
```
✅ Request Brief saved as draft: docs/requests/YYYY-MM-DD-[slug].md

Next steps for the receiving team:
- Review the brief
- Run /idea to explore feasibility
- Run /grill-with-docs if architectural context is needed before committing
```

### Option 3 — Discard

Exit without writing to disk. Confirm: "Brief discarded."

---

## Forge Integration Points

| Skill | Relationship |
|-------|-------------|
| `/idea` | Receiving team's first step after reviewing a front-gate brief |
| `/grill-with-docs` | Used by the technical team to stress-test the idea against codebase and domain context before committing |
| `/write-prd` | Downstream — the brief feeds into a PRD if the idea is approved for delivery |
| `/raid` | After saving the brief, if it surfaced risks or constraints (from system knowledge or stakeholder constraints), ask: "Log these as RAID risks? (yes/no / select)". Pre-populate each selected entry with Source `GATE-NNN` where NNN is derived from the saved brief filename. |
| `/ingest` | Contractual documents and stakeholder comms can be ingested to populate the knowledge base that front-gate consults |
| `knowledge/systems/*/Wiki/known-issues.md` | Primary source for system constraints surfaced during grilling |
| `knowledge/systems/*/Wiki/stakeholder-feedback.md` | Source for contractual obligations and stakeholder constraints |
| `knowledge/projects/*/Wiki/stakeholder-feedback.md` | Project-level stakeholder constraints also checked if a project is named |
| `companies/[company]/config.md → ## Front Gate Context` | Declares the company's mandatory gate-check articles (`gate_check_articles`) |
| `companies/[company]/knowledge/company/context.md` | Company overview and operating constraints, read during Phase 1 orientation |
| `companies/[company]/knowledge/*/Wiki/` | Company knowledge (e.g. contractual/legal articles) checked during Phase 1 orientation |

---

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| Requestor cannot articulate the problem | Ask: "Can you describe a recent situation where this caused difficulty?" — concrete examples unlock the statement |
| System mentioned with no documented constraints<!--forge-only--> (no knowledge base entry)<!--/forge-only--> | Note it in the brief: "Constraints for [system] not verified — the receiving team will need to check them directly." |
<!--forge-only-->
| `active_company` set but config has no `## Front Gate Context` section | Fall back to scanning company `knowledge/*/Wiki/_index.md` files; note in the brief that no mandatory gate-check list is configured |
| A `gate_check_articles` path does not exist | Note in the brief: "Configured gate-check article [path] not found — constraints unverified." Never guess its content |
<!--/forge-only-->
| Requestor wants to skip a required section | Explain the section is needed for the brief to be actionable. Offer a minimal answer if they're stuck. Metrics (Q3) and Requesting Organisation (Q8) are the only questions that may be skipped. |
<!--forge-only-->
| Brief reveals a hard constraint (Do Not Attempt) | Surface prominently at the top of the brief: "⚠️ This request may conflict with a known constraint on [system]. The team will need to resolve this before proceeding." |
<!--/forge-only-->
| `docs/requests/` cannot be created | Output the brief inline and ask the user to save it manually |
| Requestor cannot answer one of the four problem-statement elements | Record "Not known" for that element in both the brief and the form — do not estimate. The form field is still complete because the element is answered honestly |
| Requestor names a business unit that may not match a dropdown option | Record it as given and tell the requestor to pick the closest matching option when lodging — never rename it to a guessed option |
| Requestor provides metrics for only one of baseline or goal | Record what was provided, note the other as "not provided" — do not estimate or infer |
| Requestor does not enter 1, 2, or 3 at Phase 5 | Re-present the options once with no additional explanation |

---

## Rules

- Use plain, non-technical language throughout — no framework or tooling terms, no jargon in requestor-facing output
- Never pre-commit to a solution during the grill — this skill captures the request, not the answer
<!--forge-only-->
- Never skip the system constraint check if a system is named
- When `active_company` is set, the company context check (Phase 1 step 4) is mandatory — a brief produced without it is incomplete
- Constraints sourced from company gate-check articles must cite the source article in the brief
<!--/forge-only-->
- Never write the brief to disk without a Phase 5 selection — Phase 4 approval alone is not enough
- "cancel" in Phase 4 and "Discard" in Phase 5 are distinct exits: cancel means the brief is wrong; Discard means the requestor changed their mind after approving
- Never invent or infer constraints — only record what the requestor states<!--forge-only--> or the knowledge base documents<!--/forge-only-->
- All sections except Metrics are required — a brief missing a required section is incomplete
- Every mandatory Request Form field (Brief Summary, Problem Statement, What do you need from this team?, Risk & Cost of doing nothing, Negative Impacts) must be filled; Requesting Organisation is the only optional field
- The Problem Statement field must address all four elements — what, when, where and size — each answered or marked "Not known"
- Never invent a Requesting Organisation dropdown option — record the business unit the requestor gives
- Write the brief in the requestor's voice — do not rewrite their answers in AI-formal language
- Metrics may be left as "Not provided" — never press the requestor for numbers they don't have
