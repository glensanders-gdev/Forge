# Copilot prompts

Standalone prompts for **Microsoft 365 Copilot Chat**. Each file is one skill rewritten for a chat that can't read your repo, run commands or save files.

## How to use

1. Open the file and copy **everything below the `---` line**.
2. Paste it as the first message in a new Copilot Chat.
3. Paste or attach your source material, then follow the prompts.

Copilot works only from what you give it. Anything it would have saved comes back as markdown, with a suggested filename for you to save. Records that carry over between chats, such as handoffs, RAID logs, learner records and incident records, persist only if you paste them back in next time.

Long outputs arrive in numbered parts. Type **CONTINUE** to get the next one.

**Size.** Every prompt fits in one Copilot message. Agent Builder's 20,000-character skill limit is not a constraint on these prompts: a prompt carries what its skill needs to run, and is pasted into Chat where it does not fit Agent Builder. Three are over the limit: `review-brd` (24k), `review-ord` (23k) and `write-prd` (21k).

## Typical chains

- **Planning:** front-gate (for a stakeholder's request) → idea → grill-me or grill-with-docs → research / prototype → write-prd → testplan → to-tickets → qa-plan → qa-report
- **Requirements review:** review-brd, review-ord
- **Session continuity:** handoff → (new chat) pickup · standup · update-context

## Prompts

| Prompt | What it does |
|---|---|
| accessibility | Design, implement and audit interfaces against WCAG 2.2 Level AA |
| add-backlog-item | Light grill, then a well-formed backlog entry |
| ai-first-engineering | Operating lens for teams where AI writes much of the code |
| break-down | Split one large ticket into smaller, well-scoped tickets |
| caveman | Terse reply style; full clarity kept at gates and warnings |
| changelog | Release notes: stakeholder summary plus technical changelog |
| check-scope | Mid-session check of progress against agreed goals; Keep / Defer / Drop |
| check-style | Review a document against your pasted company style guide |
| critic | Honest, prioritised critical evaluation |
| diagnose | Systematic investigation of a bug or repeated failure |
| estimate | Token-cost bands and story points |
| front-gate | Plain-language intake that turns a non-technical request into a Request Brief |
| grill-me | Stress-test a plan in rounds of up to 5 questions, each with a recommendation |
| grill-with-docs | As grill-me, checked against your glossary and ADRs |
| handoff | Compact a chat into a handoff document for a new chat |
| ia | Impact assessment of a proposed change |
| idea | Capture and stress-test a new idea |
| incident | Incident lifecycle: declare, investigate, resolve, post-mortem |
| ingest | Compile raw material into linked wiki pages (good for a Copilot Notebook) |
| pickup | Resume from a pasted handoff |
| prototype | Plan and build a throwaway spike to answer one design question |
| qa-plan | Human QA checklist from a PRD |
| qa-report | Dated QA evidence record |
| raid | Maintain a RAID log (Risks, Actions, Issues, Decisions) |
| research | Cache exploration findings into a topic file |
| review-brd | BRD conformance review against the handoff gate (BH-1 to BH-10) and business definition readiness (BD-1 to BD-10), with the readiness projection and path to readiness |
| review-diff | Two-axis code review (spec and standards) of a pasted diff |
| review-ord | ORD conformance review against the handoff gate (OH-1 to OH-16) |
| review-performance | Performance audit of pasted code |
| security-assessment | Threat model and OWASP Top 10 review of pasted code |
| seo | Technical, on-page and content SEO audit |
| standup | Start-of-session summary, goals and blockers |
| teach | Multi-session teaching tied to a real goal |
| testplan | Testing strategy for a feature or release |
| to-tickets | Plan or PRD into vertical-slice tickets |
| update-context | Turn a session's new terms and decisions into glossary updates |
| update-readme | Propose README updates from current project state |
| vibe-security | Security audit tuned to AI-generated code |
| write-adr | Architecture Decision Record |
| write-agent-brief | Requirements into a brief an AI agent or assistant can act on cold |
| write-article | Long-form content: wiki pages, summaries, briefs |
| write-prd | PRD in two phases with three confirmation gates |
| write-system-prompt | One agent spec rendered as a system prompt for Claude, OpenAI, Codex, M365 Copilot, Copilot Studio, GitHub Copilot or ServiceNow, with lint checks and a test set |

## Full single-file skills

The requirements skills also ship whole, every file they cite included, as one generated file each. Attach these rather than pasting them, because they are large (roughly 140,000 to 230,000 characters). `write-prd` has both: the condensed prompt above for pasting, and the full skill here.

| File | Skill |
|---|---|
| `review-language-standalone.md` | Check a requirements document's wording against the language standard |
| `write-ac-standalone.md` | Acceptance criteria from a PRD and ORD |
| `write-agent-brief-standalone.md` | Requirements into a brief an AI agent can act on cold |
| `write-brd-standalone.md` | Business Requirements Document |
| `write-ord-standalone.md` | Operational Requirements Document |
| `write-prd-standalone.md` | Product Requirements Document, full version |
| `write-reqs-standalone.md` | PRD and ORD together from one source |

## Not converted

These need a repo, terminal, git or the agent's own state, so they have no useful chat version.

| Skill | Why |
|---|---|
| approve | Archives files and seals the project log in the repo |
| backlog-list | Reads a backlog file; paste your backlog into add-backlog-item instead |
| build | Runs tickets and tests in the repo |
| check-pii | Scanning for personal information means pasting it into Copilot, which the data rules forbid |
| context-health, intent-layers | Measure an agent's context files |
| debrief, save-state | Covered by handoff (end-of-day and emergency-save cases) |
| feature-flag, tech-debt | Code-side registers that live in the repo |
| git-guardrails | Installs a git hook |
| graphify | Builds a code knowledge graph with tooling |
| grill-with-peer | Needs a second AI model in the loop |
| lang-rules, push-standards | Install rule files into the repo |
| learn | Records behaviour for the agent itself |
| resolve-findings | Updates a security report file; ask security-assessment to update a pasted report instead |
| rollback, update-dependencies | Run deployment or package commands |
| scan-first, test-coverage | Need the live source and a coverage tool |
| setup-brain | Scaffolds folders |
| tdd | Needs a test runner in the loop |
| token-report | Reads AI usage logs |
| write-a-skill, write-copilot-prompt | Write and register skill folders and prompt files in a repository |

## Maintenance

These prompts are adapted by hand from the skills in [`skills/`](../skills), not generated from them, so a change to a skill reaches its prompt only when the prompt is updated too. `review-brd` embeds a fixed copy of the gate and business definition criteria, and `review-ord` the gate criteria, both from requirements pack v1.18.
