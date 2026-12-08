# Responsible AI Checks

Each check is a question with a source ID from [SOURCES.md](SOURCES.md). Mark every check as Met,
Partial, Gap or Not evidenced, and cite where the evidence is (file:line, document section, or the
user's description).

## Code Signals

When the input is a codebase, the inventory includes every match for these signals:

- **Model SDKs and endpoints:** `anthropic`, `@anthropic-ai`, `openai`, `azure openai`, `bedrock`, `vertexai`, `google.generativeai`, `mistralai`, `cohere`, `ollama`, `transformers`, `langchain`, `llamaindex`, `semantic-kernel`, and raw HTTP calls to model APIs.
- **Prompts and model identifiers:** system prompts, prompt templates, model ID strings.
- **Agents and tools:** agent definitions, tool and function schemas, MCP server configuration, scheduled or autonomous jobs that call a model.
- **AI-shaped decisions:** classification, scoring, ranking, eligibility, triage or routing logic fed by model output.
- **Data flowing to a model:** which fields reach the prompt, and whether any are personal, sensitive or classified.

A dependency with no call site is listed as dormant, not as a use case.

## Screen

Run once per use case, before the checks.

1. **Scope.**
   - `aps` profile: test each S2 Appendix C criterion. Any single "yes" puts the use case in scope. Then note whether it touches an area to examine closely, and whether it is excluded as incidental use or early experimentation.
   - `industry` profile: apply the same five criteria as a materiality test. Record "material" or "not material".
2. **Indicative inherent risk.** The overall tier is the **highest** single rating. Where uncertain, take the higher rating. Label the result *indicative* every time (S3).
   - `aps` profile: rate each of the 8 S3 inherent risk categories (3.1 to 3.8). Choose a likelihood and a consequence under current controls, then read the rating from the S3 risk matrix in SOURCES.md.
   - `industry` profile: rate each of the 8 S1 principles Low, Medium or High: how likely harm is under current controls, and how severe it would be.
3. **Route.**
   - `aps` and in scope: the next step is the DTA AI impact assessment tool (S3). An indicative Low means the threshold assessment may end at section 4. Medium or High means the full assessment is needed.
   - `industry`: the next step is S6 practice 3, an organisation-level risk assessment.

## Spine: AI Ethics Principles (S1). All profiles.

| # | Principle | Check |
|---|-----------|-------|
| P1 | Wellbeing | Are benefits stated, and are harms to people outside the user base (society, environment) identified? |
| P2 | Human-centred values | Are human rights, diversity and autonomy considered, including the collective rights of First Nations peoples? |
| P3 | Fairness | Is bias tested or assessed for the affected groups, and is the system accessible and inclusive? |
| P4 | Privacy and security | Is the data that reaches the model minimised, lawful and secured, and is resilience to adversarial input (such as prompt injection) addressed? |
| P5 | Reliability and safety | Are acceptance criteria, testing and monitoring defined for the intended purpose? |
| P6 | Transparency and explainability | Are people told when AI significantly affects them or interacts with them, or created content they rely on (S9), and can its outputs be explained? |
| P7 | Contestability | Is there a timely way for an affected person to challenge a use or an outcome? |
| P8 | Accountability | Is a named person accountable for each lifecycle phase, with human oversight enabled? |

## Profile `aps`: DTA AI policy (S2, S3, S4)

| # | Check | Source |
|---|-------|--------|
| A1 | Was the use case assessed against the in-scope criteria during design, and was that assessment documented? | S2 |
| A2 | For an in-scope use case, is there an accountable use case owner? | S2 |
| A3 | Is the use case entered in, or planned for, the agency's internal register of in-scope AI use cases? | S2 |
| A4 | Has an impact assessment been started at design, with an assessing officer and an approving officer named, and is it due to be finalised before deployment? | S2, S3 |
| A5 | For an indicative High tier, is governance by a board or senior executive planned, along with reporting to the accountable official and the DTA and a review every 12 months? | S2 |
| A6 | Are re-validation triggers defined, including material changes made by vendors? | S2, S3 |
| A7 | Are there routes for staff and the public to report AI safety concerns, and an incident process? | S2 |
| A8 | Is the use reflected in the agency's AI transparency statement, or will it need to be? | S2 |
| A9 | Do the design, data, evaluation and monitoring artefacts address the S4 statements for the lifecycle stage the work has reached? | S4 |

## Profile `industry`: Guidance for AI Adoption (S6)

| # | Practice | Check |
|---|----------|-------|
| I1 | Decide who is accountable | Are there accountable people, supply-chain responsibilities and AI literacy? |
| I2 | Understand impacts and plan accordingly | Are stakeholders engaged, are feedback and redress available, and are systemic issues monitored? |
| I3 | Measure and manage risks | Are AI risks assessed, controlled, and reported when incidents occur? |
| I4 | Share essential information | Is there an AI register entry, transparency to users, supply-chain transparency, and disclosure of AI-generated content (S9)? |
| I5 | Test and monitor | Are there pre-deployment tests, performance monitoring, testing proportionate to risk, and data and cyber security? |
| I6 | Maintain human control | Can a human oversee, intervene, pause and decommission the system? |

## Overlay `agentic`: Agentic AI addendum (S5)

| # | Check |
|---|-------|
| G1 | Are the agent's authority, tools and permissions bounded and documented? |
| G2 | Is the agent's memory scoped, with retention, provenance and deletion defined? |
| G3 | Do consequential actions pass a defined decision point with human approval? |
| G4 | Are data flows between agents controlled against exfiltration and unauthorised access? |
| G5 | Can a cascading failure be detected, stopped and rolled back? |
