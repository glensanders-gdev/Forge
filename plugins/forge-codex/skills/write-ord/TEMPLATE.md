# write-ord — ORD Template

The template Phase 2 writes — a seven-section body and Appendices A–N — the supporting views it permits, and the worked
register extract every row is checked against. Scope, status and KPP rules are in
[REFERENCE.md](REFERENCE.md).

---

## Supporting views

`standards/tables.md` § *View Tables* governs every view: it cites IDs, restates
no value, introduces no new commitment, and is headed as a view. These are the views this document
permits, each placed in the section it serves:

role-to-capability (entitlement) · lifecycle transition · actor and notification · impacted
system · impacted report.

**An entitlement matrix carries its own legend.** Define every decision value used, and distinguish
confirmed, denied, conditional and unresolved access. A cell reading `Yes*`, `No*` or a bare
asterisk is not a decision value — it is an unwritten condition, and it belongs in the `BRL-NNN` or
`ORD-NNN` row the cell cites.

**A view is added only where it improves comprehension.** More lenses checked is not more document:
the lenses exist to reduce overlooked operational consequences, not to raise page count.

---

## Worked register extract

Six rows showing the form. **The shape is the point** — an author who copies it gets `standards/language.md`
§ *Voice by Altitude* right without having read it, and that is what a rule alone has never
achieved across multiple authors. Values are illustrative and belong to no real change.

A full worked ORD, continuous with a worked BRD, is in `review-ord`'s criteria extract under
§ *Worked examples*. **This extract cites it and reproduces none of its values** — two copies of one
example is the drift this document warns about everywhere else.

| ORD# | Ver | Requirement Title | Business Tolerance | KPP | MoSCoW | Status | Owner | Source |
|---|---|---|---|---|---|---|---|---|
| ORD-001 | 1.0 | Restore order capture within 1 business day | Order capture is restored within 1 business day of an outage, beyond which the service credit under Retail service agreement cl 14 is triggered. Threshold: 1 business day. Objective: 4 business hours | [KPP] | Must | Committed | GM Order Management | Retail service agreement cl 14 |
| ORD-002 | 1.0 | Notify the affected party on status change | A status change to `Suspended` is notified to the service-owning party within 1 business day of taking effect, in the reporting entity's local time | | Must | Provisional | Head of Service Assurance | Incident record INC-2026-0417 |
| ORD-003 | 1.1 | Preserve the last valid record on failed update | Every record in a failed bulk update is left at its last valid value. Unprocessed records are visible to the operator who submitted them | | Must | Committed | GM Order Management | Incident record INC-2026-0392 |
| ORD-004 | 1.0 | Evidence every eligibility determination | Every eligibility determination is auditable and reproducible for 18 months, under the `BRL-002` eligibility rule and the `BRL-011` evidence-retention rule | | Must | Provisional | Regulatory Reporting Manager | [TBD — source: "we need to be able to explain a decision if asked"] |
| ORD-005 | 1.0 | Segregate contractor attendance data | Only the contracting party that submitted attendance data sees it | | Must | Committed | GM Field Operations | Field services agreement cl 12 |
| ORD-006 | 1.0 | Restore service capacity at peak volume | Order capture is sustained at the December peak without a customer-visible wait, measured against the volume recorded in December 2025 | | Should | Assumed | [TBD — Head of Capacity Planning to confirm by 2026-10-15, ASM-004] | ASM-004 |

**What each row demonstrates**

| Row | Shows |
|---|---|
| ORD-001 | KPP carrying threshold **and** objective as two labelled values, and a tolerance naming the obligation it breaches |
| ORD-002 | Calendar basis inside the tolerance — the period is useless without its timezone |
| ORD-003 | The business-visible outcome of a failure, with no mechanism named. Bulk stated explicitly, because the individual case does not carry |
| ORD-004 | **Executive altitude.** The outcome — auditable, reproducible, for how long — stays in the row; how a determination is reconstructed (record, rule version, inputs) is the `BRL-011` governance rule it cites. And a `[TBD]` quoting the vague source verbatim |
| ORD-005 | Active voice where the actor is load-bearing — the second recorded deviation in `standards/language.md` |
| ORD-006 | `Assumed` status pointing at the `ASM-NNN` that owns it. **A `[TBD]` names an owner and a date** — an unowned one is an invented number. The tolerance quantifies the business's demand ("no customer-visible wait") and leaves the latency figure to the response |

**Executive altitude — before and after**

