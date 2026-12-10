# Front Gate — Output Formats

Used by `/front-gate` Phase 3. Two outputs, built from the same answers: the **Request Brief**, then the **Request Form**. Write both in the requestor's voice — plain language, not AI-formal language.

When saved, both go in the same file: the brief first, then the form under a `## Request Form` heading.

---

## Request Brief

---

```markdown
---
status: draft | pending-jira
---

# Request Brief — [Brief one-line title]

**Submitted:** YYYY-MM-DD
**Requested by:** [Name or role if provided, otherwise omit]

---

> [One sentence from the Brief Summary — Q7 — placed here as the executive hook]

---

## Problem Statement

[Q1 answer — what is going wrong or what opportunity is being missed. In the requestor's words.]

1. **What is happening?** [answer, or "Not known"]
2. **When did the problem start?** [answer, or "Not known"]
3. **Where is it happening?** [answer, or "Not known"]
4. **What is the size of the problem?** [answer, or "Not known"]

## Objective

[Q2 answer — what success looks like after delivery. In the requestor's words.]

## Metrics *(optional)*

| | Baseline | Goal |
|---|---|---|
| [Measure] | [Current state] | [Target state] |

*Not provided* — if the requestor did not supply metrics.

## What Is Needed from the Team

[Q4 answer — what the team is being asked to do. Specific and actionable.]

## Risk & Cost of Doing Nothing

[Q5 answer — what happens in 6–12 months if this is not actioned.]

## Negative Impacts

[Q6 answer — risks, disruptions, or downsides the team will need to plan for.]

---

## System Notes

*Include this section only if one or more systems were named during intake.*

| System | Constraint | Source |
|--------|------------|--------|
| [System name] | [Constraint text, or "Not verified — the receiving team should check directly"] | [Requestor<!--forge-only--> / known-issues.md / stakeholder-feedback.md<!--/forge-only-->] |
<!--forge-only-->

*No system constraints identified.* — if no relevant knowledge base entries were found.
<!--/forge-only-->

<!--forge-only-->
---

## Company Context Notes

*Include this section only if the active company's context or gate-check articles surfaced constraints.*

| Constraint / Obligation | Impact on this request | Source |
|-------------------------|------------------------|--------|
| [e.g. contractual service-level or process obligation, in plain language] | [how it affects the request] | [article path, e.g. legal/Wiki/wba-assurance-module.md] |
<!--/forge-only-->

---

> **Note:** This brief was prepared by the Front Gate intake process. It captures the request as stated — it does not commit to a solution or timeline. The receiving team should run `/idea` or `/grill-with-docs` to assess feasibility before responding.
```

---

## Request Form

Mirrors the receiving team's intake form, one heading per field, in the form's order, so each answer can be copied straight into its field. Mark each field *(mandatory)* or *(optional)* as shown.

```markdown
## Request Form

*Copy each answer into the matching field of the team's intake form.*

### Requesting Organisation *(optional — dropdown)*

[Q8 — the business unit as the requestor named it. Choose the matching option in the dropdown.]
*Not provided* — if the requestor skipped Q8.

### Brief Summary *(mandatory)*

[Q7 — a single sentence or title]

### Problem Statement *(mandatory)*

[Q1 — the problem from the customer's perspective, in the requestor's words]

1. **What is happening?** [answer, or "Not known"]
2. **When did the problem start?** [answer, or "Not known"]
3. **Where is it happening?** [answer, or "Not known"]
4. **What is the size of the problem?** [e.g. order or ticket volume, number of customers, age of order or incident — or "Not known"]

### What do you need from this team? *(mandatory)*

[Q4]

### Risk & Cost of doing nothing *(mandatory)*

[Q5 — a detailed description of the risk and cost of delaying this request]

### Negative Impacts *(mandatory)*

[Q6 — any negative impacts of proceeding with this request]
```

The form has no field for Objective or Metrics; those stay in the brief only. A Metrics baseline may appear in the form only where the requestor gave it as the size of the problem.

---

## Rules

- `status` in frontmatter is always one of `draft` or `pending-jira` — set from Phase 5 selection, never omit
- Metrics section: omit the table entirely if "Not provided" — do not show an empty table
- System Notes section: omit entirely if no systems were named
<!--forge-only-->
- Company Context Notes section: omit entirely if no company constraints surfaced; every row must cite its source article
<!--/forge-only-->
- Write in the requestor's voice — do not rewrite into AI-formal language
- Do not add commentary, recommendations, or solution hints to the brief or the form
- Problem Statement: the four elements always appear in both the brief and the form, each answered or "Not known", with the same wording in both
- Request Form: every mandatory field is filled
- Request Form: keep field names exactly as the intake form shows them, so each answer is easy to match to its field
- Request Form: never invent a Requesting Organisation dropdown option — record what the requestor gave
- Request Form content must match the brief — an edit to one answer updates both
<!--forge-only-->
- Constraints flagged with ⚠️ during grilling must appear in the System Notes table
<!--/forge-only-->
