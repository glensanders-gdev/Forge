# Research: Responsible AI Check (`/check-rai`)

**Date:** 2026-12-08
**Status:** Complete. Primary sources were read directly on 2026-12-08. Open questions are listed at the end.

## Question

What do the Australian Government's responsible and ethical AI standards require, and which
parts can a Forge `/check-rai` skill check work against? How should the skill keep its
sources current through a quarterly review?

## Current State in Forge

| Artefact | What it covers | Gap |
|----------|----------------|-----|
| `rules/common/ai-use.md` | DTA *staff* guidance on public generative AI: protect information, assess output, own the decision | Covers how staff use AI tools. Says nothing about AI built into a product, use case or system |
| `/idea-ai` | Evidence review of a proposed AI idea | Explicitly grants no Responsible AI approval, and names no RAI gate to send work to |
| `/check-pii` | PII detection and a living compliance report | Covers the privacy principle only. Its report-and-review shape is a good template |
| `/knowledge-health`, `/standup`, `/start-sprint` | Staleness checks against a `*-last-run` date in `preferences.md` | Existing pattern for a recurring review nudge |

No Forge skill assesses work against the AI Ethics Principles or the DTA AI policy.

## Findings

### 1. The source landscape (verified 2026-12-08)

| # | Source | Owner | Binding? | Version / date | Canonical URL |
|---|--------|-------|----------|----------------|---------------|
| S1 | Australia's AI Ethics Principles (8) | DISR | Voluntary | Page updated 2 Dec 2025 | industry.gov.au/publications/australias-artificial-intelligence-ethics-principles/australias-ai-ethics-principles |
| S2 | Policy for the responsible use of AI in government | DTA | **Mandatory** for non-corporate Commonwealth entities (NCEs) | v2.1, minor update 21 Oct 2026; v2.0 effective 15 Dec 2025 | digital.gov.au/ai/ai-in-government-policy |
| S3 | AI impact assessment tool and guidance | DTA | Mandatory for in-scope use cases under S2 (or an equivalent internal process) | Updated 1 Dec 2025; replaces the 2024 "Pilot AI assurance framework" | digital.gov.au/ai/impact-assessment-tool/introduction |
| S4 | AI technical standard (42 statements across 8 lifecycle stages) | DTA | "Strongly recommended" under S2 | Not confirmed (see Open Questions) | digital.gov.au/policy/ai/AI-technical-standard |
| S5 | Agentic AI addendum to S4 (statements AGT.1 to AGT.8) | DTA | Best practice | Not confirmed | digital.gov.au/policy/ai/agentic-ai-addendum |
| S6 | Guidance for AI Adoption (AI6), *foundations* and *implementation* | National AI Centre (DISR) | Voluntary, for industry | First published 21 Oct 2025; implementation PDF published 5 May 2026 | ai.gov.au/staying-safe-and-responsible/essential-ai-practices (redirected from industry.gov.au) |
| S7 | Using public generative AI tools safely and responsibly (staff guidance) | DTA | Should consider (S2) | Already used by `ai-use.md` | digital.gov.au/policy/ai/staff-guidance-public-generative-ai |
| S8 | National AI Plan | DISR | Policy direction | Dec 2025 | industry.gov.au/publications/national-ai-plan |

**Regulatory context (S8):** In December 2025 the government decided not to proceed with the
proposed mandatory guardrails for high-risk AI. It relies on existing law for now (privacy,
consumer, anti-discrimination and administrative law) and announced an AI Safety Institute.
Outside the APS, no single AI law can be checked against. AI6 and the Ethics Principles are
the national reference points.

**S6 does not formally replace S1 or the Voluntary AI Safety Standard.** The Ethics Principles
page says AI6 "evolves" the 10 guardrails and the 8 principles. Neither has been withdrawn.

### 2. The common spine: 8 AI Ethics Principles (S1)

Every government instrument maps back to these. The impact assessment tool (S3) structures its
full assessment around seven of them, in sections 5 to 11.

