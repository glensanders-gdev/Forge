# Responsible AI Sources

The single register of the sources `/check-rai` cites. Every check in [CHECKS.md](CHECKS.md) refers
to a source by its ID. When a source changes, update it here first, then update any check that
depends on the changed fact.

| | |
|---|---|
| **last_reviewed** | 2026-12-08 |
| **next_review** | 2027-03-08 |
| **review_cadence** | Quarterly (every 3 months) |
| **reviewed_by** | Initial research<!--forge-only--> (`docs/research/responsible-ai-check.md` in Forge)<!--/forge-only--> |

The review procedure is in [REVIEW-SOURCES.md](REVIEW-SOURCES.md). Every review moves both dates
forward, even when nothing has changed.

---

## Register

| ID | Source | Owner | Status | Version / date seen | URL | Verified |
|----|--------|-------|--------|---------------------|-----|----------|
| S1 | Australia's AI Ethics Principles | DISR | Voluntary | Page updated 2 Dec 2025 | https://www.industry.gov.au/publications/australias-artificial-intelligence-ethics-principles/australias-ai-ethics-principles | 2026-12-08 |
| S2 | Policy for the responsible use of AI in government | DTA | Mandatory for non-corporate Commonwealth entities | v2.1, 21 Oct 2026 (v2.0 effective 15 Dec 2025) | https://www.digital.gov.au/ai/ai-in-government-policy | 2026-12-08 |
| S3 | AI impact assessment tool and guidance | DTA | Mandatory for in-scope use cases under S2 | Updated 1 Dec 2025 | https://www.digital.gov.au/ai/impact-assessment-tool/introduction | 2026-12-08 |
| S4 | AI technical standard | DTA | Strongly recommended under S2 | Not confirmed | https://www.digital.gov.au/policy/ai/AI-technical-standard | Unverified version |
| S5 | Agentic AI addendum to S4 | DTA | Best practice | Not confirmed | https://www.digital.gov.au/policy/ai/agentic-ai-addendum-introduction | Unverified version |
| S6 | Guidance for AI Adoption (AI6), implementation guidance | NAIC (DISR) | Voluntary, for industry | Published 21 Oct 2025; PDF 5 May 2026 | https://www.ai.gov.au/staying-safe-and-responsible/essential-ai-practices/guidance-ai-adoption-implementation-guidance | 2026-12-08 |
| S7 | Using public generative AI tools safely and responsibly (staff guidance) | DTA | S2 says agencies should consider it | Not confirmed | https://www.digital.gov.au/policy/ai/staff-guidance-public-generative-ai | Unverified version |
| S8 | National AI Plan | DISR | Policy direction; no AI-specific statute | Dec 2025 | https://www.industry.gov.au/publications/national-ai-plan | 2026-12-08 |

## Facts the Checks Depend On

When a review finds one of these facts has changed, update the fact here first, then the check that
cites it.

**S1: the 8 principles.** Human, societal and environmental wellbeing · Human-centred values ·
Fairness · Privacy protection and security · Reliability and safety · Transparency and
explainability · Contestability · Accountability.

**S2: scope.** S2 binds non-corporate Commonwealth entities under the PGPA Act 2013. Defence and the
national intelligence community are carved out. Corporate Commonwealth entities are encouraged to
apply it.

**S2 Appendix C: in-scope criteria.** A use case is in scope if *any* of these apply:
1. more than insignificant harm to individuals, communities, organisations, the environment, or the collective rights of cultural groups including First Nations peoples;
2. it materially influences administrative decisions affecting any of those;
3. the public may interact with it, or be significantly affected by its outputs, without human review;
4. it uses personal, sensitive or security-classified data;
5. the DTA directs that it is elevated risk.

The areas to examine closely are recruitment and employment, automated discretionary decisions,
justice and democratic processes, law enforcement and profiling, border control, health, education,
and critical infrastructure. Incidental AI, such as grammar checks or AI-assisted search, is excluded.
So is early experimentation that commits to no design decisions, risks no harm, and adds no privacy or
security risk.

**S2: deadlines** (counted from 15 Dec 2025):
- strategic position: 15 Jun 2026;
- accountable use case owners, the internal register, operationalising responsible AI, and staff training: 15 Dec 2026;
- impact assessments begin: 15 Dec 2026;
- existing use cases brought into line: 30 Apr 2027.

**S2: risk tiers.**
- **Medium:** consider governance by a board or a senior executive.
- **High:** report to the accountable official, govern through a board or senior executive, report to the DTA at deployment, and review at least every 12 months.
- **Material change:** re-validate the impact assessment.

**S3: mechanics.**
- **Threshold assessment (sections 1 to 4):** inherent risk is rated as likelihood × consequence. The highest single rating sets the overall rating, and uncertainty takes the higher rating.
- **Full assessment (sections 5 to 12):** required when any rating is medium or high.
- **Roles:** an assessing officer and an approving officer.
- **Internal processes:** may replace the tool only if they cover all its provisions and produce the same or a higher risk outcome.

**S4: lifecycle stages.** Whole-of-lifecycle (statements 1 to 8) · design (9 to 12) · data (13 to
19) · train (20 to 25) · evaluate (26 to 30) · integrate (31 and 32) · deploy (33 to 36) · monitor
(37 to 39) · decommission (40 to 42).

**S5: agentic statements AGT.1 to AGT.8.**
- governance and safeguards;
- memory scope, retention, provenance and deletion;
- bounded workflows with defined decision points and human approvals;
- orchestration and data-flow controls between agents;
- further statements covering the data through decommission stages.

**S6: 6 essential practices.**
1. Decide who is accountable.
2. Understand impacts and plan accordingly.
3. Measure and manage risks.
4. Share essential information.
5. Test and monitor.
6. Maintain human control.

S6 evolves the 2024 Voluntary AI Safety Standard (10 guardrails), which has not been withdrawn.

**S8: legal context.** Mandatory guardrails for high-risk AI were not pursued in December 2025.
Existing laws apply: privacy, consumer, anti-discrimination and administrative law.

## Open Items for the Next Review

- Confirm the S4, S5 and S7 versions and dates.
- Read the S3 .docx template for its risk categories (3.1 to 3.8) and its likelihood and consequence tables, then refine [CHECKS.md § Screen](CHECKS.md#screen).
- Record what changed in S2 v2.1. The DTA calls it "minor updates" and publishes no change log.
