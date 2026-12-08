---
name: commands
category: framework
standalone: false
description: Display all available Forge commands with a short description of what each does. Use when user runs /commands, wants to see available commands, or asks what skills are available.
---

# Commands

Display the full Forge command reference. No input required.

## Pipeline Position

Standalone reference utility — no pipeline position. User-invoked any time.

```
/commands     ← list all available Forge skills
```

Related: `/skill-health` (validates skills are functioning), `/update-forge` (installs new skills)

## Output

Print the following reference exactly:

---

## Forge Command Reference

### Ideation
| Command | What it does |
|---------|-------------|
| `/user:idea` | Capture and stress-test an idea — problem, baseline, targets, journey, impact vs effort |
| `/user:idea-ai` | Review an AI, agent or automation idea as an evidence-led reviewer — normalises the problem, tests reuse and non-AI alternatives, assigns maturity and a disposition; grants no approval |
| `/user:mermaid` | Build a Mermaid diagram from chat or files — offers a light grill first, picks the diagram type, saves a `.mmd` |
| `/user:create-project` | Progress an accepted idea into a new repo — grills before scaffolding |
| `/user:onboard` | Bootstrap Forge onto an existing project — explores codebase, scaffolds docs, migrates decisions |

### Pipeline
| Command | What it does |
|---------|-------------|
| `/user:grill-with-docs` | Planning phase entry point — grill against domain model, codebase, and CONTEXT.md |
| `/user:grill-me` | Ad-hoc stress-test only — bounded frontier rounds, no domain model context |
| `/user:grill-with-peer` | Challenge a plan with an independent peer model, then reconcile both models' conclusions |
| `/user:research` | Cache findings in topic-specific files under docs/research/ |
| `/user:prototype` | Spike ideas in throwaway code under /prototype |
| `/user:write-brd` | Author a Business Requirements Document to BABOK v3 — AFK ingests and classifies, HITL writes, then AFK self-assesses against the BH-1 – BH-10 handoff gate that decides whether ORD development can start |
| `/user:write-brd-v2` | Author a concise, funding-alignment BRD — HITL grills one question at a time, then writes a body of what the approver acts on — summary, objectives, cost of failure, scope, principles, constraints and approving GMs — with assumptions, dependencies, SMEs and the pointer to the separate -SR.md file /write-stakeholder writes in appendices. Shaped to clear the BH-1 – BH-4 bar |
| `/user:write-stakeholder` | Write a BRD's stakeholder requirements to a separate -SR.md file — HITL writes system-neutral SR-[DOMAIN]-[PROCESS]-NNN rows in a declarative blueprint under capability and process-step headings, with versioned anchors, baseline appendices, a routing register and §3 traceability |
| `/user:write-prd` | Synthesise session into a PRD — AFK explores and scopes, HITL confirms and writes |
| `/user:write-ord` | Synthesise a transcript/document into an Operational Requirements Document (ISO/IEC 25010:2023) — AFK ingests and classifies, HITL writes |
| `/user:write-reqs` | Author a PRD and ORD together from one source — AFK classifies functional vs operational, delegates each to /write-prd and /write-ord, then cross-links the BRD↔PRD↔ORD traceability |
| `/user:write-ac` | Transform a PRD and ORD into Jira acceptance criteria — AFK sorts KPPs/headline outcomes to Capability AC and detail to child issues, HITL writes docs/ac/ and optionally pushes to the linked Jira Capability behind a PUSH gate |
| `/user:write-agent-brief` | Turn an existing PRD, ticket or requirement set into a brief an AI agent acts on cold — AFK fills goal, done, criteria, constraints, scope and verify slots from the source, HITL puts every gap to you, AFK writes docs/briefs/ or a paste-ready block for a chat assistant |
| `/user:write-system-prompt` | Write an LLM-optimised system prompt for an agent on Claude, OpenAI, Codex, M365 Copilot, Copilot Studio, GitHub Copilot or ServiceNow — AFK builds one platform-neutral spec, HITL puts every gap to you, AFK renders per platform within its limits, lints it and writes a test set |
| `/user:review-brd` | Assess a BRD against the published handoff gate (BH-1 – BH-10, the `[TBD]` rule) — AFK advisory, per-item verdicts with evidence and one of four outcomes derived from them, no score |
| `/user:review-brd-v2` | Review a two-file v2 BRD — AFK detects the stage (BRD only, or BRD plus -SR.md), checks each file against its authoring gate and the two against each other, then applies /review-brd's BH-1 – BH-10 gate, business definition and projection through a v2 section map. Stage 1 answers readiness for /write-stakeholder; Stage 2 answers readiness for ORD development |
| `/user:review-ord` | Assess an ORD against the §7.1 gate (OH-1 – OH-13) plus the §7.3 defect scan and the §5 tier rule — AFK advisory, per-item verdicts with evidence and one of four outcomes derived from them, no score |
| `/user:review-language` | Check a BRD, PRD, ORD or AC's wording against the requirements language standard (modal bans, Style Manual rules, locale, citations) — AFK advisory, Defect/Advisory findings with suggested rewrites, no score. Runs inside /review-ord and /review-brd too. `--skill <name>` checks a skill's templates and worked examples |
| `/user:testplan` | Design the testing strategy — automated vs manual, critical path, what's not tested |
| `/user:estimate` | Estimate token cost bands and story points — table of estimates, human confirms, XL flags /break-down |
| `/user:break-down` | Split a large ticket into smaller smart-zone tickets |
| `/user:to-tickets` | Convert a plan/PRD into vertical-slice kanban tickets — tracer bullets sized to the smart zone with genuine blocking edges, quiz-before-publish |
| `/user:build` | Execute sprint AFK tickets in sequence with TDD — pauses at HITL and blockers, resumable |
| `/user:tdd` | Run a single TDD cycle manually — red-green-refactor, one test at a time |
| `/user:qa-plan` | Generate a human QA checklist from the active PRD and testplan |
| `/user:qa-report` | Record QA results as a datestamped evidence artefact — CI link, test output, per-TC pass/fail, approve gate verdict |
| `/user:check-pii` | Scan for PII — AFK scans codebase and docs, HITL reviews findings and confirms remediation |
| `/user:approve` | QA passed — archive PRD, seal session, close feature cycle |