The test in `standards/tables.md`: an executive understands the row without understanding reporting,
governance, architecture or implementation. Each pair keeps every detail — it moves, it is never
dropped.

| ✗ Written as a control | ✓ Outcome in the register | Detail moves to |
|---|---|---|
| `A resolution recorded after 17:00 on the fifth business day after month end is counted in the following month and the prior month is restated` | `The monthly figure is published within 5 business days of month end and is complete for that month` | `BRL-NNN` Reporting · Cut-off and Late-arriving data |
| `Source, included, excluded and exception populations are reconciled record by record and in aggregate, and any variance is explained before publication` | `A published figure is reconciled to its source records before it is published` | `BRL-NNN` Governance · Reconciliation · Appendix H.2 |
| `A figure found wrong after publication is recalculated under the rule version then in force. It is flagged as restated and resubmitted with a variance explanation` | `A published figure later found wrong is corrected in the next reporting cycle` | `BRL-NNN` Reporting · Restatement · Governance · Rule versioning |

**The same requirements written wrong**

| ✗ | Why it fails |
|---|---|
| `The system should restore order capture quickly` | Modal, unquantified, and "the system" names nobody |
| `RTO 4 hours, RPO 1 hour` | Technical target. The design response's answer, not the demand |
| `Users can see which records failed` | `can [verb]` describes a granted capability, not a delivered state |
| `Notify affected parties promptly` | Verb-first is correct for a *title*; a tolerance is noun-first and passive, and "promptly" is unquantified |
| `Order capture is restored within 4 hours` (title cell) | A title commands and carries no value — this is a tolerance in the wrong column |
| `Attendance data is appropriately segregated` | Unquantified adjective. Name the population that may see it |
| `Each determination retains a stable identifier linking the outcome to its originating record and the rule decision applied` | A control, not an outcome. No executive can read it; state *auditable and reproducible* and move the mechanism to an Appendix G governance rule |

---

## ORD Template

Save output to `docs/ord/[system-name]-ORD.md`.

**The register schema, and the objective, scenario, business-rule, decision, risk and issue,
related-initiative, impact, referred-requirement, assumption and dependency schemas are defined
once** in `standards/tables.md`; the reporting consumer, measure definition
and data element schemas in `standards/reporting.md`. They are authoritative there. This template shows where
each lands — it does not restate a column set.

**The body carries what a reader acts on; the appendices carry what a reader looks up.** §1–§7 are
the outcome, the problem, the scope, the actors, the objectives and the requirement register. What
is still open — decisions, risks, issues and assumed figures — is surfaced in §1 by ID. Every
appendix is cited from the body by ID, holds detail, never a second commitment, and never repeats
another section.

**Body sections always appear; empty appendices never do.** §1–§7 appear in every ORD, and a body
section with nothing to state says so in one line. **An appendix, or an appendix subsection, with
no content is skipped entirely** — no heading, no "none" line. Letters are fixed by content and never
close up: an ORD carrying no decisions, risks or issues goes from Appendix E to Appendix G. The
header's `Appendices` line lists the ones present.

**What is emitted.** Headings, header fields, table header rows and the italic blockquotes that open
*View of* or *Declaration* are written into the ORD as shown. **Every other sentence below is
guidance to the author and is never copied into the ORD** — the author writes the section's
content in its place.