| Principle | Short test |
|-----------|-----------|
| Human, societal and environmental wellbeing | Does the system benefit individuals, society and the environment, including people beyond its users? |
| Human-centred values | Does it respect human rights, diversity and individual autonomy? |
| Fairness | Is it inclusive and accessible, and free of unfair discrimination? |
| Privacy protection and security | Does it uphold privacy and data protection, and secure the data? |
| Reliability and safety | Does it operate reliably for its intended purpose, with safety proportionate to risk? |
| Transparency and explainability | Can people tell when AI significantly affects them or interacts with them? |
| Contestability | Is there a timely way to challenge the system's use or its outcomes? |
| Accountability | Are responsible people identifiable for each lifecycle phase, and is human oversight enabled? |

### 3. DTA policy v2.1 (S2): mandatory requirements and deadlines

These apply to NCEs. Defence and the national intelligence community are carved out. Corporate
Commonwealth entities are "encouraged" to apply the policy.

| Requirement | Deadline (from 15 Dec 2025 effect) |
|-------------|-----------------------------------|
| Public AI transparency statement, reviewed annually, DTA notified | Ongoing |
| Accountable official(s) designated, DTA notified | Ongoing |
| Strategic position on AI adoption | 6 months: 15 Jun 2026 |
| Accountable use case owner for each in-scope use case | 12 months: 15 Dec 2026 |
| Internal register of in-scope use cases, shared with DTA every 6 months | 12 months: 15 Dec 2026 |
| Operationalise responsible AI (adoption process, staff told about the Ethics Principles, staff and public routes to report concerns, AI incident process) | 12 months: 15 Dec 2026 |
| Mandatory responsible-AI training for all staff | 12 months: 15 Dec 2026 |
| Assess new use cases against the in-scope criteria during design; impact assessment for in-scope use cases | Begin by 15 Dec 2026 |
| Existing, unassessed use cases scoped and brought into line | 30 Apr 2027 |

**In-scope criteria (Appendix C).** A use case is in scope if *any* of these apply:
1. Its use, misuse or failure could cause more than insignificant harm to individuals, communities, organisations, the environment or the collective rights of cultural groups, including First Nations peoples.
2. It materially influences administrative decisions affecting any of those.
3. The public may interact with it directly, or be significantly affected by its outputs without human review.
4. It is designed to use personal, sensitive or security-classified data.
5. The DTA has directed that it is an elevated-risk use case.

**Areas to examine closely (not automatically high risk):** recruitment and employment, automated
discretionary decisions, justice and democratic processes, law enforcement, profiling and border
control, health, education, and critical infrastructure.

Incidental AI (grammar checks, AI-assisted search) is excluded. So is early experimentation that
commits to no design decisions, risks no harm and adds no privacy or security risk.

**Risk tiers:**
- **Medium inherent risk:** consider governance by a board or senior executive.
- **High inherent risk:** report to the accountable official, govern through a board or senior executive, report to the DTA when deploying, and review at least every 12 months.
- **Material change** in scope, usage or operation: re-validate the assessment. Changes made by vendors should also be monitored.

### 4. Impact assessment tool (S3): mechanics

- **Threshold assessment (sections 1 to 4):** basic information, purpose and benefits, and inherent risk rated on likelihood × consequence across categories 3.1 to 3.8. The **overall rating is the highest single rating**. When raters are uncertain or disagree, the higher rating applies.
- **All risks low:** the approving officer can conclude the assessment at section 4.
- **Any risk medium or high:** complete the full assessment (sections 5 to 12). Sections 5 to 11 are fairness, reliability and safety, privacy and security, transparency and explainability, contestability, human-centred values, and accountability. Section 12 is review and next steps.
- **Roles:** an assessing officer, an approving officer and expert contributors. The accountable use case owner is a separate role.
- **Equivalence rule:** an internal process may replace the tool only if it covers all of the tool's provisions and produces **the same or a higher** risk outcome.