### Session Management
| Command | What it does |
|---------|-------------|
| `/user:pickup [stream]` | Resume a stream of work exactly where it left off — reads the stream register, loads that stream's handoff and artifacts, presents exact next action |
| `/user:standup` | Summarise last session, confirm today's goals, surface blockers |
| `/user:handoff [stream]` | Compact the session into a handoff for one stream of work — writes `docs/handoffs/[stream].md`, updates the register, suggests next skills. `--close` retires a finished stream |
| `/user:debrief [stream]` | Close a partial session — update the stream handoff, sweep the register for stale or colliding streams, update kanban, write DEVLOG, reorder backlog |
| `/user:save-state [stream]` | Save state immediately — stream handoff → register → kanban.md → DEVLOG. Never asks a question. Use to pause or on context exhaustion |
| `/user:check-scope` | Flag scope creep and force a decision on each unplanned item |
| `/user:backlog-list` | Display global backlog grouped by priority |
| `/user:backlog-proj` | Display a project's backlog — select from known projects, grouped by priority |
| `/user:add-backlog-item` | Add an item to global or project backlog — grills lightly before writing |

### Code Quality
| Command | What it does |
|---------|-------------|
| `/user:scan-first` | Verify a ticket or task brief against live source before building or spawning agents — examples/counts/"this is open" are hypotheses until checked; classifies each item OPEN/GHOST/PARTIAL |
| `/user:write-article` | Write long-form content in a concrete voice — Confluence pages, README, stakeholder summaries, Go/No Go briefs, release notes |
| `/user:ai-first-engineering` | Operating principles for AI-assisted delivery — process shifts, architecture, review focus, testing standards |
| `/user:accessibility` | Design, implement, and audit WCAG 2.2 Level AA compliance — Web/iOS/Android, QA checklist, anti-patterns |
| `/user:diagnose` | Systematically debug a failing ticket — hypothesis before fix |
| `/user:review-diff` | Structured code review against ADRs, CONTEXT.md, and standards |
| `/user:fix-one-thing` | Fix one coding-standards violation as a single small-blast-radius commit with a drafted PR body; oversized violations go to /tech-debt; stops at push confirmation |
| `/user:critic` | Honest prioritised critique of a framework, PRD, plan, or design |
| `/user:lang-rules` | Install and activate language-specific coding rule sets for the current project |
| `/user:push-standards` | Extract codebase patterns into .claude/CODING-STANDARDS.md project-specific section |
| `/user:write-adr` | Create an Architecture Decision Record for a hard design decision |
| `/user:security-assessment` | Structured security audit — OWASP Top 10, AI threat model, optional tool scan (semgrep/bandit/trivy), gitignored report |
| `/user:check-rai` | Check AI work for responsible AI readiness against Australia's AI Ethics Principles plus the DTA policy (government) or the AI6 practices (industry), with agentic checks when agents are found. AFK screens scope and indicative risk, HITL reviews each gap; advisory only. `--review-sources` runs the quarterly source review, gated by CONFIRM |
| `/user:resolve-findings` | Mark a security finding resolved — records fix in the report and closes the kanban ticket |
| `/user:review-performance` | Performance audit — AI-led static analysis and optional tool scan (Lighthouse, bundle analyser), gitignored report |
| `/user:update-readme` | Propose README updates for new features, changed behaviour, version history |
| `/user:graphify` | Build or query a persistent knowledge graph for a codebase or mixed content |

