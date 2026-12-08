---
name: "write-brd-v2"
description: "Author a concise, outcome-focused Business Requirements Document that secures alignment and funding for a change — why change is required, what success looks like, and the boundaries of the initiative — without describing solution design. The body carries what the approver acts on (summary, objectives and cost of failure, scope, principles and constraints, approving GMs); assumptions, dependencies, business owners and SMEs, the stakeholder-requirements pointer and the identifier legend go to appendices, each skipped when empty. Grills one question at a time where context is thin, writes the BRD to docs/brd/, and points Appendix F at the separate -SR.md file $write-stakeholder writes. Shaped to clear the BH-1 – BH-4 bar, checked by $review-brd-v2. Use when a lean funding-alignment BRD is needed from an idea, brief, transcript or conversation, or when $write-brd-v2 is run."
metadata:
  category: pipeline
  origin: Adapted from Glen Sanders (Forge / https://github.com/glensanders-gdev/Forge)
---

# Write BRD v2

Create a concise, outcome-focused Business Requirements Document.

The BRD exists to **secure alignment and funding for change**. It defines why change is required,
what success looks like, and the boundaries of the initiative. It does not describe solution design.
A decision maker understands the problem, the intended outcome and the decision sought in **under
five minutes**, from the body alone.

Execution mode: **[HITL]** — elicit one question at a time, then write behind a confirmation gate.

**Where this sits** (context for the author, not part of the output):

| Step | Activity | Skill |
|---|---|---|
| 1 | BRD created | **this skill** |
| 2 | Stakeholder requirements and traceability, in a separate `-SR.md` file the BRD points to | `$write-stakeholder` |
| 3 | Business solution requirements — functional and non-functional | `$write-prd`, `$write-ord` |
| 4 | Technical specifications — SOAP, SAR, technical epics | downstream |
| — | Readiness review — after this skill for stakeholder readiness, after step 2 for ORD readiness | `$review-brd-v2` |

**Authoring standards** — `standards/language.md` and `standards/tables.md` govern
wording and table form. Where this skill sets a BRD-specific form (the objective table, the `[TBD]`
rule, the dependency `Required For` column), this skill wins and says so.

---

## Process

Steps run in the order the document is read, except the executive summary: its content is elicited
first (steps 1–4) and **written last** (step 13), from the sections that exist.

### 0. Gather context

Read every source supplied in full — idea, brief, transcript, notes, existing documents, the
conversation. Extract what each section below needs **before** asking anything.

Then fill the gaps by asking **one question at a time**, highest-impact gap first: the outcome, then
objectives and their figures, then scope, then constraints. After 5–7 exchanges, synthesise and check
in before continuing.

**Completion:** every body section has content or a `[TBD]` per § *Sourced content only*.

### 1. Current state → §1

How work operates today, in **no more than two sentences**. No future-state or solution content.

### 2. Problem and impacts → §1

State why the current state is unacceptable as **one summarising sentence** at business altitude —
what the enterprise loses, not where the symptom was noticed. Then list the specific pain points as
simple dot points, drawn from:

inefficiencies · duplication · customer impacts · operational impacts · compliance impacts · cost
impacts

> **Altitude test.** A problem sentence naming a system, a screen or a team's tooling describes a
> symptom. Ask what the enterprise loses — that answer is the problem; the symptom is a pain point.

**Completion:** the problem exists independent of any proposed solution.

### 3. Need → §1

The business **capability** required, in one sentence.

### 4. Outcome → §1

What success looks like once the need is met, in one sentence. It is observable and answers the
problem directly.

### 5. Objectives → §2.1

Measurable business objectives. They focus the project and confirm its success.

| ID | Objective | Baseline | Target | By |
|---|---|---|---|---|

- **Each objective states an outcome** and is measurable. If it names a feature, system, vendor or
  technology, rewrite it as the business metric it moves.
- **`By`** is the target date — a date, a month or a quarter.
- **Sort by `By`**, then by relative importance.
- **IDs are `BO-N`**, per `standards/tables.md` § *ID Namespaces*.
- **Unique and independent.** Never carry the inverse of an existing objective — not both "decrease
  invalid submissions" and "increase valid submissions".
- **Atomic.** One measure per objective. An "and" that joins two record types, business concepts or
  metrics is two objectives.
- Consider targets for: reduction · consolidation · adoption · visibility · compliance · cost or
  revenue · metrics and performance.
- **Quantified core.** At least one objective is fully quantified — baseline, target and date with no
  `[TBD]` — and the objective the change is funded against carries no `[TBD]`. Without both, the BRD
  cannot clear BH-1 at `$review-brd-v2` however well-owned its gaps are.

### 6. Cost of failure → §2.2

For each objective carrying operational exposure — a customer, contractual, regulatory, financial or
operational consequence if it is missed — state what is lost.

| Objective | If not met | Basis |
|---|---|---|

- `If not met` is the consequence, quantified where the source quantifies it. `Basis` is the contract
  clause, regulation, incident or named obligation behind it.
- This is **forward-looking** — what is lost if the objective is missed. The pain points in §1 are what
  is lost today.
- An objective with no exposure carries no row. Say why at the confirmation gate.

### 7. Scope and boundaries → §3

The single source of truth for initiative boundaries. It describes the initiative, never the BRD
document's contents. Include capabilities, processes, teams, systems, customers and domains.

**In Scope**

| Area | Boundary / Treatment | Owner |
|---|---|---|

**Out of Scope**

| Area | Boundary / Treatment |
|---|---|

- `Owner` names who owns that process, team or system in scope.
- **Phasing.** Where the change is delivered in phases, state which phase this BRD covers, and list
  each deferred item in Out of Scope with the phase named. One BRD per phase is recommended for a
  large change, because one objective row carries one target and one date.

**Completion:** a reader can determine whether a capability, process or system is included without
consulting another section.

### 8. Design principles and constraints → §4

Two different things, held apart.

**Design principles** describe how solutions are evaluated and the desired qualities of the operating
model. They may not be known up front.

| ID | Principle |
|---|---|

- IDs are `DP-N`. Each principle is one sentence under 20 words.
- Good examples: single approach · OOTB first · no Delivery Partner or Retail Service Partner impact ·
  minimise manual effort and swivel-chair context shifting · clear accountabilities with minimum
  handoffs · reuse existing information · rationalise duplicate capabilities.
- A principle that prescribes implementation is moved to Scope or cut.

**Constraints** are givens the change cannot move. Ask against all six categories — regulatory and
statutory · contractual · time · financial · organisational · prior commitment — and record every
answer.

| Category | Constraint | Source |
|---|---|---|

- One row per constraint found. Constraints carry no local ID — the source identifies them.
- Categories with nothing found are named in **one line under the table**: *No constraint found:
  financial, organisational, prior commitment.* A category never asked is indistinguishable from one
  answered empty unless it is written down, and a table row per empty category is padding.

### 9. Approving GMs → §5

One row per business unit in §3.1 In Scope. They approve the decision §1 seeks, so they sit in the
body.

| Team/Business Function | GM Name | Approval Date |
|---|---|---|

- A unit in scope with no row is the gap to fix. Never infer the approver from an org chart.

### 10. Assumptions → Appendix C

Conditions believed true but not yet verified.

Use `standards/tables.md` § *Assumption* as written — its columns, its `Status` values (default
**Unvalidated**) and its rule that `If false` is mandatory. In a BRD:

- `Owner` is the domain or business unit owning validation, preferably a named individual.
- A **Validated** assumption becomes a constraint — move the row to §4 with the validation as its
  source.
- A **Falsified** assumption is escalated as `standards/tables.md` describes, with its `R-NNN` in `If false`.
- Note which assumptions the funded objective rests on — §1 names them.

**Completion:** removing any assumption would materially affect the initiative.

### 11. Dependencies → Appendix D

External requirements needed for success.

Use `standards/tables.md` § *Dependency*, with one recorded extension: a `Required For` column after `Owner`,
citing the `BO-N` or §3.1 row the dependency serves. An approver reads a dependency by what it puts at
risk, and the standard schema does not say.

| ID | Depends on | Type | Owner | Required For | Needed by | Status |
|---|---|---|---|---|---|---|

- `Owner` is the domain or business unit providing it, preferably a named individual.
- A dependency no longer needed is deleted, not kept as a status.

**Completion:** every dependency sits outside the initiative's direct control.

### 12. Business owners and SMEs → Appendix E

The teams, stakeholders and SMEs with a material decision or influence on the requirements.

| Team/Business Function | Role | Operational Owner | SME/Representative | Engagement |
|---|---|---|---|---|

- `Role` is **Sponsor**, **Consulted** or **Affected**.
- `Engagement` is **Engaged**, **Not yet engaged**, **Unavailable until [date]** or **No SME
  nominated**. A blank is not a value.
- The operational owner is typically an Executive Manager or Senior Manager.
- Ask whether the change reaches each department — customer-facing, operations, product, finance,
  legal and regulatory, technology and data — and record each one it reaches.

**Completion:** every stakeholder with a material decision or influence on the requirements is
identified, or declared as a `[TBD]`.

### 13. Confirm, then write

Present a one-screen summary — objectives with their figures, the cost-of-failure rows, scope, open
`[TBD]`s with owners — and wait for confirmation. Then write `docs/brd/[change-name]-BRD.md` in the
output structure below, assigning the Doc ID `BRD-YYYY-NNN` now:

1. Write §2–§5 and the appendices that have content.
2. Write Appendix F as the pointer to `docs/brd/[change-name]-SR.md`.
3. Write Appendix G with only the identifiers and markers the document uses.
4. **Write §1 last**, from the sections that now exist.

Before saving, run the verification gate. After saving, name `$write-stakeholder` as the next step and
`$review-brd-v2` as the readiness review — it checks the BRD alone now, and both files once the
`-SR.md` file exists.

---

## Rules

### Single source of truth

A concept appears once. If it already exists in an objective, a scope row, a principle, a
constraint, an approver, an assumption or a dependency, it is not restated elsewhere — refer to it by
ID or section. §1 summarises by citing; it never copies a figure.

- **Scope owns boundaries.** **Principles own constraints on design.** **Objectives own outcomes.**

### No solution design

Exclude integrations, APIs, workflows, system interactions, data mappings, screens, UI design and
implementation approaches — unless one is necessary to explain scope. This governs every section:
the need is a capability, an objective is a business metric, a principle is a guardrail.

### No project management content

Exclude risks, issues, RAID management, delivery plans, implementation tasks and definitions of done.
A risk is raised in the RAID log and cited by its `R-NNN` only where an assumption or dependency rests
on it.

### Sourced content only

This is the one home of the `[TBD]` rule; every other section relies on it.

- **Never invent a figure, a consequence, an owner or a date to fill a cell.** Write
  `[TBD — @owner, YYYY-MM-DD]` instead, where `@owner` is who closes the gap and the date is when.
- A `[TBD]` with no owner is written **`[TBD — Unowned]`** — that is a finding, not a blank. An owner
  cell with nobody to own the thing is **Unowned — open**.
- A `[TBD]` missing its date is a hole. Ask for the date before writing it.
- Never add narrative or reasoning behind the output. Never name or cite informal sources — meeting
  transcripts, chats, emails — and never add hyperlinks or footnotes to them. Formal sources that
  bind the change (a contract clause, a regulation, a policy) are cited in the `Source` or `Basis`
  cell where they belong.

### Body first, appendices after

- **The body (§1–§5) carries what the approver acts on.** Supporting registers are appendices, cited
  from the body by ID.
- **Body sections are always present.** One with nothing to state says so in one line.
- **An appendix with no content is skipped entirely** — no heading, no "none" line. Letters never
  close up, so a skipped appendix leaves a gap in the sequence.
- **Appendices A and B are never written by v2.** In the pack's BRD they hold process and system scope
  and references; v2 carries scope in §3 and cites formal sources in place. Starting at C means a
  letter never means two things across BRD layouts.
- **Only the output structure is emitted** — headings, front-matter fields, summary labels and table
  headers. No instruction text from this skill, and no bracketed placeholder, appears in the BRD.

---

## Output structure

```markdown
---
status: Draft
doc_id: BRD-YYYY-NNN
Executive Sponsor:
Author:
Target Horizon:
Indicative Go Live: dd mmm yyyy
Phase: [n of m, or "single release"]
Version: "0.1"
Appendices: [letters present, e.g. "C, D, E, F, G"]
tags:
---
# <Project Name> Business Requirements Document

## 1 Executive Summary
**Current State:**
**Problem:**
**Impacts:**
**Need:**
**Outcome:**
**Funded Against:**
**Rests On:**
**Open:**
**Decision Sought:**

## 2 Objectives
### 2.1 Business Objectives
### 2.2 Cost of Failure

## 3 Scope and Boundaries
### 3.1 In Scope
### 3.2 Out of Scope

## 4 Design Principles & Constraints
### 4.1 Design Principles
### 4.2 Constraints

## 5 Approving GMs

## Appendix C — Assumptions

## Appendix D — Dependencies

## Appendix E — Business Owners & SMEs

## Appendix F — Stakeholder Requirements and Traceability
Held in `[change-name]-SR.md`, written by $write-stakeholder: §1–§2 stakeholder requirements, §3
traceability — SR to BO, and BO to the ORD tolerance expected to quantify it.

## Appendix G — Identifier Legend
| Identifier | Meaning |
|---|---|
```

Each §1 label is one line:

- **Problem** is the one summarising sentence. **Impacts** is the dot-point pain points.
- **Funded Against** cites the `BO-N` the funding rests on — the ID, never its figures.
- **Rests On** cites the `ASM-NNN` IDs the funded objective depends on, or reads *No assumption*.
- **Open** names each `[TBD]` that blocks the decision by its section and row — `§2.1 BO-2 target` —
  or reads *None*.
- **Decision Sought** is the decision this BRD asks for, over what scope, from the approvers in §5 —
  typically funding or endorsement to proceed. If it cannot be filled, the document is a briefing
  paper, not a BRD; say so.

**Appendix G** lists only the identifiers and markers the document uses. Meanings for `BO-N`,
`ASM-NNN`, `DEP-NNN` and `R-NNN` are copied verbatim from `standards/tables.md` § *ID Namespaces* `Owns`. The
rest are:

| Identifier | Meaning |
|---|---|
| `DP-N` | Design principles — guardrails on how solutions are evaluated |
| `[TBD — @owner, YYYY-MM-DD]` | A declared gap: who closes it and by when. Never filled by guessing |
| `[TBD — Unowned]` | A declared gap with nobody to close it — an open finding |

---

## Verification gate

Before saving, check each line and fix what fails. Never save a BRD that fails a line silently. Each
check names the rule or step that defines it.

| Check | Fails when — see |
|---|---|
| **Measurable** | An objective lacks a baseline, target or `By` — step 5 |
| **Quantified core** | Step 5 *Quantified core* is not met |
| **Outcome, not solution** | Any section breaks § *No solution design* |
| **Atomic, not inverse** | An objective joins two measures or inverts another — step 5 |
| **Cost of failure** | An objective with exposure has no §2.2 row — step 6 |
| **Principles stay principles** | A principle prescribes implementation — step 8 |
| **Constraints asked** | A category is neither a row nor in the *No constraint found* line — step 8 |
| **GM coverage** | A business unit in §3.1 has no §5 row — step 9 |
| **State it once** | Any section breaks § *Single source of truth* |
| **Summary cites** | A §1 label copies a figure, or runs past one line — § *Output structure* |
| **`[TBD]` complete** | Any cell breaks § *Sourced content only* |
| **Body first** | A register sits in the body, an empty appendix is emitted, or `Appendices` lists a letter not present — § *Body first, appendices after* |
| **No leaked guidance** | Instruction text or a bracketed placeholder appears in the BRD — same rule |
| **Legend covers** | An identifier or marker used in the BRD is missing from Appendix G |

---

## Failure Modes

| Condition | Behaviour |
|---|---|
| No context exists, or too little to write | Start from scratch — assume nothing about the project or the knowledge base. Grill the user one question at a time to build the context |
| The grill reveals several projects | Ask: "This feels bigger than one project. Should I split this into separate project files, or keep it in one for now?" |
| An answer contradicts existing knowledge or an earlier answer | Flag it: "Our note says X, but you're saying Y — which is right? I'll update the record." |
| 5–7 questions asked without synthesis | Check in: "Here's what I've gathered so far — does this match?" before continuing |
| The outcome is unclear — the talk is all problem or all solution | Challenge it: "We've not nailed down the outcome for the business. What would a sponsor expect to be achieved?" |
| The source is a solution pitch — a vendor, a feature, a design | Extract the outcome behind it. Where no business outcome exists at all, say there is no business case to document yet |
| Every objective is `[TBD]`, or the funded one is | Say so before writing — the BRD will not clear `$review-brd-v2`'s bar, and no downstream document repairs an unquantified case |
| No cost of failure is derivable for an objective with exposure | Ask for it as an open question. Never drop the objective |
| The source carries risks and no RAID log exists | Tell the user the risks have no home yet and offer `$raid` to start the log. Never write them into the BRD |
| The source carries stakeholder needs | Hold them for `$write-stakeholder`, which writes them to the `-SR.md` file. Never write them into the BRD |
| A BRD already exists at the target path | Stop: "A BRD already exists at docs/brd/. Confirm overwrite or provide a new name." |
| An existing v2 BRD uses the 1.x layout (stakeholders at §3, pointers at §8–§9) | Leave it as it is unless the user asks for a migration; `$review-brd-v2` reads both layouts |