The equivalence rule constrains `/check-rai`. It cannot present itself as the impact assessment
unless it replicates the tool in full. It should be a **pre-assessment and readiness check** that
points to the official tool.

### 5. Guidance for AI Adoption (S6): 6 essential practices

This is the industry framework, and the right baseline for any organisation outside the APS.

1. **Decide who is accountable:** accountable people, supply-chain accountabilities, AI literacy and training, governance framework.
2. **Understand impacts and plan accordingly:** engage stakeholders, feedback and redress, monitor for systemic issues.
3. **Measure and manage risks:** an AI-specific risk framework, risk assessment, controls, incident monitoring and reporting.
4. **Share essential information:** an AI register, system transparency and explainability, supply-chain transparency, transparency about AI-generated content.
5. **Test and monitor:** pre-deployment testing, performance monitoring, testing proportionate to risk, data and cyber security.
6. **Maintain human control:** human oversight and intervention, and decommissioning.

The NAIC publishes supporting templates, including an AI register template and planning tools.

### 6. Technical standard (S4) and agentic addendum (S5)

The standard's lifecycle stages are whole-of-lifecycle (statements 1 to 8), design (9 to 12),
data (13 to 19), train (20 to 25), evaluate (26 to 30), integrate (31 and 32), deploy (33 to 36),
monitor (37 to 39) and decommission (40 to 42).

The agentic addendum adds AGT.1 to AGT.8. They cover governance and safeguards, memory scope and
retention, bounded workflows with defined decision points and human approvals, and orchestration
and data-flow controls between agents.

**Forge relevance:** Forge itself orchestrates agents. The addendum applies directly to agentic
work such as `/build` and workflows.

## Options for the skill's baseline

### Option A: Ethics Principles only

Check work against the 8 principles with plain-language prompts. This is simple and applies
everywhere, but it carries no policy weight and finds no gaps against the mandatory DTA
requirements.

### Option B: Profile-based, with a shared 8-principle spine (recommended shape)

The principles are the common core. A profile chosen from company config adds a framework overlay:
- `aps`: the DTA policy v2.1 checks (in-scope screen, risk tier, register, accountable owner, transparency, re-validation triggers), plus the S4 statements relevant to the work's lifecycle stage.
- `industry`: the AI6 six practices.
- `agentic` (adds to either profile): AGT.1 to AGT.8.

### Option C: Replicate the full impact assessment tool

This would yield an official-grade artefact. But the tool changes over time, and the policy requires
an internal process to reproduce the tool's outcomes exactly. Drift would make the output misleading,
so it carries high maintenance and high risk.

## Trade-offs

| | A: Principles only | B: Profiles | C: Full tool replica |
|---|---|---|---|
| Accuracy against binding policy | Low | Good (screen and readiness) | High, until the tool changes |
| Drift risk on quarterly change | Low | Medium (one sources file) | High (must match every tool update) |
| Applies outside the APS | Yes | Yes (`industry`) | APS only |
| Complexity | Low | Medium | High |
| Risk of being mistaken for approval | Low | Low, if worded as readiness | **High** |

## Quarterly source review: mechanisms

| Mechanism | How it works | Pros | Cons |
|-----------|--------------|------|------|
| M1. In-skill check | The skill's `SOURCES.md` records `last_reviewed` and `next_review` per source. Each run warns when a review date has passed | Self-contained. Fires exactly when the skill is used | Silent if the skill isn't run |
| M2. Ritual nudge | `/standup` or `/start-sprint` reads `rai-sources-last-review` from `preferences.md` and flags it after 90 days | Matches the existing `knowledge-health` and `context-health` pattern | One more check in those skills |
| M3. Scheduled agent | A cron or scheduled task runs a re-verify pass each quarter | Runs without a person starting it | Fetches have proven flaky, so needs a fallback. A remote agent can't edit local files |
| M4. `--review-sources` mode | Re-fetches each canonical URL, compares versions and "last updated" dates, reports differences, and writes nothing until a person approves | Gives the quarterly prompt a concrete action | A human must still read the substance of changes |