```markdown
# Operational Requirements Document
## [System / Service Name]

**Version:** 1.0
**Date:** YYYY-MM-DD
**Status:** Draft | Under Review | Approved
**Document tier:** [weakest status carried by any requirement marked as a Key Performance Parameter (KPP)]
**Owner (convenor):** [Role / Name]
**Approvers:** [named business owners — endorsement is not approval]
**Design support:** [per business unit in scope — `Unit: named role` who answers its business questions while the SOAP is drafted, or `Unit: [TBD — Owner, due YYYY-MM-DD]`]
**Classification:** [Internal / Confidential / Restricted]
**Conformance:** ISO/IEC/IEEE 29148:2018 (stakeholder and system requirements), organised by
ISO/IEC 25010:2023 quality characteristics at §7.
**Appendices:** [the appendices present, by letter and title — e.g. `A Traceability · B Assumptions · E Testable Acceptance Criteria`]
**Structure:** write-ord 4.x — deviation from the requirements-documents pack declared — section map in
write-ord REFERENCE.md § *Deviations from the requirements-documents pack*.

---

## 1. Executive Summary

Narrative. Introduces no commitment that is not a row elsewhere, and restates no value a row
already carries — cite `ORD-NNN`, `OBJ-NNN`, `D-NNN`, `R-NNN`, `I-NNN` and `ASM-NNN` instead of
repeating the figure.

**Mandatory, and written last** — from the register that exists, never from the brief, which is how
a summary comes to promise what the register does not contain. Five short paragraphs, in order:

1. **The problem** — in one or two sentences, citing §3.
2. **The outcome required** — what is true once the change is in service, citing `OBJ-NNN`.
3. **What is changing** — the processes, systems and reporting touched (`IMP-NNN` with
   `Treatment: Addressed`).
4. **What is not changing** — the deliberate exclusions, citing §4.2.
5. **What is unresolved** — each open decision, high risk and open issue
   that affects a KPP-bearing requirement or the scope, and each KPP resting on an `Assumed`
   figure — every one by ID with its owner. The full registers are Appendices F and B, and the tier is in the header; this
   paragraph is how an approver sees what they are signing up to without opening them.

For a reader who reads nothing else. **It never describes the operating state in detail** — that is
§2.3's job.

---

## 2. Objective

### 2.1 Purpose
What this document defines and for whom.

### 2.2 Business objectives
The Business Requirements Document (BRD) objective(s) this Operational Requirements Document (ORD)
serves, by `BO-N`. Where no BRD exists, say so and name the proximate
source.

### 2.3 Target operational state

> *View of §6. Cites `OBJ-NNN`; states no value of its own and introduces no commitment.*

The operating picture once the change is in service — how the work runs, who does what, and what a
normal day looks like. Prose, and the only place in this document a reader sees the end state whole.

**Outcomes only. No mechanism.** No component, product, platform, protocol, integration pattern or
technical recovery approach. The test: if a sentence would change when architecture picks a
different option, it does not belong. **Never call this "solution vision"** — the name draws
solution content from every author who reads it.

---

## 3. Problem Statement

Open with the business context — the operational mission this change serves, in a short
paragraph. Then state the specific operational problems this change addresses, **each stated as a problem whose solution
is unknown**. Prose. Each traces to a `BO-N`; each `OBJ-NNN` at §6 names the problem it closes.

The BRD's problem is enterprise-level; this is the operational drill-down, and it is what lens 1
(operational purpose) resolves to. **A problem carries no ID and no threshold** — `OBJ-NNN` holds
the measurable form, and a problem register would be the same content inverted into a second
editable place. A problem naming a mechanism, product or component has become a solution and is
rewritten.

---

## 4. Scope

### 4.1 In scope
What this document covers — processes, populations, channels, geographies, timeframes.

### 4.2 Out of scope
The out-list, stated, never implied. **Always includes** staffing and organisational requirements,
infrastructure and facilities, and the support model — see REFERENCE.md § *Demand-side scope*. For a named
impact, `IMP-NNN.Treatment` is authoritative and this section cites the ID; prose keeps the
exclusions that have no row.

An out-of-scope item is excluded and delivered by nobody as a result of this document. Something
another owner will deliver is a referred requirement (Appendix C.1); adjacent work is a related initiative
(Appendix C.3). A deferred item still in scope is a `Won't` register row, not an exclusion.

**A descoped item** — in scope at an earlier version, removed since — is an exclusion here marked
`Descoped in v[N]`, with the Appendix N entry recording when, by whom and why.

---

## 5. Operational Actors

Who and what the operational process runs through. Schema in `standards/tables.md` § *Operational actor*.
**No ID: the actor name is the key.** Governance roles are not actors — they go in the header. Reporting consumers are listed in Appendix H.1, not here, unless they also act in the
process.

---

## 6. Operational Objectives

The outcome layer. `OBJ-NNN` schema in `standards/tables.md` — objective, baseline, target, target date,
traceability. **Every §7 register row traces to one.** Where baseline or target is unavailable,
carry `[TBD — source: "…"]`; never invent a baseline. Each objective names the §3 problem it closes.

---

## 7. Operational Requirements

Organised by ISO/IEC 25010:2023 characteristic. **All nine appear, every time.** Register schema in
`standards/tables.md` § *Requirement register — the demand-side ORD*.

**Executive altitude.** Every `Business Tolerance` passes the test in `standards/tables.md`: an executive
understands it without understanding reporting, governance, architecture or implementation.
Classification, cut-off, reconciliation and evidence detail is cited from Appendix G or Appendix H, never
written into the row.
**[AI]** prefixes a `Business Tolerance` governed by `standards/ai.md`.
**KPP** is its own column and carries threshold and objective as 2 labelled values.
**`Ver`** is the requirement's own version. **Traceability is not a register column** — it lives
once, in Appendix A. No row states a technical target.