### Knowledge Base
| Command | What it does |
|---------|-------------|
| `/user:ia` | Impact assessment — sharpen a proposed change, search all knowledge sources, produce a severity-tagged summary, change brief or PRD, and draft artefacts in an isolated IA folder |
| `/user:onboard-knowledge` | Guided company knowledge setup — style guide, acronyms, domain terms, and core systems in sequence |
| `/user:check-style` | Review any deliverable against the company style guide — CRITICAL/HIGH/LOW findings, pass/fail gate |
| `/user:knowledge-health` | Read-only diagnostic across all knowledge layers — coverage scorecard, stale files, Raw archive integrity, cross-reference conflicts, interesting connections |
| `/user:add-term` | Add a term to the company-level glossary — acronyms or domain concepts, lightweight quick-add |
| `/user:add-system` | Scaffold a new system folder in ~/.claude/knowledge/systems/ |
| `/user:teach` | Teach a subject across sessions — mission-grounded, ZPD-pitched HTML lessons with curated resources, spaced practice, and learning records under ~/.claude/knowledge/learning/ |
| `/user:add-project` | Scaffold a new project knowledge folder under ~/.claude/knowledge/projects/ with Raw/Wiki/Outputs tiers |
| `/user:setup-brain` | Scaffold or audit the three-tier second-brain model (global/company/project Raw+Wiki) — enforce per-project personal-or-company scope, establish the company pending-changes record |
| `/user:summarise-system` | Draft overview.md for a system from docs or description |
| `/user:update-context` | Flush session discoveries into CONTEXT.md and knowledge files |
| `/user:ingest` | Compile Raw/ items into Wiki articles, then archive each source under `Raw/_archive/YYYY-MM/` so the top of Raw/ stays an inbox — handles files in Raw/, uploaded files, and pasted text |
| `/user:publish` | Publish wiki articles to Confluence — pushes changed articles since last run or all with --all |
| `/user:setup-confluence` | Configure Confluence publishing — connection details, auth, and validation before writing config |
| `/user:review-resume` | Review a resume, CV or cover letter through its three readers (ATS parser, LLM screener, human recruiter), with optional job-ad gap analysis — per-item verdicts, no score, ranked fixes, then a revised version on approval that invents no facts |

### Metrics & Reporting
| Command | What it does |
|---------|-------------|
| `/user:token-report` | Program-level token usage report — by feature, sprint, PI, or calibration analysis |
| `/user:dashboard-tokens` | Generate a comprehensive project health dashboard — Token & Cost, Quality, Pipeline, Knowledge, Health sections |
| `/user:context-health` | Audit the token load profile of context files — sizes, growth flags, trimming recommendations |
| `/user:intent-layers` | Alias for `/context-health` — use if you think in terms of Tyler Brandt's Intent Layer pattern (directory-scoped AGENTS.md nodes) |
| `/user:review-fy` | Generate a financial year or mid-year review — delivered value, token spend, year-on-year comparison |

### PI & Release Management
| Command | What it does |
|---------|-------------|
| `/user:piplan` | Create or update a PI plan — releases, sprints, features, stakeholder view |
| `/user:end-pi` | Formally close a PI — delivery summary, retro, carry-forwards, stakeholder update, archive |
| `/user:sprintplan` | Display sprint timeline with tickets, deployments, buffers, and Go/No Go dates |
| `/user:go-nogo` | Prepare Go/No Go brief for a release — reads company config for cadence and freeze periods; human types GO or NO-GO |
| `/user:changelog` | Generate release notes from completed kanban tickets, DEVLOG entries, ADRs, and git log |
| `/user:deploy` | Deploy current project — staged or direct, runbook fallback, rollback validation |
| `/user:deploy-pi` | Deploy all PI projects in sequence — stops on failure, updates PI plan on full success |
| `/user:rollback` | Roll back current project — presents last good version, requires reason + ROLLBACK [version] |
| `/user:rollback-pi` | Roll back all PI projects in reverse order — one reason, per-project confirmation, stops on failure |
| `/user:standalone-release` | Deploy an urgent change outside the monthly cycle — lighter gate, still HITL |
| `/user:replan-sprint` | Inject unplanned work mid-sprint — absorb or swap, displaced tickets flagged in backlog |
| `/user:replan-pi` | Inject new project mid-PI — assesses remaining releases, Fixed Deadline risks, two-gate confirmation |
| `/user:incident` | Manage a production incident lifecycle — declare, investigate, resolve, post-mortem, stakeholder comms |