**Practical note from this session:** WebFetch timed out on every digital.gov.au and industry.gov.au
page, but `curl` worked. The review mode needs a fetch fallback and must report a failed fetch as
"unverified". A failed fetch must never count as "no change".

## Recommendation

1. **Build Option B:** profile-based, with the 8 Ethics Principles as the spine. Set the default
   profile from company config. Add the `agentic` overlay when the work involves agents.
2. **Advisory only, and say so.** Like `/idea-ai`, the skill grants nothing. For APS work it
   produces an in-scope screen and indicative inherent-risk tiers (using the tool's rule that the
   highest rating applies and uncertainty rounds up). It then routes to the official impact
   assessment tool. It never claims to be that assessment.
3. **Keep sources in one file.** `SOURCES.md` holds S1 to S8 with URL, owner, binding status,
   version, `last_reviewed` and `next_review`. All checks cite source IDs, so a quarterly update
   touches one file.
4. **Quarterly review: M1, M2 and M4 together.** The skill warns on every run once a review is due.
   `/standup` nudges after 90 days. `--review-sources` performs the review with a human gate before
   any write. M3 is optional, added only if the user wants an unattended reminder.
5. **Output a living report** in the shape of `/check-pii`: findings mapped to principle and source
   ID, gaps, recommended actions, and a "seek expert review" flag for complex cases (as `ai-use.md`
   requires).
6. **Link to existing skills:** `/idea-ai` names `/check-rai` as the RAI pre-check, and `/check-pii`
   is cross-referenced for the privacy principle.

**First quarterly review due:** 2027-03-08.

## Open Questions

- **How is the profile chosen?** *Decided 2026-12-08:* `/check-rai` is general-purpose. It covers
  all of the user's work and is not tied to nbn or any one company. Profile selection therefore can't
  depend on company config alone. It should come from a project setting or a run-time choice, with
  `industry` (AI6) as the default and `aps` chosen when the work is for a non-corporate Commonwealth
  entity. Where a company has its own AI policy, that policy still takes precedence, as
  `ai-use.md` already establishes. The skill should be `standalone: true`.
- **S4 and S5 versions and dates** could not be confirmed from the landing pages. Verify them during
  the first `--review-sources` run.
- **Risk categories 3.1 to 3.8** in the impact assessment tool, and its likelihood and consequence
  tables, are in the .docx template. They were not read in this session. Read them before writing the
  indicative-tier prompts.
- **What changed in v2.1:** the DTA describes it as "minor updates" but gives no change log. Diffing the
  v2.0 and v2.1 PDFs needs a PDF text tool, and `pdftotext` is not installed.

## References

- DTA, *Policy for the responsible use of AI in government* v2.1: https://www.digital.gov.au/ai/ai-in-government-policy, including the implementation, strategy-and-oversight, preparedness-and-operations, ai-use-case-impact-assessment and Appendix C sub-pages
- DTA, *AI impact assessment tool*: https://www.digital.gov.au/ai/impact-assessment-tool/introduction and its guidance pages
- DTA, *AI technical standard*: https://www.digital.gov.au/policy/ai/AI-technical-standard
- DTA, *Agentic AI addendum*: https://www.digital.gov.au/policy/ai/agentic-ai-addendum-introduction
- DISR, *Australia's AI Ethics Principles*: https://www.industry.gov.au/publications/australias-artificial-intelligence-ethics-principles/australias-ai-ethics-principles
- NAIC, *Guidance for AI adoption*: https://www.ai.gov.au/staying-safe-and-responsible/essential-ai-practices/guidance-ai-adoption-implementation-guidance
- DISR, *National AI Plan* (Dec 2025): https://www.industry.gov.au/publications/national-ai-plan/keep-australians-safe
- Forge: `global/.claude/rules/common/ai-use.md`, `global/.claude/skills/idea-ai/SKILL.md`, `global/.claude/skills/check-pii/SKILL.md`, `global/.claude/skills/knowledge-health/SKILL.md`