**Sub-characteristics with no requirement are omitted from the body** and listed once in §7.10.
**Characteristics are never omitted** — one with nothing to state says so explicitly.

A supporting view is permitted inside the subsection it serves — see § *Supporting views*.

| § | Characteristic | Sub-characteristics carrying requirements |
|---|---|---|
| 7.1 | Performance Efficiency | Time Behavior · Resource Utilization · Capacity |
| 7.2 | Reliability | Availability · Fault Tolerance · Recoverability · Faultlessness · **Robustness** *(AI)* |
| 7.3 | Security | Confidentiality · Integrity · Non-repudiation and Accountability · Authenticity · Resistance · Compliance Frameworks · **Prompt Injection and Model Attack Surface** *(AI)* |
| 7.4 | Compatibility | Interoperability *(detail → Appendix J)* · Coexistence |
| 7.5 | Flexibility | Scalability · Adaptability · Installability · Replaceability |
| 7.6 | Maintainability | Modifiability · Analyzability · Supportability · **Record-Keeping and Inference Logging** *(AI)* |
| 7.7 | Interaction Capability | Accessibility · Learnability · Self-Descriptiveness · **User Controllability and Intervenability** *(AI)* · **Transparency and Explainability** *(AI)* |
| 7.8 | Functional Suitability | Functional Completeness · Functional Correctness · **Functional Adaptability** *(AI)* |
| 7.9 | Safety *(if applicable)* | Fail Safe · Hazard Warning · **Prohibited Outputs** *(AI)* |

**Numbers are fixed by position in this table** — 7.8.2 is Functional Correctness in every ORD —
and do not close up when a subsection is omitted. *(AI)* subsections always follow the 25010 ones,
so the trigger firing or not never moves a 25010 number.

Subsections marked *(AI)* are live only where the trigger test in `standards/ai.md`
fires. Where it does not, they are omitted from the body **and** from §7.10, and §7.10 states once
that the trigger did not fire.

**Functional Correctness is not an *(AI)* subsection.** A deterministic tolerance on a correct result
belongs there, and so do accuracy and fairness thresholds on a learned or generated component, as
`[AI]` rows — one sub-characteristic measured two ways.

**Functional Appropriateness carries no subsection.** It is functional content, owned by the product
side; it is referred via `REF-NNN`, never a §7.10 gap.

Where `standards/reporting.md` fires, its class map routes reporting requirements into
the subsections above. **It adds no subsection**; the detail behind them lands in Appendix H.

### 7.10 Coverage Gaps

Every sub-characteristic with no requirement, listed once.

| Absent subsection | Reason | Action |
|---|---|---|

A requirement that exists but is unquantified is **not** a gap — it stays in its table as a
`[TBD — source: "…"]` row.

### 7.11 Operating Environment and Constraints

Regulatory, contractual and policy constraints carrying operational weight, as register rows. Data
residency and jurisdiction belong here as business constraints; hosting model does not.

### 7.12 Operational Hours and Escalation Tolerance

The business tolerance for availability of support — **the tolerance, never the roster.** Register
rows. Severity definitions are context; the response and resolution tolerances are rows.

---

## Appendix A — Traceability

Every requirement to its operational objective, business requirement and business objective — or
an explicit orphan flag. `Capability`, `Epic` and the PRD cross-link are written back, not authored
here.

| ORD# | OBJ | BR | BO | Orphan? | Business rules | Proposed AC | Capability | Epic | PRD# |
|---|---|---|---|---|---|---|---|---|---|

**Every row resolves to a BRD *objective*, not only to a business requirement, or is flagged as
orphan scope** — a tolerance tracing only as far as a `BR-` has no funded outcome behind it.
`Orphan?` reads `No`, `Yes — no BRD` where no BRD exists, or `Yes — no BRD objective`. `Business rules` lists the
`BRL-NNN` rows the requirement relies on; the rule's own `Affects` column is the reverse view and
must agree.

**`Proposed AC` cites, never restates.** It lists the `SCN-NNN` rows in Appendix E proposed as the
requirement's acceptance criteria — at least one per requirement. `$write-ac` owns `AC-NNN` and
mints it.

---

## Appendix B — Assumptions