### Sprint Management
| Command | What it does |
|---------|-------------|
| `/user:start-sprint` | Open a new sprint — pull calendar dates, carry-in, capture goals and deadlines |
| `/user:end-sprint` | Close the sprint — AFK drafts from kanban, HITL finalises retro and carry-over |
| `/user:pir` | Post Implementation Review — did features achieve stated goals? Reads PRDs, collects outcomes, writes private PIR to company directory |

### Maintenance
| Command | What it does |
|---------|-------------|
| `/user:feature-flag` | Track feature flags from creation to removal — register, surface overdue flags, create cleanup tickets |
| `/user:tech-debt` | Track and manage technical debt — add entries, list by priority, resolve when addressed; /start-sprint surfaces High items |
| `/user:update-dependencies` | Update dependencies safely — patch/minor by default, --all for major bumps with per-package confirmation |

### Company Configuration
| Command | What it does |
|---------|-------------|
| `/user:add-company` | Set up a company-specific config — grills on sprint cadence, team locations, freeze periods, compliance, and AI policy |
| `/user:company-git` | Connect the company knowledge directory to a company-approved GitHub remote |
| `/user:sync-company` | Sync company knowledge directory with the team GitHub remote — pull, push, or selective |
| `/user:update-company` | Post-install maintenance — re-run grilling topics to update config (--reconfigure) or refresh bundled skills after a Forge upgrade (--update-skills) |
| `/user:add-tool` | Register a tool in the global or company tools registry — grills on category, usage, and anti-patterns |
| `/user:check-tools` | Verify which registered tools are installed — full matrix by category with company classifications |
| `/user:roap` | Grill out a Role on a Page — nine questions covering purpose, accountabilities, measures, activity allocation, development focus, and relationships; writes docs/roles/[role]-roap.md |

### Framework
| Command | What it does |
|---------|-------------|
| `/user:write-a-skill` | Create a new Forge, company, or standalone skill with correct structure and manifest entry |
| `/user:write-copilot-prompt` | Adapt a skill into one paste-ready Microsoft 365 Copilot Chat prompt, update one after its skill changed, or write a new one |
| `/user:assimilate` | Adapt an external idea into Forge — evaluates fit, adapts with Forge conventions, credits source |
| `/user:learn` | Capture a session pattern as a Forge instinct — checks duplicates, increments count, one behaviour question |
| `/user:evolve` | Review High confidence instincts — PROMOTE to skill, DEFER, or RETIRE. Never auto-promotes. |
| `/user:link-jira` | Link a Forge ID (IDEA-NNN or PROJ-NNN) to a Jira ticket, epic, or capability |
| `/user:lookup` | Find any entity by ID — IDEA-NNN, PROJ-NNN, TC-NNN, SEC-NNN, PERF-NNN, INC-NNN — returns summary and file path |
| `/user:init-forge` | Regenerate ~/.claude/CLAUDE.md and ~/.claude/AGENTS.md — run after config changes or Forge upgrade |
| `/user:update-forge` | Pull the latest Forge from GitHub and install updated skills, commands, and framework files |
| `/user:commands` | Show this reference |

---

**Tip:** Project-level commands use `/project:command-name` instead of `/user:command-name`.

> **Maintainer note:** Update this reference whenever a new skill is added to `global/.claude/skills/manifest.json`. Skills not listed here are not discoverable via `/commands`.

## Rules

- Print the reference exactly — never paraphrase, reorder, or summarise entries.
- Never invent commands — list only skills present in `manifest.json`.
- Keep this reference in sync with the manifest; a skill missing here is not discoverable via `/commands`.

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| A skill in `manifest.json` is missing from this reference | Surface the gap — it won't be discoverable; flag the reference for update rather than silently omitting it. |
| A listed command no longer exists in the manifest | Flag it as stale rather than printing a dead entry. |
| User asks what a specific command does | Answer from this reference — never fabricate behaviour for an unlisted command. |
| User asks about a project-level command | Note that project commands use `/project:` rather than `/user:`. |