`ASM-NNN` schema in `standards/tables.md` § *Assumption*. Every assumption the document rests on, stated once
here — **never embedded in a requirement's wording**. Owner and confirm-by are mandatory for any
assumption a register row cites as its `Source`. State the expected trajectory — when these are
expected to reach `Committed`. A falsified assumption is raised as a risk (`$raid add risk`).

---

## Appendix C — Referred Requirements, Dependencies and Related Initiatives

Three registers, kept apart — the tests are in `standards/tables.md` § *Related initiative*. A register with
no row is skipped.

### C.1 Referred requirements
`REF-NNN` schema in `standards/tables.md`. Content raised during elicitation that this ORD will not deliver,
each with a resolver group and a named recipient. No row is classified against a 25010
characteristic and no row becomes a requirement here.

### C.2 Dependencies
`DEP-NNN` schema in `standards/tables.md`. Model and provider dependencies (`MDL-NNN`) where `standards/ai.md` fires.

### C.3 Related initiatives
Schema in `standards/tables.md` § *Related initiative*. No ID.

---

## Appendix D — Conformance: ORD to Design Response

**Written when the design response is issued, and skipped until then** — an absent Appendix D means
the response is pending. One row per requirement, citing its `ORD#`; the tolerance is read from §7
and never copied here. Conformance is **Met**, **Met at threshold but not objective**, **Not met —
trade-off proposed**, or **Unanswered**.

| ORD# | Response | Conformance |
|---|---|---|

**An unanswered KPP is escalated rather than recorded.** Where a tolerance governs generated output,
the response is the **evaluation instrument**: the ORD names the population, the response draws the
set, picks the scorer and sets the pass mark. `standards/ai.md`'s `EVL-NNN` schema governs its form.

---

## Appendix E — Testable Acceptance Criteria

How each requirement is tested, and **the single home of every acceptance criterion in this
document**: one row per requirement under one condition, with the end state that must hold.
`$write-ac` mints `AC-NNN` from these rows — an `SCN-NNN` row is a testable acceptance criterion,
never an `AC-NNN`.

`SCN-NNN` schema in `standards/tables.md` (§ *Scenario*; its `Scenario` column names the condition). Every
requirement carries at least a Sunny Day row; a determination, measurement or eligibility
requirement carries both a Favourable and an Adverse Sunny Day row.

**A row proposed as an acceptance criterion is written in final form, ready to copy, and ends with
its provenance tag** — `[ORD-NNN · vN.N · Status · owner: <named role> · confirm by yyyy-mm-dd]`,
with `confirm by` left out for a `Committed` row. A KPP's proposed row states its threshold and
objective as two labelled values. The tag repeats the row's status and owner on purpose: it is how
the provenance travels with the copied criterion, and the handoff gate checks for it (OH-12).

---

## Appendix F — Decisions, Risks and Issues

A subsection with no row is skipped.

### F.1 Decisions
`D-NNN` schema in `standards/tables.md` § *Decision* — identifier, decision required, affected requirements,
options, owner, required by, status, resolution. **`$raid` owns the namespace; this document never
mints a decision ID** — where no RAID log exists, a numbered `[D-TBD-N]` with the owner and what must
be decided, cited by that number from every `BRL-NNN` and `ORD-NNN` row it governs.
Every unresolved matter affecting scope, methodology, classification, regulatory interpretation,
thresholds, population, ownership or historical comparability appears here. **An unresolved
decision is never left as an assumption inside a requirement.** Resolved rows stay, with their
resolution.

### F.2 Risks and accepted trade-offs
Schema in `standards/tables.md` § *Risk and issue*. **Staged for the RAID log, never kept here.** Before
`$raid add risk` mints an `R-NNN`, the row carries `[R-TBD-N]` and is held in full; once logged,
the row keeps only ID, title and the requirements it affects, and the RAID log is authoritative.
An accepted trade-off also states the business consequence accepted.

### F.3 Issues
Schema in `standards/tables.md` § *Risk and issue*. Something that has already happened and bears on this
document — a blocker, a contested obligation, an unobtainable source. Staged the same way:
`[I-TBD-N]` until `$raid add issue` mints the `I-NNN`, then a citation only.

---

## Appendix G — Business Rules

> *Declaration: business rules are functional content, carried here by design. The body states what
> must happen; this appendix states how decisions are made.*

`BRL-NNN` schema in `standards/tables.md` § *Business rule*. Every rule names its owner, its status and the
requirements it affects. Where a PRD in the chain already states a rule, the row cites the PRD's ID
and restates nothing. **Groups in this order; a group with no rule is skipped**, and the appendix is
skipped only when the document carries no rule at all.

### G.1 Classification rules
Inclusion · exclusion · cohort assignment · eligibility.

### G.2 Reporting rules
Reporting periods · cut-offs · late-arriving data · calculations · restatements.

### G.3 Governance rules
Reconciliation · exception handling · evidence retention · rule versioning.

---

## Appendix H — Reporting Requirements

**Present where `standards/reporting.md` fires** — the change creates, alters or retires a measure, KPI, SLA,
performance metric or compliance figure somebody reports. Where it does not fire, the appendix
is skipped. Schemas in `standards/reporting.md`. Every binding statement here cites an
`ORD#`; this appendix holds detail, never a second register.

### H.1 Reporting consumers
Regulatory · contractual · operational · management · executive · audit — each consumer the source
evidences, its need, the measures it uses, and what this change moves for it.

### H.2 Reporting measures
One measure definition per reported measure — population, clock, rule set, lineage, correction
path, dimensions — keyed by the register row it details.

### H.3 Reporting data — attributes, dimensions and data elements
`DAT-NNN`. `Availability` is `Unconfirmed` until the source confirms an element already exists —
never assume an existing reporting platform holds it.

### H.4 Transparency, audit and acceptance
What a consumer or auditor is shown about how a figure was produced, and what is retained for
audit — each citing the register row and the Appendix G governance rule that carries it. **Acceptance
evidence for a reporting requirement is what an auditor would accept as proof** — the figure
reproduced from retained records under the rule version in force. State the audit need here and
cite the `SCN-NNN` row in Appendix E that tests it; the criterion itself is never restated.

---

## Appendix I — Impact Register

What the change touches, who owns it, and whether this document addresses it — identification and
accountability, never target state. `IMP-NNN` schema in `standards/tables.md`, including the closed
`Treatment` enum.

---

## Appendix J — Interface Detail

Per-interface technical attributes keyed to §7.4.1 rows by `ORD#`. Specification, not commitment.

---

## Appendix K — Service Level Summary

**Written only where a contract, SLA or reporting consumer needs the service levels in one place**;
otherwise skipped. A view: it cites `ORD#` and restates the agreed value by reference, per
`standards/tables.md` § *View Tables*.

> *View of §7. Values are authoritative in the referenced rows; this table adds no new commitments.*

| ORD# | Section | Tolerance | Agreed value | Measurement period |
|---|---|---|---|---|

---

## Appendix L — Related Documents

The reference list: every source this ORD cites, including the BRD, contracts, legislation,
standards, incident records and existing service level agreements (SLAs). Schema in `standards/tables.md` § *Reference list*, with
citation forms from `standards/language.md` § *Citing Sources*. One row for each source cited anywhere in the
document, and no row that nothing cites.

| Cited as | Full citation | Type |
|---|---|---|

---

## Appendix M — Glossary

Every term, acronym and identifier the document uses, defined once. **Emit only the entries the
document uses**; a subsection with no entry is skipped. M.1–M.3 are views of `standards/tables.md`, copied
verbatim and never reworded.

### M.1 Core terms and acronyms

> *View of `standards/tables.md` § Core terms. Copied verbatim; this table adds no new commitments.*

| Term | Definition |
|---|---|

### M.2 Prioritisation and status definitions

> *View of `standards/tables.md` § Prioritisation and status definitions. Copied verbatim; this table adds no new commitments.*

The `MoSCoW`, `KPP`, `Status` and rule-status definitions, with the note distinguishing `Won't`
from out of scope and descoped.

### M.3 Identifiers

> *View of `standards/tables.md` § ID Namespaces. Copied verbatim; this table adds no new commitments.*

| Prefix | Identifies |
|---|---|

One row per prefix the document uses, including the column headings that name one (`BO`, `BR`,
`PRD#`). `[TBD — …]` is defined once, in M.1; the staged RAID placeholders are covered by the
`D-NNN` · `R-NNN` · `I-NNN` row.

### M.4 Document terms

Terms specific to this change — products, populations, local roles — that M.1 does not hold. Adopt
ISO/IEC/IEEE 24765 and, for AI, ISO/IEC 22989:2022 terms rather than coining local ones.

| Term | Definition |
|---|---|

---

## Appendix N — Change History

**The document's only version record.** Every version, every status or value change, and every
descoping: what changed, when, by whom, why, and which assumption or decision it closed.

| Version | Date | Author | Change |
|---|---|---|---|
| 1.0 | YYYY-MM-DD | [Name] | Initial draft |
```
