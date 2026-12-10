# Forge Changelog

Version history for the Forge framework. Update when bumping `forge_version` in `manifest.json`.

## Conventions

- Update this file whenever a skill is added, changed, or removed
- Update `~/.claude/forge-sequence.mmd` (installed single-file) and `docs/diagrams/framework-complete.mmd` + the relevant `docs/diagrams/phase-NN-*.mmd` file when the pipeline changes — new phases added, phase order changed, or major skills added to the lifecycle flow. Not required for every version bump — only when the diagram would be materially wrong without an update.
- Use `/write-a-skill` checklist item as the trigger — it now includes a `CHANGELOG.md` update step
- Version format: `MAJOR.MINOR.PATCH` — major for lifecycle changes, minor for new skills, patch for skill fixes

---

## v4.40.1 — 2026-12-11

**`/front-gate` 1.2.1: the brief's Problem Statement carries the four elements too.** A dry run of
1.2.0 showed the when, where and size answers reached only the Request Form, and the "Not known in
both the brief and the form" failure mode had nowhere to land in the brief. The brief now uses the
same four-item list as the form, worded the same. Copilot prompt updated to match.

---

## v4.40.0 — 2026-12-11

**`/front-gate` 1.2.0: fills in the receiving team's intake form as well as the Request Brief.**

- **New Request Form output** (`FORMATS.md`): the intake form's fields in order (Requesting
  Organisation, Brief Summary, Problem Statement, What do you need from this team?, Risk & Cost of
  doing nothing, Negative Impacts), each marked mandatory or optional, ready to paste. Built from the
  same answers as the brief; presented with it at review and saved in the same file.
- **Q1 probes the four problem-statement elements** the form requires: what is happening, when it
  started, where it happens and the size of the problem. Each missing one is a follow-up; an unknown
  is recorded "Not known", never estimated.
- **Q7 asks for a single sentence or title**, matching the form's Brief Summary field.
- **New optional Q8 — Requesting Organisation.** The form field is a dropdown whose options the skill
  does not know, so the business unit is recorded as given and never mapped to a guessed option.
- Copilot prompt `copilot/front-gate.md` updated to match.

---

## v4.39.0 — 2026-12-08

**`/write-brd-v2` 2.0.0: what the approver acts on up front, supporting registers in appendices,
each rule stated once.** The same feedback `/write-ord` 4.0.0 took, revised by a `/critic` pass.

- **Body, §1–§5:** executive summary, objectives and cost of failure, scope, design principles and
  constraints, and the approving GMs. The approvers stay in the body because they approve the
  decision §1 seeks.
- **Appendices C–G:** C Assumptions, D Dependencies, E Business owners and SMEs, F the pointer to the
  `-SR.md` file (replacing the one-line §8 and §9), G an identifier legend. **A and B are never
  written**, because the pack's BRD uses them for process scope and references, so a letter never
  means two things across BRD layouts. An empty appendix is skipped; the header's `Appendices` line
  lists those present.
- **Executive summary written last, citing and never copying:** new `Funded Against`, `Rests On` and
  `Open` labels name the funded `BO-N`, the assumptions it rests on and the `[TBD]`s blocking the
  decision, one line each. Current state is capped at two sentences.
- **Constraints:** one row per constraint found; empty categories named in one *No constraint found*
  line instead of a padded row each.
- **Skill text de-duplicated:** the `[TBD]` rule and the no-solution rule each have one home; the
  verification gate and failure modes name the rule rather than restating it. Completion criteria
  merged into the purpose statement and gate. Rules about business requirements, which v2 does not
  write, removed. Process steps now run in document order. Template guidance is never emitted, with
  gate checks for leaked guidance, empty appendices and legend coverage.
- **No RAID log:** the skill tells the user and offers `/raid`, rather than staging risks in the BRD.
- **Assumption and dependency tables follow `tables.md`** (2.0.1, separate commit): the skill had
  redefined both with different column names. Assumptions now use the standard schema as written;
  dependencies add one recorded extension, `Required For`.
- **`/review-brd-v2` 1.1.0 and `/write-stakeholder` 1.1.0** detect the layout and read 2.x or 1.x
  section numbers; a skipped 2.x appendix is an empty register, not a defect, and the new gate lines
  are not applicable to a 1.x BRD.

---

## v4.38.0 — 2026-12-08

**New skill: `/write-copilot-prompt`.** Forge now has one authoring skill per output shape.
`/write-a-skill` writes the multi-file `SKILL.md` folder an agent installs, and
`/write-copilot-prompt` writes one paste-ready prompt file for Microsoft 365 Copilot Chat.

- **`/write-copilot-prompt` 1.0.0 (standalone):** adapts a skill into a Copilot Chat prompt,
  updates a prompt after its skill changed, or starts a new one. In Forge, a new one goes through
  `/write-a-skill` first, because the build rejects a prompt whose skill does not ship. It checks
  that the skill converts and chooses between a hand-adapted prompt and a generated
  `-standalone.md` bundle. `PROMPT-FORMAT.md` holds the skeleton, the capability translation
  table and the size rules taken from the existing prompts. The draft is shown for an explicit
  yes before the file is written and registered.
- **`/write-a-skill` 1.9.0:** routes single-file work to `/write-copilot-prompt`. A new *After
  Writing Files* step and checklist item say that a change to a skill with a prompt in
  `global/.claude/copilot/` is not done until the prompt matches. The Codex-native override
  carries the same routing, and its review hash is updated.
- **`/commands` 1.0.4** lists the new skill. `copilot/README.md` lists both authoring skills as
  not converted.

## v4.37.1 — 2026-12-08

**The first `/check-rai` quarterly source review.** Run with `--review-sources` and applied on
`CONFIRM`. All 8 sources were fetched with the `curl` fallback.

- **`/check-rai` 1.0.1:**
  - **S1:** the AI Ethics Principles moved to `industry.gov.au/publications/australias-ai-ethics-principles`. Content unchanged.
  - **S4:** the technical standard's date is now confirmed: last updated 22 Aug 2025, 42 statements.
  - **S5:** the agentic addendum's 8 statements are confirmed. It stays unverified because the page shows no date.
  - **S3:** the DTA impact assessment tool's 8 inherent risk categories (3.1 to 3.8) and its 5×5 likelihood × consequence matrix were read from its Word template and added. Under the `aps` profile, the screen now rates those categories, in place of the 8 principles.
  - **S8:** the fact now says only what the official page supports: build on existing law, and establish an AI Safety Institute. The claim that mandatory guardrails were dropped came from secondary reporting, so it was cut.
  - **New sources:** S9, the National AI Centre's *Be clear about AI-generated content* (22 Apr 2026), now cited by checks P6 and I4. S10, *AI and Australian law*, for legal context.
  - **Review dates:** the review fell on the day of the initial research, so the dates stay as they were: next review 2027-03-08.

---

## v4.37.0 — 2026-12-08

**`/write-ord` 4.0.0: the most relevant information up front, supporting material in appendices,
nothing said twice.** From user feedback and a `/critic` pass.

- **Body, §1–§7:** executive summary, objective, problem (opening with the business context),
  scope, operational actors, objectives and the requirement register. §2.3 is now the target
  operational state; the actor register moves from §4.4 to §5; §6 and §7 keep their numbers, so
  §7.x.y still equals pack §3.x.y.
- **Appendices A–N, lettered to match the pack where it has one:** A Traceability, B Assumptions,
  C Referred requirements, dependencies and related initiatives, D Conformance, E Testable
  acceptance criteria, then F Decisions, risks and issues, G Business rules, H Reporting, I Impact
  register, J Interface detail, K Service level summary, L Related documents, M Glossary, N Change history.
- **Empty appendices are skipped**, not stubbed. Letters never close up; the header's new
  `Appendices` line lists those present. Conformance is skipped until the design response is issued.
- **Entry position removed from the ORD.** The E1–E9 input check stays in the Phase 1 gate summary;
  no handoff item assesses it in the document.
- **Glossary:** M.1 core terms and acronyms (KPP, SOAP, RAID, MoSCoW, document tier, …), M.2 the
  status definitions, M.3 identifiers and placeholders, M.4 document terms — only the entries used.
  M.1 and M.3 come from `tables.md`, which gains § *Core terms* and RAID rows in § *ID Namespaces*.
- **No repetition:** Document Control removed (Appendix N is the only version record); conformance
  cites `ORD#` instead of copying the tolerance; acceptance criteria live only in Appendix E, with
  traceability's `Proposed AC` citing `SCN-NNN`; §7.13 becomes Appendix K, written only where a
  consumer needs it; the tier is stated once, in the header.
- **Template guidance is never copied into the ORD.** Only headings, header fields, table headers
  and *View of* / *Declaration* notes are emitted; the self-check looks for leaked guidance, empty
  appendices, repeated content and glossary gaps.
- **Risks and issues are staged for the RAID log** under `[R-TBD-N]` / `[I-TBD-N]` in
  `/raid`-compatible columns (new `tables.md` § *Risk and issue*), then reduced to a citation once
  logged. The executive summary names every open decision, high risk, open issue and assumed KPP.
- **Marker line** is now `write-ord 4.x`; the pack section map carries a 3.x column and a note on
  reading skipped appendices.
- **Downstream:** `/write-ac`, `/testplan` and `/write-reqs` read traceability at Appendix A and
  conformance at Appendix D — the same letters as a 2.x ORD — with §11 / §17 for a 3.x ORD, and an
  absent Appendix D as pending. `/review-ord` reads skipped appendices as absences, not defects.
- **Test-run fixes** (from a full run on a sample transcript): stale F.2/F.3 references in
  `tables.md` and the skill's failure modes; `reporting.md` now places acceptance criteria in
  Appendix E; `tables.md` § *Core terms* gains `AC`, and § *ID Namespaces* keeps its `Owns` cells
  reader-facing because M.3 copies them verbatim; M.3 no longer repeats the `[TBD]` entry from M.1.
- **Three gaps found by `/review-ord` on the test ORD, closed in `/write-ord`:**
  - **Every `[TBD]` names an owner and a date**, as `[TBD — … · owner: … · by yyyy-mm-dd]`, or reads
    `Unowned — open` where the gate left it unowned. The Phase 1 summary lists open items without
    one, and the self-check rejects a bare `[TBD]`, which the handoff gate reads as an absence.
  - **No BRD means orphan scope.** Appendix A's `Orphan?` reads `Yes — no BRD` (or `Yes — no BRD
    objective`), the explicit flag OH-7 accepts; `No` with an empty `BO` failed it.
  - **Proposed criteria carry their provenance.** Each Appendix E row proposed as an acceptance
    criterion is in final form and ends with `[ORD-NNN · vN.N · Status · owner · confirm by]`, and a
    KPP's states its threshold and objective (OH-12, pack §6.2). `tables.md` § *Scenario* records the
    tag; `/write-ac` carries it verbatim into the AC.
- **Gate reports name what each item asks** (`/review-ord` 2.5.2, `/review-brd` 2.4.3,
  `/review-brd-v2` 1.0.1). The shared verdict table in `GATE-PROTOCOL.md` gains an `Item` column: a
  short plain label for each OH or BH item, written at review time from the pack's definition, so a
  reader who does not know the pack can tell what passed or failed. The label orients; the verdict
  is still judged against the pack's full text. Both Copilot review prompts carry the same column.
- Frontmatter version corrected to match `manifest.json` (it read 3.0.6 against 3.1.0).

---

## v4.36.0 — 2026-12-08

**Safe values for mock data, as an on-demand standard.** IDEA-009 (`/mock-data`) journey steps 1–2.
Research with primary-source checks is in `docs/research/pii-safe-mock-data.md`.

- **`standards/mock-data/safe-values.md` (new, on demand):** reserved values by type — RFC 2606
  emails and domains, RFC 5737 / 3849 / 9637 IP ranges, ACMA Australian phone numbers (moved from
  the rule), NANPA `555-01xx`, Stripe test cards — and synthetic patterns that fail validation for
  types with no reservation (TFN, ABN, ACN, Medicare, licence, passport, BSB). Adds a selection
  order (reserved → named sandbox → synthetic pattern → ask), faker overrides for Python Faker and
  faker-js `en_AU`, and the finding that the ABR's own example ABN is the ATO's live ABN. UK Ofcom
  ranges are marked unverified.
- **`rules/common/mock-contact-data.md` → `rules/common/mock-data.md`:** shrunk from the full phone
  table to a pointer, a four-line quick reference and the "never" rules, covering all identity
  types rather than phones only. Lower per-session token load.
- **`/check-pii` 2.1.2:** remediation examples point to the standard and add a line for incidental
  identifiers (TFN, ABN, ACN, Medicare, card numbers).
- **`skill-health/STANDARDS.md`:** registers the standard and the rule.

---

## v4.35.1 — 2026-12-08

**The builds now check the citations inside the rules and standards they ship, not only inside
skills.** `rules/common/mock-data.md` cited `~/.claude/standards/mock-data/safe-values.md` before
the `mock-data` pack was shipped, and both builds passed it.

- **Standalone build:** the dangling-reference scan also covers `dist/forge-standalone/rules/` and
  `standards/`. A rule or standard that cites a `~/.claude/{rules,standards,skills}/`, `rules/` or
  `standards/` path absent from the distribution fails the build and is listed in the build report.
  A pack a rule cites needs its own `$PackRoots` entry.
- **Codex build:** a rule or standard citing `~/.claude/rules/` or `~/.claude/standards/` adapted to
  `~/.codex/forge/...`, which nothing creates. In `references/coding-guidance/` and
  `references/standards/` those paths now point at the plugin's `references/coding-guidance/` and
  `references/standards/`, and each one must resolve or the build fails. Bundled copies inside a
  skill's `standards/` folder are unchanged.
- No generated output changes on this release beyond the version stamp: nothing shipped today
  carries such a citation.

---

## v4.35.0 — 2026-12-08

**A responsible AI readiness check, built on the Australian Government's AI standards.** Forge had
`rules/common/ai-use.md` for how staff use AI tools. It had nothing for work that builds AI into a
product, and `/idea-ai` names no Responsible AI gate. The research is in
`docs/research/responsible-ai-check.md`.

- **`/check-rai` 1.0.0 (new, standalone):** checks documents, a codebase or a use case described in
  chat.
  - **The spine:** the 8 AI Ethics Principles.
  - **Profiles:** `aps` (the DTA *Policy for the responsible use of AI in government* v2.1) or
    `industry` (the default: the NAIC's *Guidance for AI Adoption*, 6 practices), plus an
    `agentic` overlay drawn from the DTA's agentic AI addendum.
  - **Screening:** it screens each use case against the policy's in-scope criteria and gives an
    *indicative* inherent-risk tier, where the highest rating wins and uncertainty rounds up. It then
    routes to the instrument that decides.
  - **Output:** the living report `docs/rai-report.md`, with a HITL decision on every gap.
  - **Advisory only:** it never describes work as compliant or approved, and never presents itself as
    the DTA AI impact assessment.
  - **Sources:** one register, `SOURCES.md`, with `last_reviewed` and `next_review` dates. Every
    check cites a source ID from it.
- **Quarterly source review:** every `/check-rai` run carries a banner once `next_review` has passed.
  `/check-rai --review-sources` re-fetches each source, falling back to `curl` when the web fetch
  tool fails, and compares versions and the facts the checks rely on. A failed fetch counts as
  unverified, never as unchanged. It writes nothing without `CONFIRM`, and it offers a scheduled
  quarterly reminder.
- **`/standup` 1.0.4:** flags the responsible AI sources as overdue when `check-rai/SOURCES.md` has
  passed its `next_review` date.

---

## v4.34.0 — 2026-12-08

**A mock contact data baseline, adapted from ACMA's reserved numbers for creative works.** The
Australian Communications and Media Authority reserves phone numbers for use in TV, film and other
fiction; they belong to no person or business. Forge had guidance for fake emails and names in
`/check-pii`, but nothing for phone numbers, so mock data and faker output could carry live
Australian numbers.

- **`rules/common/mock-contact-data.md` (new, always loaded):** the reserved geographic ranges
  (`(02|03|07|08) 5550 xxxx` and `7010 xxxx`), the 30 reserved `0491` mobiles, and the reserved
  1800 and 1300 numbers. It says where they apply (UI mock data, `/prototype`, fixtures, seed data,
  demos), gives failure modes (more than 30 mobiles, other locales, real SMS or OTP delivery) and
  "never" rules (never invent a number, never ship faker's default phone output). Credited to ACMA.
  The page's scam and number-privacy links are not adopted.
- **`/check-pii` 2.1.1:** adds a remediation example for incidental Australian phone numbers,
  pointing at the reserved set.

---

## v4.33.2 — 2026-11-06

**Copilot Chat prompt for `/front-gate`.** `copilot/front-gate.md` is a single paste-ready file
for Microsoft 365 Copilot Chat. It carries the standalone intake and the Request Brief format,
so it needs no other file. The brief comes back as markdown with a suggested filename, since
Copilot can't save files. The Copilot README lists it and starts the planning chain with it.

---

## v4.33.1 — 2026-11-06

**`/front-gate` 1.1.0 now ships standalone.** People outside Forge can run the stakeholder intake
and get a plain-language Request Brief, without company config or a system knowledge base.

- The standalone build drops the system knowledge search, the company context and gate-check
  article check, the ⚠️ constraint check during grilling, and the Company Context Notes section.
  Forge behaviour is unchanged.
- In both builds the brief still lists each system the requestor named. Constraints it can't
  confirm are marked "Not verified" so the receiving team checks them. Constraints come only from
  the requestor, or from the knowledge base in Forge. Nothing is inferred.

---

## v4.33.0 — 2026-11-05

**New skills: `/write-brd-v2`, `/write-stakeholder` and `/review-brd-v2`.** A lean, two-file BRD
path and its review. It sits beside `/write-brd` and `/review-brd`.

- **`/write-brd-v2` 1.0.0 (standalone):** writes a concise BRD whose job is to secure alignment
  and funding: current state, problem, need and outcome, then a decision sought. It grills one
  question at a time and checks in after 5–7 exchanges. Objectives are `BO-N` with a baseline,
  target and `By` date, atomic, never inverse pairs, and sorted by date. A cost-of-failure table
  supports BH-4. Constraints are asked against six categories, separate from `DP-N` design
  principles. Assumptions use Unvalidated / Validated / Falsified, and dependencies use Open / Met /
  At risk. `[TBD]` carries `@owner` and a date. §8 and §9 point to the separate `-SR.md` file
  that `/write-stakeholder` writes.
- **`/write-stakeholder` 1.0.0 (standalone):** writes `docs/brd/[change-name]-SR.md` beside the
  BRD, which it reads and never edits. The file carries the BRD's Doc ID in `brd` and holds system-neutral stakeholder
  requirements in a declarative blueprint, with modals banned and the paper process test applied.
  Rows sit under capability and process-step headings, with `SR-[DOMAIN]-[PROCESS]-NNN` IDs, MoSCoW
  priority, versioned anchors and baseline appendix tables. It keeps a routing register and
  writes traceability in both directions.
- **`/review-brd` 2.4.2:** reads a companion `-SR.md` file as part of the BRD for BH-9, BH-10 and
  BD-1 – BD-10, matched by the BRD pointer or the file's `brd` field. A pointer to a missing file
  leaves BH-9 and BH-10 *Absent*, and a `brd` field naming another Doc ID stops the review.
  `copilot/review-brd.md` is updated to match.
- **`/review-brd-v2` 1.0.0 (standalone):** detects the stage — no BRD, BRD only, or BRD plus
  `-SR.md` — and answers that stage's question: is the BRD ready for `/write-stakeholder`, or are
  both files ready for ORD development? It runs each file's authoring verification gate, eight
  cross-document checks (X-1 – X-8, including staleness via the SR file's new `brd_version` field), and
  `/review-brd`'s gate, business definition, projection and path steps through a v2 section map.
  It restates no criterion, and it does not treat v2's lean layout as a defect. At Stage 1, BH-9 and BH-10
  are not assessed and no ORD outcome is derived.
- **Known deviation, pending an ADR:** the `SR-` and `DP-` prefixes are not yet in the `tables.md`
  ID namespaces, and `SR-` encodes a theme. `/write-reqs`, `/write-prd` and `/write-ord` read
  `BR-N` provenance and do not yet recognise `SR-`.

---

## v4.32.0 — 2026-11-04

**New skill: `/mermaid`.**

- **`/mermaid` 1.0.0 (standalone):** builds a Mermaid diagram from the conversation or from
  files the user provides. It offers a choice first: a light grill that asks only what the
  diagram needs (actors, steps, states, branches), or drawing straight away. It picks the type
  by the shape of the context: `sequenceDiagram` for system interactions, `flowchart LR` for
  current-to-target journeys, `flowchart TD` for decisions, `stateDiagram-v2` for lifecycles.
  It confirms the diagram inline, then always saves `[subject]-[type].mmd` and asks before
  overwriting. Gaps are labelled `[unconfirmed]` rather than invented. Skeletons and syntax
  rules are in `mermaid/TEMPLATES.md`, adapted from the `/idea` diagrams.

---

## v4.31.1 — 2026-11-04

**`/write-system-prompt` for Copilot Chat, and a Codex-copy fix.**

- **`/write-system-prompt` 1.0.1:**
  - **Fixed:** the Codex build rewrote every "Claude" to "Codex". The Codex copy said "Anthropic
    Codex" and listed the `claude` target as a second `codex`. Product mentions are now fenced
    with `no-adapt`, and the description names "the Anthropic API".
  - **New Copilot Chat prompt:** `copilot/write-system-prompt.md` is a single-file version,
    about 15k characters, that fits one message and Agent Builder's 20,000-character limit. In
    Copilot it reports character counts as estimates unless it can run code. It is added to the
    `copilot/README.md` index.

---

## v4.31.0 — 2026-11-04

**New skill: `/write-system-prompt`.** Writes the persistent system prompt that defines an AI
agent, for any of eight targets across four vendors.

- **`/write-system-prompt` 1.0.0** (standalone):
  - **One spec, many renders.** Fills a 14-slot platform-neutral agent spec from a document,
    an existing prompt, or an interview. It stops if Purpose or End state is missing, and puts
    every gap to the user before rendering.
  - **Eight targets:** `claude`, `openai`, `codex`, `m365`, `copilot-studio`, `github-copilot`,
    `servicenow-agent` and `servicenow-skill`. Each render follows that platform's format,
    skeleton, emphasis rules and field split.
  - **Measured limits.** Characters are counted with a tool, with 10% headroom under each cap.
    Copilot Studio's standard-harness limit is unverified, so renders stay under 5,000 characters.
  - **14 lint checks,** covering contradictions, shouted emphasis, routing overlap, directives
    in knowledge files, cache-breaking prefixes and data hygiene. **A 5–10 case test set** is
    written so the prompt can be re-checked after a model change.
  - `PLATFORMS.md` holds the per-platform rules, dated 2026-11-04 with sources. The skill
    warns when that date is more than 90 days old. Research is in
    `docs/research/agent-system-prompts-cross-platform.md`.

---

## v4.30.0 — 2026-11-02

**New skill: `/review-resume`.** Reviews an existing resume, CV or cover letter and, once the user
approves the findings, writes an improved version.

- **`/review-resume` 1.0.0** (standalone):
  - **Three readers.** Assesses the document separately as the ATS parser reads it (text layer,
    reading order, headings, dates, hidden text), as an LLM screener reads it, and as the human
    recruiter reads it, with per-item verdicts (P-, M-, H- and C-items) and no match score.
  - **Summary test.** Writes the summary an LLM screener would produce from the document as it
    stands, and reruns it on the revision so the before and after can be compared.
  - **Optional job-ad gap analysis.** Each requirement in the ad is marked Evidenced, Listed or Missing.
  - **Market conventions.** Covers Australia, UK/NZ, US/Canada, academic CVs, and selection
    criteria in STAR form.
  - **Invents nothing.** Missing metrics become `[add: …]` placeholders. Hidden text and keyword
    stuffing are flagged, never added. Unsourced screening statistics are never cited.
  - `REFERENCE.md` holds the criteria and an evidence base with sources and the research date.

---

## v4.29.0 — 2026-10-28

**`/write-agent-brief` briefs from a conversation.** Until now the skill needed a PRD, ticket or
requirement rows. It now also takes this session, or pasted notes or a transcript, as the source,
for work that has been talked through but never written down.

- **`/write-agent-brief` 1.1.0:**
  - **Provenance tags.** Each item is tagged Stated, Accepted, Proposed or Inferred. Only what the
    user said or plainly agreed fills a slot. An assistant suggestion the user moved past becomes a
    `GAP`, so the brief cannot launder the assistant's own ideas into requirements.
  - **Reversals.** The later decision fills the slot, and the earlier/later pair goes to the user in
    the first gap round.
  - **One Goal and Done round.** A conversation source missing either is asked once, with a
    recommended answer drawn from the conversation, instead of stopping outright. It still stops and
    recommends `/grill-me` if either stays open or more than half the slots are `GAP`. A document
    source keeps the hard stop.
  - **Decisions carried inline.** The Source slot holds the agreed decisions as numbered
    statements, because the agent never sees the conversation.
  - A line-by-line data check on conversation sources, and the boundary with `/handoff` stated.
- **Copilot prompt** updated to match.

## v4.28.0 — 2026-10-28

**New skill: `/write-agent-brief`.** Turns an existing PRD, ticket or requirement set into a brief
that an AI agent acts on cold. Forge had rules for requirements *about* an AI system (`ai.md`) and
for AI *writing* the code (`ai-first-engineering`), but nothing for requirements handed *to* an AI.
Grounded in the workspace research `docs/research/prompting-llms-with-requirements.md`, drawn from
Anthropic, OpenAI, Google and Microsoft prompting guidance and the GitHub Spec Kit and AWS Kiro
spec workflows.

- **`/write-agent-brief` 1.0.0** (standalone, self-contained with the requirements pack):
  - Four phases: Read [AFK], Gap Gate [HITL], Write [AFK], Hand-over [HITL].
  - Nine slots: goal, done, source, acceptance criteria, constraints, scope, verify, ask before
    acting, report. A missing goal or definition of done stops the run and recommends `/grill-me`.
  - Every gap goes to the user rather than being filled from inference. Gaps left open travel into
    the brief under *Ask before acting*.
  - Two targets: a repo agent (points to files by path) and a chat assistant (source excerpts first,
    built on Microsoft's goal / context / source / expectations prompt).
  - Eleven cold-reader checks, including no contradictions, reasons on every constraint, positive
    framing and no shouted emphasis. Criteria follow `language.md`; EARS is optional.
  - Never launches or messages an agent itself.
- **Copilot prompt** `copilot/write-agent-brief.md`, and a generated single-file bundle.
- Named verb-first per ADR-0002. `agent-brief` was considered and rejected as an action named like a state.

---

## v4.27.2 — 2026-10-26

**No public skill names PI planning or the PI release scheme.** Program Increment planning is one
delivery framework's ceremony, and the standalone skills are published for people outside it. Where a public skill named it
as a milestone, it now names the **target date**.

- **`/write-prd` 2.9.1:** story points size the work against a target date, and the stakeholder
  label and the document `Priority:` field refer to target-date planning.
- **`/token-report` 1.0.2:** "before setting a target date" replaces "before PI planning".
- **`/raid` 1.0.1:** the `PI-N` and `GONOGO-PI-N-RN` source prefixes are Forge's own release
  workflow, so they are fenced `forge-only` rather than renamed. Forge keeps them; the standalone
  build drops them.
- **`/review-brd` 2.4.1, `/review-ord` 2.5.1, `/write-brd` 1.4.6:** extracts regenerated against
  requirements pack v1.19, which renamed the §4.7.5 milestone *Target date / release scoping*.
- **Copilot `review-brd` prompt:** the sufficient-tier line reads *target date (release scoping) C*.
- **Forge's PI release scheme is out of the public skills.** Public skills use neutral terms; Forge keeps
  the PI detail behind `forge-only` fences, so its own skills read as before.
  - **Release IDs:** `PI-N-RN` becomes `[release ID]` in `/testplan`, `/build`, `/standup` and
    `/rollback`. `/changelog`'s example is `2026-R2`, and "PI plan" becomes "release plan" in
    `/changelog`, `/pickup` and `/add-backlog-item`.
  - **The PI as an aggregation level** becomes a **planning period** in `/token-report` and its token
    recording guide, and in `/write-article`'s summaries. Forge notes a planning period is a PI.
  - **Fenced, not renamed, where Forge relies on the value:** the `PI:` header fields in `/approve`,
    `/token-report` and `/write-prd`, `/debrief`'s *PI Management* session type, the `~/.claude/pi/`
    paths, and `/rollback`'s *PI Plan Update* section.
  - **Copilot prompts:** `raid` drops the two PI prefixes, `write-prd` drops its `PI:` field, and
    `changelog` uses `2026-R2` as its example.
  - **Codex:** `token-report`'s hand-maintained override takes the same wording and keeps its PI field
    unfenced, because Codex is a full install. Its review hash is updated.
  - Patch versions: `changelog`, `standup`, `pickup`, `approve`, `testplan`, `build`, `rollback`,
    `add-backlog-item`, `write-article` and `debrief`.
- Skills that do not ship publicly (`standalone-release`, `knowledge-health`, `create-project`) are
  unchanged.

---

## v4.27.1 — 2026-10-26

**The Microsoft 365 Copilot `review-brd` prompt carries the readiness projection.** 4.27.0 left it
out to stay under Agent Builder's 20,000-character limit, so Copilot users got the gate and business
definition but no BRD readiness rating, lead-time matrix or path to readiness.

- **Added to the prompt:** the four BRD readiness ratings, including *Contested*; size bands;
  resourcing status; the baseline and contested lead-time tables at 100–30% allocation; the
  modifiers; the tier bands and `†`; the confidence rule; sufficient tiers by milestone; and a
  projection block and RAID drafts in the report. Every lead-time cell was checked against the
  pack's v1.18 tables.
- **The 20,000-character limit no longer constrains the Copilot prompts.** A prompt carries what its
  skill needs to run. One over the limit is pasted into Copilot Chat rather than loaded into Agent
  Builder. `review-brd` is now 24,371 characters, beside `review-ord` (23k) and `write-prd` (21k),
  and the prompts' README says so.

---

## v4.27.0 — 2026-10-26

**The requirements reviews carry pack v1.18: resourcing, missing SMEs, design support and the path to
readiness.** Numbered 4.27.0 so it sits above the two open releases from the same base, 4.25.1 and
4.26.0, whichever order they merge in.

- **`/review-brd` 2.4.0:**
  - Step 6 reads the **resourcing status**. A *Contended* allocation is read beside the next
    allocation down, with S7. An *Unallocated* BRD, including one endorsed on a resourcing
    condition, gets the lead time from allocation and the lowest allocation that meets the date,
    instead of "the projection cannot be made".
  - A department with **No SME nominated** is recorded at BH-5 by the `[TBD]` rule, counted toward
    size, and leaves the upper bound open where its demand is on the critical path.
  - New **Step 7, the path to readiness**: findings become activities stated as obtaining something,
    with owner, date and what each moves, grouped before assignment, inside the ORD window and before
    the SOAP; alternatives priced; stopping at the sufficient tier. The RAID drafts are its rows.
  - A *Conditionally endorsed* BRD's content conditions are unresolved decisions. A resourcing
    condition never makes the BRD *Contested*.
- **`GATE-PROTOCOL.md`:** the projection section carries the resourcing line, and a BRD-only *Path
  to readiness* section replaces recommended actions for BRD reviews.
- **`/review-ord` 2.5.0:** verdicts **OH-16**, design support per business unit, read from the ORD's
  header and never inferred from an approver. Sixteen items throughout. Its command stub also named
  the supporting items as OH-8 to OH-13, two items out of date before this release; it now reads
  OH-8 to OH-16.
- **`/write-ord` 3.1.0:** the template header gains `Design support`, one entry per business unit,
  read from the BRD's §6, with `[TBD]` and the unit's approving GM where nobody is committed. Never
  filled from an approver or an actor row.
- **`/write-brd` 1.4.5:** standard extract regenerated against pack v1.18.
- **`tools/build-review-criteria.py`:** the review-brd extract also carries the BRD standard's
  *Document control and the Doc ID*, where conditional endorsement is recorded.
- **Copilot prompts:** both pinned to pack v1.18. `review-ord` gains OH-16. `review-brd` gains *No SME
  nominated*, conditional endorsement and a path-to-readiness section in its report, and was
  tightened elsewhere to stay inside Agent Builder's limit — 19,832 characters.

---

## v4.26.0 — 2026-10-26

**`/add-company` sets up the lead-time calendar that `/review-brd` reads.** `/review-brd` 2.3.0
counts a readiness projection's business days on the calendar named by `lead_time_team`. Until
now only a hand-edited `config.md` could name one, so a new company asked for holidays each run.

- **`/add-company` 2.3.0:**
  - Topic 2 asks which team's calendar lead-time projections count against (Q2.4), and whether the
    user holds that team's holidays from the jurisdiction's official published calendar (Q2.5).
  - The config template gains `lead_time_team` and a team `holidays:` key, both left commented out
    unless a calendar is written.
  - A new *Holiday calendar file* section writes `calendars/[country]-[region]-public-holidays.md`
    from the dates the user supplies. It records the source and retrieved date, puts weekday
    holidays in a table, lists weekend holidays separately and marks provisional dates.
  - Forge never fetches, looks up or recalls a holiday date. With no calendar yet, the keys are
    left out and `/review-brd` falls back to asking. New failure-mode rows and rules cover this.

---

## v4.25.1 — 2026-10-26

**A standalone skill installed on its own keeps the files it cites from a sibling skill.** Two
shipped skills linked into another skill's folder, which resolves in a full install and in no
single-skill one. Source keeps one copy of each shared file; the standalone build now copies it
beside the citing skill and repoints the link.

- **`/review-ord` 2.4.3:** the standalone `review-ord/` ships its own `GATE-PROTOCOL.md`, copied from
  `review-brd/`. `/review-brd` already owns the file and is unchanged.
- **`/grill-with-docs` 2.2.2:** the standalone `grill-with-docs/` ships its own `FRONTIER.md`, copied
  from `grill-me/`.
- **`build-forge-standalone.ps1`:** a `$SiblingCopies` table declares each shared file. `-Strict`
  now fails on any shipped skill linking to a file in another skill's folder — a link to that
  skill's `SKILL.md` names the skill and is allowed. The build report counts these links.
- The Codex plugin installs every skill together, so its `../` links resolve and it is unchanged.
  The Copilot prompts for `/review-brd` and `/review-ord` are hand-adapted and already carry the
  protocol inline.

---

## v4.25.0 — 2026-10-26

**`/review-brd` asks three questions and projects the ORD's lead time.** Requirements pack v1.17 added
business definition readiness beside the BRD handoff gate, and a readiness projection that turns a
BRD's condition into a lead time, tier and confidence. This release carries both into the skills.

- **`/review-brd` 2.3.0:**
  - Steps 4–6 are new: assess business definition readiness (BD-1 – BD-10, with the two-reader test
    and four outcomes), list each acceptance criterion that is *not safely derivable*, and project
    the lead time, tier and confidence. The gate outcome is derived exactly as before, and the new
    questions never change it.
  - The projection never assumes full allocation, and never recalls a holiday date. It counts
    business days on the calendar named by `lead_time_team` in the active company's `config.md`,
    and asks for the holidays where none is held. At Low confidence it drafts RAID entries and never
    raises them.
  - The refusal outcome is renamed *Not yet ready for ORD development*, as the pack renamed it, and
    recommendations are stated as *Recommended:* or *Consider:*.
- **`GATE-PROTOCOL.md`:** BRD-only report sections for business definition, acceptance
  derivability, the projection and recommended actions. The three rule-level traceability scans
  join the checks. *Refusal and authority* becomes *Not yet ready, and authority*.
- **`/review-ord` 2.4.2:** cites the renamed protocol section. Its criteria extract is regenerated
  against pack v1.17; its gate is unchanged.
- **`/write-ac` 1.7.0:** a requirement that fails the two-reader test is set aside as *Not safely
  derivable*, with the decision required, its owner and a proving scenario, instead of being turned
  into a criterion. The AC document gains that section, and a record already made upstream is
  carried rather than re-derived.
- **`/write-brd` 1.4.4:** its standard extract is regenerated against pack v1.17, which adds the
  stakeholder `Engagement` column, the department prompt list and Appendix A's `Impact basis`.
- **`tools/build-review-criteria.py`:** the `/review-brd` extract now also carries the department
  list, the worked business definition assessment, and the ORD Intake Standard's §3.2, §4.1 – §4.3
  and §4.7, which the projection reads its figures from. It also rewrites the pack's wiki anchor
  links (`[text](#brd)`), which resolve only in the pack's wiki build, as plain text naming the page
  — "BRD-2026-041 (BRD standard)", "ORD Intake and Maturity Standard §4.1" — so no shipped extract
  carries a dead link. An anchor it does not recognise fails the build.
- **Microsoft 365 Copilot prompt `review-brd.md`:** pinned to pack v1.17, with a condensed business
  definition check and the *Not safely derivable* record. The projection is not available in
  Copilot, because it needs the lead-time tables; the prompt says so. It is 19,928 characters,
  inside Agent Builder's 20,000 limit with little to spare.

---

## v4.24.0 — 2026-10-09

**Microsoft 365 Copilot prompts ship with the standalone skills.** Copilot Chat cannot install a
skill, read a repository or run a command, so a skill is used there by pasting its text. 40 shipped
skills now have a prompt written for that, in `global/.claude/copilot/`.

- **Source:** one hand-adapted prompt per skill, plus a `README.md` index. Each prompt states what
  Copilot cannot do, keeps every human gate as a typed keyword, puts its load-bearing rules at the
  top and a *Never* list at the end, and adds a rule against pasting personal or customer data.
  `write-prd`, `review-brd` and `review-ord` condense their standards and gate criteria. All 40 fit
  in one message. Only `review-ord` (23k characters) and `write-prd` (21k) exceed Agent Builder's
  20,000-character skill limit.
- **Not converted:** 25 skills need a repo, terminal, git or the agent's own state. The index lists
  each one with its reason. `write-ord`, `write-brd`, `write-ac`, `write-reqs` and
  `review-language` are covered by their `<skill>-standalone.md` bundles instead.
- **Bundles moved:** every `<skill>-standalone.md` single-file bundle now builds into
  `dist/forge-standalone/copilot/` instead of its skill folder, so all chat material sits in one
  place. `install.sh` no longer needs to delete it from installed skills, and that step is gone.
- **Build:** `build-forge-standalone.ps1` copies the prompts to `dist/forge-standalone/copilot/`
  verbatim and adds a *Microsoft 365 Copilot* section to the generated README. It fails if a prompt
  names a skill that does not ship, or if the index is missing.
- **Maintenance:** the prompts are not generated from the skills. A skill change reaches its prompt
  only when the prompt is edited too.

---

## v4.23.2 — 2026-10-09

**`RESERVED-NAMES.md` refreshed against Claude Code 2.1.293.** The list was 48 days old, recorded no
version, and 30 of its 44 slash commands were `Recalled` from model knowledge.

- **`/write-a-skill` 1.8.2:**
  - The stamp is now dated 2026-10-09 and records **2.1.293**, the first version the list has ever
    recorded. It was read from the binary this session ran on, because `claude` was not on `PATH`.
  - The source is the vendor command reference (119 rows, 17 aliases) plus the session's
    available-skills listing. The list grows from 61 names to 138: 26 bundled skills and 112
    commands, aliases and workflows. 79 names are new, including every alias. A skill named like
    an alias is shadowed just as one named like the command.
  - Every `Recalled` command is now confirmed by the reference. `todos` is not in it, so it moves
    to *Withdrawn*, the file's first entry there.
  - *At Risk* adds `onboard`, because the vendor now ships `/team-onboarding`. The note on
    `research` now names `/deep-research`.
- **Codex:** the Codex plugin's own copy of `RESERVED-NAMES.md`, which the build does not
  regenerate, is updated from the refreshed source. It had kept the August list.
- **Collision check:** none of the 116 Forge skills or 117 command stubs matches a reserved name.
- **Found on the way:** Claude Code before 2.1.280 moved skill folders listed in a
  `~/.claude/skills/manifest.json` into `~/.claude/skills/.trash/`. Forge keeps its manifest at
  exactly that path. No trash folder exists, so no Forge install has been hit, and 2.1.293 no
  longer does this.

---

## v4.23.1 — 2026-10-08

**Fixes from the first `/skill-health` run with standards checks.**

- **`/skill-health` 1.8.1:**
  - The version-bump check now runs `git log -S` with `--diff-merges=first-parent`. Without it, a
    version set while resolving a merge read as never committed. `write-brd` 1.4.3 and
    `grill-with-peer` 1.0.0 were both affected.
  - `EXCEPTIONS.md`: the `dashboard-tokens` invariant now names the latest non-sweep commit. It
    was false the day it was granted, because the 113-skill sweep `7e60ad1` predates it. The
    `knowledge-health` and `write-article` rows are removed: both skills were bumped since, and
    neither trips the check any more. A new note says latest-commit invariants count non-sweep
    commits only.
- **Versions for changes that landed without a bump:**
  - **`/commands` 1.0.3:** table rows for `/fix-one-thing` (`3601646`), `/review-language`
    (`e287ba6`) and its `--skill` mode (`36702eb`).
  - **`/write-a-skill` 1.8.1:** `workflow-authoring` added to `RESERVED-NAMES.md` (`3601646`).
  - **`/testplan` 1.2.4:** reads a 2.x ORD in its own section numbering (`7c51ea8`).
  - **`/grill-with-peer` 1.0.1:** the note that `/grill-with-codex` is an intentional alias
    (`a44f38f`). The old pickaxe hid this one, because the 1.0.0 version was set in a merge.
  - **`/setup-brain` 3.0.1:** the shared-space definition reworded (`fcbfbd8`). It also gains an
    `## Attribution` section crediting Andrej Karpathy, whom only its frontmatter named.
- **CHANGELOG:** the v4.10.1 and v4.11.0 entries now name the versions they shipped:
  `/write-a-skill` 1.8.0, `/ingest` 2.0.0 and `/knowledge-health` 1.2.0.

---

## v4.23.0 — 2026-10-08

**`/skill-health` tracks which skills apply which standards, and flags a standard that changed
after a skill was last reviewed against it.** A change to `language.md` or a `rules/common/` file
can leave every skill that applies it teaching an old form. Nothing in the skill changes, so no
existing check notices. An impact assessment that greps for the standard's path finds only the
skills that cite it.

- **`/skill-health` 1.8.0:**
  - A new register, `skill-health/STANDARDS.md`, lists 12 tracked standards: the 5
    `standards/requirements/` files and 7 `rules/common/` files. Each carries an `Applies to` list.
    52 declarations record each skill and standard pair, with its relation and the date it was
    last reviewed.
  - New checks:
    - 🔴 A tracked standard is missing, or a declaration names an unknown skill or standard.
    - ⚠️ A skill in a standard's `Applies to` list has no declaration for it.
    - ⚠️ A skill cites an on-demand standard without declaring it.
    - ⚠️ An on-demand standard is declared but never cited.
    - ⚠️ A standard changed after the `Reviewed` date (**drift**).
    - ℹ️ A declaration has never been reviewed.
  - Always-loaded `rules/common/` standards are never required to be cited, because every session
    loads them.
  - A `Reviewed` stamp is updated by the maintainer after a review, never by the audit. For
    `language.md` the review is `/review-language --skill`.
- **Seeded state:** the 5 requirements-writing skills are stamped as reviewed against
  `language.md` on 2026-10-08, by the runs in v4.21.0–v4.22.1. The other 46 `Applies`
  declarations start as never reviewed, so the first run reports them as ℹ️ Info. That is the
  review backlog.
- **Not tracked:** language-specific rules (`rules/<lang>/`), which govern project code rather than
  skills.

---

## v4.22.1 — 2026-10-08

**`/write-reqs` briefs use the BRD's real IDs.** The authoring brief asked for each need's
provenance as `BRD-NN`. No skill emits that form, and `/write-prd` forbids it, so every jointly
authored pair was handed an ID its own PRD could not carry. Found during
`/review-language --skill write-reqs`, which otherwise found no governed text: the skill writes no
document of its own.

- **`/write-reqs` 1.4.5:** the brief's provenance field and Phase 1 step 5 now name `BO-N`
  objectives and `BR-N` business requirements, the IDs `/write-brd` emits.

---

## v4.22.0 — 2026-10-08

**The PRD template holds only what a PRD reader needs.** `/review-language --skill write-prd`
found that the fenced template carried Claude's authoring guidance into every PRD: callout notes,
rule bullets such as "flag it" and "Do NOT include file paths", and the line "This skill does not
name them independently; read the pack". Fixing the wording of guidance that should not be in the
document at all would have been the wrong fix.

- **`/write-prd` 2.9.0:**
  - All authoring guidance moves out of the fence into a new *Template notes* section after the
    template, grouped by PRD section. The wording is unchanged apart from the joins needed to move
    it. The fence keeps headings, fields,
    placeholders, tables and the worked example.
  - The conditional-lines note now also covers the Task List and Definition of Done variants:
    keep the one matching `Delivery Mode` and drop its **Under …** marker.
  - Language fixes in the template:
    - The chain-position line spells out each document: Business Requirements Document,
      Product Requirements Document, Solution on a Page (SOAP), Operational Requirements Document
      and Solution Architecture Review (SAR).
    - The idiom "fair weather, foul weather" becomes "normal operation, a failure, or a boundary".
    - The accessibility constraint example spells out WCAG and the success criterion, and writes
      "CSS pixels".
    - The Definition of Done expands QA and drops "explicitly". The AFK description drops
      `can execute`. The Testing Decisions prompts are bracketed placeholders.
  - References no longer lists the ORD among a PRD's sources. That contradicted the skill's own
    rule that the ORD does not exist when a PRD is written.
- Minor rather than patch, because the saved PRD changes shape: PRDs written from 2.9.0 carry no
  guidance callouts or rule bullets.

---

## v4.21.3 — 2026-10-08

**LLM companion generator versions.** Both requirements skills passed a hard-coded version to
`llm_companion.py`, and neither literal moved when the skill was bumped. Every companion recorded
the wrong generator: `/write-brd` 1.3.0 against 1.4.1, and `/write-ord` 3.0.0 against 3.0.5.

- **`/write-ord` 3.0.6:** the `--generator` argument now takes the version from the skill's own
  frontmatter, which `EXCEPTIONS.md` already holds equal to the manifest. It cannot drift again.
- **`/write-brd` 1.4.3:** the literal is corrected. `/write-brd` carries no frontmatter version,
  and the standalone copy has no manifest to read, so the literal stays and is updated with each
  bump.

---

## v4.21.2 — 2026-10-08

**`/write-ord` template fixes, found by `/review-language --skill write-ord`.** The worked register
extract is the form every ORD copies. Three of its rows broke the form they were there to teach.

- **`/write-ord` 3.0.5:**
  - The `Business Tolerance` cells of ORD-003 and ORD-006 are now noun-first and passive, as
    `language.md` § *Voice by Altitude* requires. So is the ✓ extraction example in
    `ELICITATION.md`.
  - ORD-005 is now in the active voice. The *What each row demonstrates* table says it shows the
    active voice where the actor is load-bearing, and before this fix it did not.
  - ORD-001 no longer strings more than 3 nouns together. The Source cells of ORD-002 and ORD-003 use the
    internal-record citation form.
  - The ORD template spells out KPP, BRD, ORD and SLA on first use. A callout note and a table
    cell now write numbers as numerals. Callout notes reach the finished ORD, so they are governed
    text.
  - The frontmatter `version:` was still 3.0.3 against a manifest value of 3.0.4, which broke the
    `EXCEPTIONS.md` invariant. Both now read 3.0.5.
- **Not changed:** `review-ord/CRITERIA.md` carries the old ORD-005 wording in an extract generated
  from the local requirements pack. It is corrected when that pack is regenerated.

---

## v4.21.1 — 2026-10-08

**`/write-ac` template fixes, found by the first `/review-language --skill` run.**

- **`/write-ac` 1.6.5:**
  - `REFERENCE.md`'s operational worked example `AC-002` stated an engineering target: `p95`
    server latency, a load-test instrument, and no space before the unit. That breaks
    `language.md` § *Demand, not design*. It now states a business tolerance, the customer's
    wait at the end-of-month peak. It carries both labelled KPP values, as `SKILL.md` requires,
    and `Verification: pending design response` where §17 names no instrument.
  - The AC document template spells out Key Performance Parameters (KPPs) on first use and
    drops the `+` shorthand. "Source req" in the template's closing notes now reads "source
    requirement".

---

## v4.21.0 — 2026-10-08

**`/review-language` checks the templates inside a skill.** When `language.md` changes, the
templates and worked examples inside the requirements skills keep teaching the old form, and every
document those skills write copies it. An impact assessment finds only the skills that cite the
changed rule, not the ones whose examples quietly break it. `README.md` § *Scope boundary* already
puts template and example text in scope and leaves instruction prose out. Nothing checked that
text.

- **`/review-language` 1.1.0:**
  - A `--skill <name>` mode reads the skill's folder and checks its templates, placeholder text
    and worked examples against `language.md`. A `SKILL.md` passed as the document runs in this
    mode too.
  - Step 2 gains four classes. A template or example is checked as the class it becomes once it
    is in a document. Counter-examples, meaning text shown as what not to write, are exempt. Skill
    instructions, rules and failure modes are exempt, and so are templates for the skill's own chat
    output, because they never reach a document.
  - Skill mode checks against the Australian defaults, not a company `Locale` section, because
    skills are shared across companies.
  - A skill with no governed text reports "No governed text" and is never reported as passing.
    Five new failure-mode rows cover skill mode, and the mismatch row no longer stops on a skill
    file.
- **`standards/requirements/README.md`:** § *Enforcement* names the skill mode. The scope table
  is unchanged.
- **Not adopted:** checking skill instruction prose. `language.md` bans the directives that make a
  skill work, so that would need a separate standard written for instruction prose.

---

## v4.20.1 — 2026-10-08

**The review-criteria extracts are regenerated from requirements pack v1.16 (`e5b1e1d`) and are
current again.** Three changes in v4.17.0–v4.17.2 edited `write-brd/STANDARD.md` directly rather
than the pack it is generated from. The pack fell behind, and regenerating would have reverted those
edits. Pack v1.16 now carries them: the Style Manual writing and referencing rules, Appendix B
*References*, "Decision sought", and ORD tolerance citations at §7.x.

- **`/write-brd` 1.4.2:** the extract's content is unchanged. It is restamped to pack v1.16, and the
  standard's version line now reads 1.16.
- **`/review-brd` 2.2.1:** the worked handoff-gate rows pick up the numeral and `cl` citation fixes
  the `/write-brd` extract had already received: "9 rows", and "cl 14.3, 14.5 and 14.6".
- **`/review-ord` 2.4.1:** restamp only. **Its criteria still cite the ORD's tolerances at §3.x**,
  as the rest of the pack does, while `/write-ord` 3.x numbers them §7. The pack's v1.16 CHANGELOG
  records this as a declared open item for its own revision.
- **Never edit a generated extract by hand.** Edit the pack, then run
  `tools/build-review-criteria.py`.

---

## v4.20.0 — 2026-10-08

**AI governance scope, re-assessment and AI incidents, adapted from the Australian Government's AI
policy.** The DTA *Policy for the responsible use of AI in government* v2.0 (effective 15 December
2025, digital.gov.au/ai/ai-in-government-policy) binds only non-corporate Commonwealth entities.
Its Appendix C test for which AI uses need governance carries over to any organisation. `/idea-ai`
screened governance *areas*, but had no rule for whether governance applied at all, and nothing
that re-opened an assessment once it was done.

- **`/idea-ai` 1.1.0:**
  - Stage 11 opens with a five-criterion scope screen (harm, decision influence, unreviewed
    external exposure, personal or classified data, company-designated risk). It lists the
    areas that need closer attention, including critical infrastructure. It sets out the
    incidental-use and early-experimentation exclusions, and any `Unknown` keeps the result
    `Unknown`.
  - Stage 1 records whether a general-purpose AI product is one complex use case or several.
  - Stage 15 names re-assessment triggers: material change, vendor or regulatory change, and
    at most 12 months for high-risk use cases.
  - Two failure-mode rows, a twelfth consistency check, and a guardrail against "only a pilot".
- **`/incident` 1.1.0:** asks at declaration whether an AI component contributed, tests it against
  an AI incident definition (adapted from the policy's Appendix B, itself from the OECD), and
  records the result in the incident record.
- **`standards/requirements/ai.md`:** *Australian adoptions and instruments* gains a row for the
  policy, marked mandatory for non-corporate Commonwealth entities only. The "no mandatory AI-specific
  requirement classes" paragraph now says the policy adds governance actions, not classes. A new
  *Never* rule bars citing the policy as an obligation elsewhere.
- **Not adopted:** agency duties such as accountable officials, transparency statements, strategy,
  mandatory training and reporting to the DTA; the policy's deadlines; and the AI impact
  assessment tool, which `ai.md` names as the method agencies use.
- The AI incident definition lives in `/incident` rather than in `ai.md`, because `/incident` ships
  standalone and is the only skill that applies it.

---

## v4.19.0 — 2026-10-08

**An AI-use baseline, adapted from the Australian Government's guidance on public generative AI.**
The DTA's staff guidance (*Using public generative AI tools safely and responsibly*, digital.gov.au,
October 2025) rests on three principles: protect the information, critically assess the output, and
own the decision. Forge already had the third (Principle 1 and the HITL gates). It also had a
free-text `ai_data_restrictions` line. It had no notion of a public versus enterprise tool, and no
check for AI-drafted prose.

- **`rules/common/ai-use.md` (new, always loaded):** company policy first; tool tiers (public versus
  enterprise, and unknown counts as public); a classification ceiling for public tools; sending the
  minimum. It adds a five-item output check (accuracy, citations, fairness and bias, expert check,
  disclosure). AI never makes the final decision and never ranks people or bids for selection.
  Credited to the DTA. The agency-side guidance (access provisioning, training, workforce
  monitoring) and the federal PSPF and Hosting Certification material are not adopted.
- **`/add-company` 2.2.0:** Topic 7 gains Q7.3a (the highest classification allowed in public AI
  tools) and Q7.3b (approved enterprise AI tools and the classification each may hold). The config
  template gains `ai_public_tool_ceiling` and `ai_enterprise_tools`, both blank by default.
  `/update-company` re-runs these questions unchanged.
- **`/init-forge` 2.1.0:** writes a *Public AI ceiling* standing instruction when the ceiling is set.
- **`/check-pii` 2.1.0 and `/build` 1.4.0:** surface the ceiling and enterprise tools alongside
  `ai_data_restrictions`.
- **`/write-ord` 3.0.4, `/write-brd` 1.4.1, `/write-article` 1.1.1:** a Forge-only rule points to the
  output check before a draft is presented as finished. Nothing changes in the standalone build.
- Tool tiers live in the company config's AI Usage Policy, not in `tools.md`. That registry holds
  installed CLI tools that have check commands, which a hosted AI service does not have.

---

## v4.18.1 — 2026-10-08

**`/write-ord` 3.0.3 — §15 is now *Testable Acceptance Criteria*.** The ORD is read by general
employees, and "scenario" means too many things to say that this section is how a requirement is
tested.

- §15 is retitled from *Scenario Catalogue*, and every place the skill refers to it now says
  "testable acceptance criteria". A new intro sentence says these rows are inputs to `/write-ac`:
  an `SCN-NNN` row is a testable acceptance criterion, never an `AC-NNN`.
- Only the ORD changes. The `SCN-NNN` prefix, the `tables.md` § *Scenario* schema and its
  `Scenario` column (Sunny Day / Rainy Day / Edge Case) stay as they are, so `/write-prd`,
  `/write-ac` and `/review-ord` are unaffected.
- The LLM companion's `SCN` gloss now uses the same wording.

---

## v4.18.0 — 2026-10-08

**A review check for the requirements language standard.** The Style Manual rules adopted into
`language.md` in v4.17.1 and v4.17.2 governed what the `/write-*` skills drafted. Nothing checked a
finished document against them: the gate reviews read only the pack's handoff items, and
`/check-style` reads only the company style guide.

- **`/review-language` 1.0.0 (new, standalone):** checks a BRD, PRD, ORD or AC against
  `language.md`, with `tables.md` § *Reference list* for citations. It classifies each section
  first, so quotations, fixed labels and recorded deviations draw no false findings. It then
  grades every finding Defect (any rule the standard states as binding) or Advisory (`shall`,
  plain-word swaps, hidden verbs, the 15-word average, reading level). Each finding gives its
  location, the rule and a rewrite that never invents a value. No score. Ships self-contained
  with `STANDARDS.md` and a `paste/` bundle.
- **`/review-ord` 2.4.0 and `/review-brd` 2.2.0:** a new step runs the language pass after the
  verdicts. Its report goes in a *Language (advisory)* section. It never changes a verdict, the
  outcome or the tier, and an unreadable standard never blocks the gate.
- **`GATE-PROTOCOL.md`:** new § *The language pass*, and a *Language (advisory)* section in the
  report format.
- **`standards/requirements/README.md` § *Enforcement*:** names `/review-language` as the check
  for this ruleset.

## v4.17.2 — 2026-10-07

**Document structure and citations for every requirements document.** Assimilated from the
Australian Government Style Manual's *Structuring content* and *Referencing and attribution*
(stylemanual.gov.au). Every skill citing the requirements standards picks this up.

- **`tables.md` § *Document Structure*:**
  - most important first;
  - headings under 70 characters, no more than 4 levels, none skipped, and none written as a
    question;
  - paragraphs of 1 topic and no more than 6 sentences, opening with a topic sentence;
  - fragment and sentence lists with their own punctuation, and no `etc.`;
  - tables introduced in the text, with no merged cells and no meaning carried by colour alone;
  - link text that names its destination, and `>` callouts used sparingly and never binding.
- **`tables.md` § *Reference list*:** a `Cited as · Full citation · Type` table. Every cited
  source has a row, every row is cited, and `None cited` is written where there is none.
- **`language.md` § *Citing Sources*:** author–date with no footnotes. Forms for Acts
  (*Privacy Act 1988* (Cth), s 6, subs 6(1)), standards (designation and year, with the AS
  adoption where there is one), contracts (`cl 14`), reports and internal records. No `ibid.`.
- **Recorded deviations:**
  1. numbered section headings, kept as stable citation addresses up to 3 levels;
  2. a table row for a single binding statement;
  3. one reference list, not separate legislation and case lists.
- **`/write-ord` 3.0.2:** §4.5 *Related documents* becomes the reference list, so the ORD keeps its
  18 sections. Contract citations move from `§14` to `cl 14`.
- **`/write-brd` 1.4.0:** new **Appendix B · References**, with a step to write it. The worked
  example gains its reference list and moves to `cl` citations, and the numbers it still wrote as
  words become numerals.
- **`/write-prd` 2.8.0:** new **References** section before the traceability appendix.
- Dropped as not applicable: footnotes, citation forms for classics, music, art and broadcast
  media, case law and law reports, text boxes, sequential (instruction) structure, and print layout.

---

## v4.17.1 — 2026-10-07

**Voice and tone for every requirements document.** `standards/requirements/language.md` gains a
*Voice and Tone* section adopted from the Australian Government Style Manual (*Voice and tone*,
updated 21 October 2025). Every skill that cites `language.md` picks it up: `/write-brd`,
`/write-prd`, `/write-ord`, `/write-reqs`, `/write-ac`, `/testplan`, `/roap` and `/idea-ai`.

- **Voice: the definitive source.** Generated documents are respectful, clear and direct, and
  objective and impartial.
- **Tone: formal.** No contractions, metaphor, idiom or slang. Third person, with no `I`, `we`,
  `our` or `you`. Acronyms and internal shorthand are defined on first use.
- **Objective.** No evaluative adjective or adverb without a benchmark, and no blame in a problem
  statement. An unfavourable position is stated plainly and first.
- Verbatim source quotations and controlled vocabulary (`Won't`) are exempt.

**Sentences, word choice, numbers and punctuation.** Three more sections in `language.md`, from
the Style Manual's *Sentences*, *Plain language and word choice*, *Clear language and writing
style* and *Grammar, punctuation and conventions* pages:

- **Sentences and Word Choice:**
  - sentences average 15 words, with a cap of 25, in prose and in register cells;
  - subject–verb–object order and positive statements;
  - no double negatives, no `if` with `unless`, and no noun string longer than 3;
  - verbs over hidden verbs, and a table of plain alternatives;
  - acronym rules, with every acronym in the Glossary because a register row is read on its own.
- **Numbers, Dates and Units:**
  - numerals from 2 up in prose, and every number in a register cell is a numeral;
  - a change is stated as a baseline and a new value, never as a percentage alone;
  - `15 October 2026`, `9:30 am`, `2026–27 financial year`, and SI units.
- **Punctuation, Capitalisation and Spelling:** minimal punctuation, sentence case for free text,
  lower-case roles in prose, and Australian English with the Macquarie Dictionary by default.
- **Four recorded deviations** from the Style Manual, each with its reason:
  1. passive criteria;
  2. no second person;
  3. fixed labels (headings, column names, controlled values, `Owner` roles) keep title case,
     because reviewers and tooling match on them;
  4. register cells date as `yyyy-mm-dd`.
- **Locale is overridable, Australian by default.** Spelling and dictionary, prose dates, times,
  the financial year and `per cent` are grouped in `language.md` § *Locale Conventions*. A company
  style guide's complete `Locale` section replaces them. With none, or a partial one, the
  Australian defaults stay. Every other rule applies in every locale. The standards README's
  *Enforcement* note records this as the one exception to "a style guide never relaxes".
- **`/write-brd` 1.3.3:**
  - the executive-summary label *Asked of you* becomes *Decision sought*, which removes the one
    second-person label from a generated document;
  - worked-example numbers become numerals, and the problem-statement example is split to fit
    the 25-word cap.
- **`/write-ord` 3.0.1:** template register rows use numerals (`1 business day`, `18 months`), and
  3 example rows are shortened to fit the 25-word cap.

---

## v4.17.0 — 2026-10-07

**`/write-ord` 3.0.0 — a business-focused ORD.** Field feedback from a real reporting ORD: the
document read as a design and governance specification, and only improved once the executive
summary was added, the requirements were simplified, and the controls moved into appendices. 3.0.0
makes that the default.

- **New structure, eighteen fixed sections:** Executive Summary · Objective · Problem Statement ·
  Scope · Glossary · Operational Objectives · Operational Requirements · Decisions · Assumptions ·
  Dependencies · Traceability · Entry Position Assessment · Business Rules Appendix · Reporting
  Requirements Appendix · Scenarios · Interface Detail · Conformance · Change History. The nine
  ISO/IEC 25010 characteristics keep their sub-numbering, moved from §3.x.y to §7.x.y.
- **Executive altitude.** Every register row passes one test: could an executive understand it
  without understanding reporting, governance, architecture or implementation? Mechanism moves to
  a cited `BRL-NNN` or §14 definition, and is never dropped.
- **Executive Summary is mandatory**, written last, covering problem, outcome, what changes, what
  does not, and the major open decisions.
- **Business Rules Appendix (§13) in every ORD**, grouped Classification / Reporting / Governance;
  the `BRL-NNN` schema gains `Group`, `Rule Type` and `Rule` — DMN's decision and decision logic in
  two columns, so the logic moved out of a requirement has a place to land.
- **Reporting Requirements Appendix (§14)** where `reporting.md` fires: reporting consumers
  (regulatory, contractual, operational, management, executive, audit), measure definitions, data
  elements with `Availability` (never assumed to exist), and transparency, audit and acceptance
  evidence (§14.4). Proposed acceptance criteria stay in §11 only. Still no reporting section in the
  body.
- **Decisions, assumptions, dependencies, related initiatives, referred requirements and
  out-of-scope items are separate registers**, each with its own test. Decisions gain a
  `Resolution` column; assumptions are promoted from an appendix to §9; related initiatives are new.
- **Traceability** gains BR, BO and business-rule columns.
- **Critic follow-ups.** TAXONOMY.md's *ORD relevance* notes no longer suggest technical targets
  (RTO/RPO, encryption standards, hosting model); open decisions without a RAID log are numbered
  `[D-TBD-N]` so rules can cite them; §5.2 defines rule status; `/write-ac` and `/testplan` read a
  2.x ORD in its own numbering; three more before-and-after executive-altitude examples.
  Also: `BRL-NNN` has one assigning skill (`/write-ord`); §5.2 is headed as a view so the companion
  omits it; `language.md`'s Voice-by-Altitude ORD row matches the register schema; Phase 2 steps
  renumbered 1–16, with the Executive Summary written after traceability and the tier.
- **§5.2 Prioritisation and status definitions** — MoSCoW, KPP and Status defined once in
  `tables.md` and copied verbatim into every ORD. `Won't (this release)` is deferred and in scope;
  out of scope is never delivered here; descoped is a scope change recorded in §4.2 and §18.
- **REFERENCE.md split by phase** — it had reached 839 lines. REFERENCE.md keeps scope, status,
  KPPs and the pack deviation map and indexes the rest: `TAXONOMY.md` (25010, 25059), `ELICITATION.md`
  (lenses, extraction) and `TEMPLATE.md` (template, views, worked extract). The 25059 table cited
  characteristics by a third numbering scheme ("6. Interaction Capability" where the taxonomy said 4);
  each now names the characteristic and its ORD §7 location.

**Declared deviation from the requirements-documents pack.** The pack's ORD template is unchanged;
write-ord REFERENCE.md carries the pack-to-3.x section map, and `/review-ord` resolves through it.
Every 3.x ORD carries a verbatim `**Structure:** write-ord 3.x` header line, which
`/review-ord` matches. Raise the structure to the pack separately. Existing 2.x ORDs are not migrated silently — the skill
asks at the gate.

Standards updated: `tables.md` (business rule, decision, related initiative, executive altitude),
`reporting.md` (altitude split, consumers, new reporting data, §14 schemas), `ai.md`,
`language.md` and `llm-companion.md` (section references).

Section references moved to the 3.x numbering in `/review-ord` 2.3.1 (which also resolves pack
sections through the 3.x map), `/write-ac` 1.6.4, `/testplan` 1.2.3, `/write-reqs` 1.4.4 (new §11
headings) and `/write-brd` 1.3.2.

---

## v4.16.2 — 2026-10-07

**`/write-ord` 2.2.3 — a view note that wraps is still a view.** `llm_companion.py` decided a
table was a view by testing only the last physical line of the prose above it. A note wrapped
across two blockquote lines — `> *View of §7.1–§7.12. … this table adds no new` /
`> commitments.*` — carries neither "view of" nor "adds no new commitments" on its last line, so
the table was folded into records and the companion reported `0 view(s) omitted`.

The test now runs against the lead's last paragraph: the lines since the last blank line, with
blockquote `>` markers stripped and joined. A single-line note classifies as before. The
frontmatter `version:` is also brought back into line with `manifest.json`, which had drifted to
2.2.2 while the frontmatter still read 2.2.1.

---

## v4.16.1 — 2026-10-01

**Company config now resolves in six skills.** `/build` 1.3.1, `/go-nogo` 1.0.2,
`/security-assessment` 1.0.2, `/standup` 1.0.2, `/start-sprint` 2.0.1 and `/test-coverage` 1.0.2
read the active company from `preferences.md` under the key `active-company:`. The file — and
`/add-company` and `/init-forge`, which write and read it — use `active_company:`. The lookup never
matched, so each skill silently ran as if no company were set: no `ai_human_signoff_required` gate
in `/build`, no company tools check, and the `standard` compliance tier in `/security-assessment`
whatever the company's actual tier.

Each now reads `active_company:`. Found by the `/fix-one-thing` 1.1.0 trial, which had the same
defect.

---

## v4.16.0 — 2026-10-01

**`/fix-one-thing` 1.1.0 — new, held** (`standalone: false`) — 69 skills published, 46 held.

One run fixes one coding-standards violation as a single behaviour-preserving commit. The
blast radius is a hard table, not a judgement: one rule, one file plus its co-located test,
≤ 50 changed lines, no change to an exported name, signature, dependency or config. Only
**checkable** rules are candidates — KISS, DRY and naming taste never are.

- **Standards sources are `/review-diff`'s Standards axis**, plus the rule set for each detected
  language where no `.claude/rules/active.md` exists.
- **Oversized violations go to `docs/tech-debt.md` as one row per rule**, never per instance, left
  uncommitted and without a per-row confirmation, so unattended runs under `/loop` or `/schedule`
  do not stall. Deliberate departure from `/tech-debt add`'s confirm step.
- **Tests run before and after.** A red baseline stops the run; uncovered code gets a
  characterisation test inside the blast radius, or the next candidate is taken.
- **Ends at a push gate.** Branch `fix-one-thing/*`, one commit, named paths staged, fixed-template
  PR body in `REFERENCE.md`. Open `fix-one-thing/` branches exclude their files from later runs.

**1.1.0 is 1.0.0 revised after its first real run** (glensanders-gdev/Indoor-Cricket-Team-Manager#2):

- **Moved lines count once.** Size is the larger of lines added and removed. The trial's 6-line
  extraction cost 48 of 50 under added + removed, so most function-length fixes could not qualify.
- **One tech-debt row per rule.** The 50-line function cap flagged 30 React components; 1.0.0
  would have created a 30-row register in a project that had none.
- **The company gate applies to company work only** — a repo listed in
  `companies/[active_company]/projects/registry.md` or under the company directory. 1.0.0 gated
  every project while a company was active, personal ones included.
- **`active_company`, not `active-company`.** 1.0.0 read a key `preferences.md` does not use, so
  the gate never resolved. Six other skills share the bug; not fixed here.
- **A process-only `CODING-STANDARDS.md` is reported, not trusted.** The Forge template holds patch
  protocol and versioning, not code rules; the PR body now says so.
- **Commit subjects follow the repo's own style**, falling back to `fix([scope]):` only where the
  repo uses it.
- **The checkout returns to its starting branch** after the push.

**`write-a-skill` `RESERVED-NAMES.md`:** `workflow-authoring` added to Reserved — Bundled Skills,
observed in the session skills listing. The stamp is **not** refreshed: the version capture and
slash-command enumeration need an interactive terminal, so the list stays past its 30-day
threshold.

README: skill count 114 → 115; the file-structure count, which had drifted to 113, corrected to 115.

---

## v4.15.2 — 2026-10-01

**Only `rules/common/` still loads into every session.** `rules/requirements/README.md` said the
requirements ruleset was not auto-loaded. It was:
<!--no-adapt-->Claude Code loads every file under `~/.claude/rules/` that carries no `paths:`
frontmatter into every session in every project, and VS Code does the same, so the six files
cost about 22.9k tokens (characters ÷ 4) of the 27.7k the rules folder carried. The TypeScript
pack and the folder's README cost another 1.9k on the same terms.<!--/no-adapt--> Rules loaded at
launch fall from 27.7k to about 2.9k.

- **`global/.claude/rules/requirements/` → `global/.claude/standards/requirements/`**, linked as
  `~/.claude/standards/` by `install.sh`. Nothing loads that folder; the requirement skills read it
  by path, as the ruleset's README always said they did. ADR-0001 and ADR-0003 carry an amendment
  note; their decisions are unchanged.
- **Every citation repointed** — 58 lines across `/write-ord` 2.2.2, `/write-prd` 2.7.6,
  `/idea-ai` 1.0.1, `/write-brd` 1.3.1, `/write-reqs` 1.4.3, `/write-ac` 1.6.3, `/testplan` 1.2.2,
  `/handoff` 2.0.1, `/roap` 1.0.1 and `/prototype` 2.2.1, plus `build-reqs-bundle.py`.
- **`rules/requirements.md` is a path-scoped pointer.** Its `paths:` frontmatter loads it only when
  a session reads a document under `docs/brd/`, `docs/prd/`, `docs/ord/` or `docs/ac/`, so a
  requirements document edited outside a skill still names its standards.
- **`rules/typescript/` and `rules/README.md` are path-scoped.** The TypeScript pack loads only when
  a session reads a `.ts`, `.tsx`, `.mts` or `.cts` file, and the README only when it reads a file in
  a `.claude/rules/` folder. Both stay where they are: `/lang-rules` copies language packs from
  `~/.claude/rules/<lang>/`, and Codex's `lang-rules` reads them from `coding-guidance/`.
  `/lang-rules` 1.1.0 scaffolds every new pack with `paths:` frontmatter, so no future language pack
  loads everywhere either.
- **Existing installs need one new link.** `/update-forge` 3.1.0 gains step 6a, which links any
  framework folder a release adds, and `/install-forge` 3.1.0 no longer takes a linked `skills/` as
  proof that every link exists. `bash ~/forge/install.sh` also works — it links only what is missing.
- **Codex:** the pack is copied to `references/standards/` as well as into each bundled skill's
  `standards/`. The pointer is left out, since Codex loads nothing from `coding-guidance/`, and the
  dead-path check now covers `~/.codex/forge/standards/` as well as `rules/`. The `install-forge`,
  `update-forge` and `lang-rules` overrides needed no change and were re-signed after review.
- **Standalone:** `install.sh` installs the pack to `~/.claude/standards/` and the pointer to
  `~/.claude/rules/`. Where an earlier install left `~/.claude/rules/requirements/`, it prints a
  notice with the command to remove it, and never deletes it. A pack missing from its source path
  now fails the build instead of being skipped.

---

## v4.15.1 — 2026-09-27

**`/write-ord` 2.2.1 — §3.8 gains Functional Correctness, and three colliding section numbers are
fixed.** The §3.8 numbering disagreement carried since v4.7.2 is resolved, and it was not the
disagreement recorded there.

- **The pack and this skill never disagreed.** Both numbered §3.8 as 3.8.1 Functional Completeness
  alone. The defect was here: `REFERENCE.md` held that accuracy and fairness *are* Functional
  Correctness, then gave Correctness no slot and scaffolded a separate *(AI)* subsection instead. A
  deterministic correctness tolerance had no home and no §3.10 coverage-gap row.
- **§3.8 is now 3.8.1 Functional Completeness · 3.8.2 Functional Correctness · 3.8.3 Functional
  Adaptability *(AI)*.** Correctness is present in every ORD; accuracy and fairness land in it as
  `[AI]` rows. *Accuracy and Fairness Thresholds* is no longer a subsection. Functional
  Appropriateness carries none — it is functional content, referred via `REF-NNN`, never a gap.
- **Subsection numbers are fixed by position**, stated in the template for the first time, and do
  not close up when a subsection is omitted. *(AI)* subsections always follow the 25010 ones.
- **`rules/requirements/ai.md`** — the class map follows: adaptability and drift cite §3.8.3,
  accuracy and fairness cite §3.8.2. Record-keeping moves **§3.6.3 → §3.6.4**; 3.6.3 is
  Supportability, which `REFERENCE.md` already cited. A new paragraph exempts §3.8.2 from the rule
  that the subsections the map names are conditional on the trigger.
- **`rules/requirements/tables.md`** — the coverage-gap example read *3.5.3 Replaceability*; 3.5.3 is
  Installability in the template and the pack's worked ORD. Now 3.5.4.

All three collisions were found by tallying every numbered §3 citation against the template's
positional order — the check prose review had not been doing.

Extracts regenerated from pack v1.15: `review-ord/CRITERIA.md` gains the Functional Correctness row
and the 3.8.2 citations; `review-brd` and `write-brd` change only in pack version and commit stamp.

---

## v4.15.0 — 2026-09-27

**`/learn` 1.1.0 ships standalone** — 69 skills published, 45 held.

v4.14.0 gave `/push-standards --correction` a route for cross-project habits — hand them to
`/learn` — but `/learn` was held, so the standalone copy had to fence that route out. It now ships,
and `/push-standards` 1.1.1 carries the route in both distributions.

- **The instinct formats live in the skill's folder.** `instincts/_template.md` and
  `instincts/registry.md` moved to `skills/learn/instinct-template.md` and `registry-template.md`.
  Neither installer ever copied them into `~/.claude/instincts/`, so a first run anywhere fell back
  to "create it manually using the standard format" with no format to hand. `/learn` now creates the
  registry from its own template on first use, and treats a missing template as a broken install
  rather than improvising — an improvised format defeats the duplicate check.
- **Promotion is Forge-only.** `/evolve` stays held; the standalone skill keeps "never auto-promote
  — promotion is a human decision" and drops the pointer to the command.

---

## v4.14.0 — 2026-09-27

**Corrections become coding standards the moment they happen.** `/push-standards` 1.1.0,
`/diagnose` 1.1.0, `/review-diff` 4.1.0, and the project template.

`.claude/CODING-STANDARDS.md` was only ever written by `/push-standards` extracting patterns at
feature close, so a mistake the human corrected mid-build left no trace and could be repeated in the
next ticket. The file's Project-Specific Patterns section stayed empty in practice.

- **`/push-standards --correction "what was wrong"`** records one corrected mistake as a standard —
  rule phrased as what to do, a reason, and `Source: correction YYYY-MM-DD`. **Write, then tell:** it
  never asks first; it reports the entry in one line and edits or removes it if the human replies.
  The confirmation step is what stops capture, and the file is in git.
- **Repeats are visible, not duplicated.** A correction matching an existing project standard adds
  today's date to that entry's `Source:` line. One already covered by an active language rule writes
  nothing — the rule existed and was missed. A cross-project habit routes to `/learn`.
- **Project template `CLAUDE.md`** gains *Corrections Become Standards*: when the human corrects a
  meaningful mistake in agent-written code, the agent runs correction mode itself. Typos, one-off
  slips and requirement changes are excluded.
- **`/diagnose`** runs correction mode when a root cause is a gap a written project rule would have
  closed. **`/review-diff`** runs it after fixing a finding no documented standard backed, so the next
  review cites a standard rather than an opinion.

Existing projects keep their old `CLAUDE.md` — copy the new section in to opt in.

---

## v4.13.0 — 2026-09-18

**`/write-brd` 1.3.0 and `/write-ord` 2.2.0 write an LLM companion beside the document.**

Each run now writes two files: the BRD or ORD a human reviews, and `[name]-BRD.llm.md` /
`[name]-ORD.llm.md` beside it — the same content restructured for a language model to consume. The
form is defined once, in the new `rules/requirements/llm-companion.md`, so the two skills cannot
drift.

**The companion is a view, never a second author.** It is generated from the saved document alone,
copies every value verbatim, and reconciles row-for-row with the document or is not saved. What it
changes is structure: one labelled record per table row keyed by its ID, traceability folded into
the record it describes, every `[TBD]` and unowned row indexed up front with an instruction not to
fill it, and only the vocabulary the document actually uses. A `source_sha256` in its front matter
detects a companion gone stale against an edited document.

**The document is reviewed; the companion is not.** Both skills accept `--llm-only [path]` to
regenerate the companion after the document changes — it is never edited by hand.

**The companion is generated by script, not by the model.** `write-ord/scripts/llm_companion.py`
(standard-library Python) implements the rules file, and `/write-brd` runs the same copy. A model
asked to copy a thousand lines verbatim rewords some of them invisibly; the script copies by
construction and then proves it, refusing to write unless every row reconciles and every prose line
and cell value arrived. A hand-written companion is the fallback where no Python exists, and says so.

`tools/tests/test_llm_companion.py` covers it with 36 `unittest` cases on synthetic fixtures — the
pack is not in this repo — and CI runs them first, on the Windows runner, which is where the LF-only
write, the forward-slash `companion_of` and the UTF-8 console output earn their keep.

The first trial run, against the pack's worked ORD, found eight requirement titles sitting on the
wrong rows since pack v1.10 — setting title and tolerance side by side as labelled fields made a
contradiction visible that four releases of prose review had read past. Fixed at pack v1.14.

---

## v4.12.0 — 2026-09-18

**`/setup-brain` ships standalone** — 68 skills published, 46 held.

It was held because its tier model assumed Forge's company scaffolding: `active_company`,
`~/.claude/companies/`, and a gated move that relocates a project folder between tiers. The
standalone version keeps one root knowledge space plus a space per project, and the property the
skill exists for survives intact — a project space without `_scope.md` is restricted, and
`shared` → `private` is refused because the content may already be in git history.

**Standalone, scope governs merge and not location.** There is no second root to move into, so
the misplacement step and its typed `CONFIRM` are forge-only. In Forge a shared project still
lives under, and merges into, the company space.

**`/setup-brain` 3.0.0 renames its scope vocabulary**, because a fence removes text and never
substitutes it, so the base wording had to be the generic one:

| Was | Now |
|---|---|
| `scope: personal \| company` | `scope: private \| shared` |
| `company:` | `shared_with:` (Forge only) |
| `merge_on_deploy` | `merge_on_ship` |

No migration: no `_scope.md` or `pending-changes.md` existed anywhere when the rename landed.

---

## v4.11.0 — 2026-09-16

**`Raw/` is now an inbox, not a dump — `/ingest` archives each compiled source.**
`/ingest` 1.1.1 → 2.0.0 · `/knowledge-health` 1.1.0 → 1.2.0.

Compiled sources move to `Raw/_archive/YYYY-MM/`, filed by compile month. What remains at the
top level of `Raw/` is exactly the pending queue, which is also what `/ingest` and
`/knowledge-health` scan — neither ever descends into `_archive/`.

**The archive is derived, never authoritative.** Every archived file's location is recoverable
from the date column of its `_compiled.log` line, so the log format is unchanged and
`/add-project` and `/add-system` needed no edit. If the two disagree, the log wins.

**Ordering is load-bearing.** Write the article, write the backlink at the archive path, append
`_compiled.log`, *then* move. A crash between the last two leaves a file logged but unarchived —
detectable and fixed by one move. Moving first would leave a file archived but unlogged, which
no later scan would ever see again. Failed items are never archived; they stay in the inbox so
the automatic retry still finds them.

Two rules came out of migrating the existing corpus. A source compiled into three articles
carries three `compiled` lines but is still one file — it moves once, under its **earliest**
compile month. And a log line whose filename field is a parenthetical note
(`(direct session research)`) records a compile that never had a source file; reconciliation
skips it rather than reporting a missing file that was never expected.

**`/knowledge-health` gains an archive integrity check** reporting three classes separately —
*unarchived*, *unlogged*, *missing source*. It reports and never repairs: the skill is read-only
throughout, and the one mechanically repairable class routes to `/ingest` § Archive Reconciliation.

**Migration applied:** 18 sources archived across 7 knowledge spaces, 65 backlinks rewritten in
55 files. Reconciliation is clean — 0 unarchived, 0 unlogged, 0 missing sources.

**An archived source is still re-compilable.** A 250-page manual compiled into an overview in
July and a module extraction in September is the real pattern in `nbn/legal`, and the inbox scan
can never reach an archived file. `/ingest --recompile [filename]` reads the source in place —
it does not move, copy or re-date it — and writes a new `compiled` line dated today. The log
records when each article was written; the archive records when the source arrived.

Three corrections fell out of that. Step 7 now **resolves the backlink month by lookup**, using
the source's earliest `compiled` line rather than today's date — dating it from today would have
pointed every re-compile's backlink at a month the file was not in. Step 9 leaves an
already-archived source where it is. And the backlink path is **counted to the owning space**,
not written as a fixed `../Raw/` — `technology/HFC/hardware/Wiki/` is three levels up, and the
fixed form was wrong for every sub-category wiki.

**An item is pending until it is logged `compiled`.** Both skills scanned for items "not in
`_compiled.log`", which silently included the `failed:` lines — so under the old predicate a
failure was never retried. The predicate is now `compiled` specifically, in the `/ingest` scan
and in the `/knowledge-health` orphan check.

**`/knowledge-health` cites the reconciliation rule rather than restating it.** The three
mismatch classes are defined once, in `/ingest` § Archive Reconciliation. Two copies of the same
table in independently editable files is the drift this framework exists to prevent.

**`/ingest` now ships in the public distribution.** Flipped to `standalone: true` with eight
`<!--forge-only-->` fences. The standalone reader gets the three intake modes, the pipeline, the
archive discipline and the reconciliation table, against a `knowledge/` root at the repository
root. Held: the company-aware path resolution, the registry-driven scope prompt, the
`cross_system_gate`, the company sync offer, and the `/knowledge-health` reminder.

---

## v4.10.1 — 2026-09-16

**`/write-a-skill` now ships in the public distribution.** `/write-a-skill` 1.7.0 → 1.8.0.

The skill was held at `standalone: false` while its text already carried seven `<!--forge-only-->`
fences — authored for a public cut that the flag never let run. Flipped to `standalone: true`, with
the fencing finished across all three files so the published copy names no framework, no company
destination, and no registry the reader does not have.

**What the standalone reader gets:** the five-step process, the reserved-name gate, the craft
reference, and the failure-mode table. **What stays held:** the three-way destination table,
`manifest.json` / `CHANGELOG.md` / `README.md` / `/commands` bookkeeping, the company path, the
Codex host-name fence, the release-tag step, and every `PRINCIPLES.md` citation.

**One structural change to the Forge copy.** The destination question moved out of the numbered
process into a fenced `## Destination` section referenced from step 1, so neither build ends up
with a gap in its step numbering. The bookkeeping items in *After Writing Files* were reordered for
the same reason — confirm and remind now precede the registry updates. Nothing else about Forge's
behaviour changes.

`RESERVED-NAMES.md` and `CRAFT.md` were reworded to state their generic content generically —
"a skill", not "a Forge skill" — with the framework-specific citations fenced rather than deleted.
The Forge reader loses nothing.

Build verified: 66 skills shipping, 0 surviving framework mentions, 0 dangling references.

**Codex plugin build unblocked, and the Codex-native `write-a-skill` override reviewed.**

`/idea-ai` (v4.10.0) cited the requirements pack in the same forms `/write-ord` and `/write-prd`
use, but was never added to `$SelfContainedSkills` in `tools/build-forge-codex.ps1`. Its pack was
therefore never copied to `skills/idea-ai/standards/` and none of the three repointer forms ran
against it, so seven citations survived to the reference check and failed the build. One line
registers it; no skill prose changed. The build had not completed since before v4.10.0.

**A correction to the record:** the failure was reported as leaving the plugin tree
half-regenerated, with ~97 files differing. It did not. The reference check runs after all copying,
and the build is deterministic and idempotent — only 6 files actually differed from the committed
tree.

The v4.10.1 restructure above moved write-a-skill's shared source, which tripped the Codex-native
override review gate. Reviewed and changed: the new rule *"the destination sets `standalone:` —
never put both questions to the author"* was violated by the override, which asked destination in
its intro and `standalone:` again at step 3. Its Forge bullet is now split into Forge and
Standalone so destination is determinative, the redundant step is gone, and six missing Failure
Modes rows were added — including host-name falsification, which the override's own checklist
demanded but never named.

`RESERVED-NAMES.md` and `CRAFT.md` stay frozen deliberately. Diffed against a clean-room
adaptation: the v4.10.1 changes to them were purely standalone-fencing — no reserved name added or
removed, no stamp date change. Regenerating `RESERVED-NAMES.md` would produce "Names Codex already
claims" and "Run `Codex --version`" for a Claude Code list.

**The refreshed hash is branch-coupled.** `A67A022…` matches the v4.10.1 text only; at `main` the
source still hashes to `13CDC30…`. The stamp is correct on this branch and would fail parity on
`main` until v4.10.1 lands there.

---

## v4.10.0 — 2026-09-16

**`/idea-ai` — an evidence-led reviewer for AI proposals.**

`/idea` stress-tests your own idea as a participant. There was nothing that reviewed *someone
else's* AI proposal as a reviewer — against the evidence they actually supplied, with the authority
boundary held. `/idea-ai` is that: it normalises the problem away from the proposed technology,
tests reuse and non-AI alternatives before recommending new capability, registers every claim, and
assigns a maturity and a recommended disposition.

**It grants nothing**, and says so in its own header. Architecture, security, privacy, legal,
Responsible AI, funding and production approval each stay where they live; the review names the
gate rather than standing in for it. Maturity is not approval, and Stage 22's disposition is a
recommendation that stops at a HITL gate — only the authorised decision-maker types `APPROVED`,
`HOLD`, `REDIRECT` or `DECLINE`.

**Twenty-three stages, disclosed as six phases.** The source draft ran 1220 lines in one file, which
is twelve times the `SKILL.md` target and — worse — let an agent at Stage 4 see Stage 23. Split by
sequence per `CRAFT.md`: `SKILL.md` carries the six-phase spine with a completion criterion each,
`STAGES.md` the stage detail and registers, `TEMPLATES.md` the two output documents and three
diagrams.

**It borrows namespaces rather than minting them.** The draft numbered assumptions `A-01`, which
collides with `/raid`'s Actions prefix — `tables.md` bans single-letter prefixes for exactly this
reason. Assumptions are now `ASM-NNN`. `AC-NNN` belongs to `/write-ac` and `EVL-NNN` / `MDL-NNN` to
`/write-ord`, so the review writes `[AC-TBD — …]`, `[EVL-TBD — …]` and `[MDL-TBD — …]` and lets the
owning skill write the real ID back. Its own prefixes are `EVD-`, `FND-`, `FM-` and `AI-IDEA-`.

**Stage 15 points at `rules/requirements/ai.md` instead of restating it.** The draft rebuilt an
evaluation-set discipline the ruleset already owns — scorer calibration, threshold, floor,
prohibited outputs, re-run trigger. One authoritative copy, per PRINCIPLE 6, so the two cannot
drift.

---

## v4.9.7 — 2026-09-08

**v4.9.6 argued that three stale-version findings were wrong. It left them in a CHANGELOG entry,
where the check cannot read them.**

`/knowledge-health`, `/write-article` and `/dashboard-tokens` were the three `stale_skill_versions`
findings v4.9.6 refused to bump, with the reasoning recorded in prose. The reasoning was sound and
the placement was not: a check re-reports what it re-computes, and nothing in the audit reads the
changelog. All three would have surfaced as ⚠️ Amber on every run, and the entry explaining why they
should not be acted on gets further away with each release.

`skill-health/EXCEPTIONS.md` is where a refusal belongs, and it now holds all three.

**Each carries the invariant its own case rests on** — that the commit the exception was reasoned
about is still the most recent one to touch the skill. `066a680` for the first two, `a6020fb` for
the third. The moment a real edit lands, that invariant breaks, the row goes 🔴 Critical, and the
fix is to bump the skill and delete the row. Without it an exception would quietly absorb the next
real change, which is the failure the check exists to catch, granted a licence.

**They are still reported, at ℹ️ Info, carrying their reasons.** The register lowers a finding's
severity and never removes it — so the audit still names all three every run, and a reader can see
both that they were considered and why they were left. Silencing them would have traded an Amber
nobody should act on for a check nobody can audit.

- **`/skill-health` 1.7.0 → 1.7.1** — three `stale_skill_versions` rows added to `EXCEPTIONS.md`,
  and the register now documents what a `stale_skill_versions` invariant means, alongside the
  `frontmatter_versions` case it was written for.
- **`forge_version` 4.9.6 → 4.9.7.**

---

## v4.9.6 — 2026-09-08

**Fourteen version numbers were claiming that nothing had changed, and they were wrong.**

`/skill-health`'s `stale_skill_versions` compares two commit dates: the one that set the version a
skill carries, and the most recent one that changed its directory. Later directory, stale version.
Twenty were outstanding; three belonged to pack v1.13 and were cleared in v4.9.3. This entry closes
the remaining seventeen — by bumping fourteen and, more usefully, by **refusing to bump three.**

**The three that are not stale, and why the check said they were.**

| Skill | The only change after its version was set |
|---|---|
| `/knowledge-health` | `066a680` edited `version: 1.0.0` → `1.1.0` **in `SKILL.md` frontmatter** |
| `/write-article` | `066a680`, the same edit to the same field |
| `/dashboard-tokens` | `a6020fb` removed one trailing space |

The first two are the residue of a field that no longer exists. v4.1.0 deleted `version:` from all
32 frontmatters precisely because it was a second source of truth — so the directory "changed" only
in the sense that a duplicate of the manifest value was brought into line with it, and then later
deleted outright. The manifest value was right the whole time. **Bumping those two would assert a
content change that never happened**, which is the same defect as the stale number, pointed the
other way. The third is whitespace.

Recorded rather than dropped: the check is mechanical and it cannot see this, so the next run will
report all three again unless someone reads this entry. That is a real limitation of
`stale_skill_versions` and not a reason to distrust it — nineteen of twenty findings were sound.

**Patch on all fourteen, deliberately uniform.** The changes are three to four months old, and
reconstructing whether a May 2026 edit was a feature or a fix — from the diff alone, with no ticket
behind it — would be inventing a claim about significance nobody can check. A patch says what is
actually known: the content moved after the number was set, and the number is corrected. The
substance is in the table, where it can be read.

| Skill | Version | The change the number now covers |
|---|---|---|
| `/testplan` | 1.2.0 → 1.2.1 | `4764267` — emitted templates rewired off removed register columns |
| `/commands` | 1.0.1 → 1.0.2 | `6cc6fc1` — `/write-a-skill`'s row covers company and standalone skills |
| `/front-gate` | 1.0.0 → 1.0.1 | `9a6be21` company context checks; `8eb4f32` Phase 5 submission gate |
| `/ai-first-engineering` | 1.0.0 → 1.0.1 | `a44f38f` — body attribution credit added |
| `/ingest` | 1.1.0 → 1.1.1 | `336cda3` scope prompt; `4c50890`, `8f2f194` critic fixes |
| `/standup` | 1.0.0 → 1.0.1 | `b4e7365` staleness threshold from `preferences.md`; three earlier edits |
| `/add-project` | 1.0.0 → 1.0.1 | `4c50890` — +92 lines |
| `/add-system` | 1.0.0 → 1.0.1 | `4c50890` +92 lines; `28f1f96`, `25b6f42`, `2959811` |
| `/go-nogo` | 1.0.0 → 1.0.1 | `4c50890` `FORMATS.md` extraction; `a1e7af8`, `014805e`, `5051e79` |
| `/deploy` | 1.0.0 → 1.0.1 | `33d9aca`, `014805e` — critic rounds |
| `/diagnose` | 1.0.0 → 1.0.1 | `a1c1e94` — metrics tracking, +27 lines |
| `/idea` | 1.0.0 → 1.0.1 | `2959811` company-aware paths; `a251212` Jira ID mapping |
| `/lookup` | 1.0.0 → 1.0.1 | `1b01c97` SEC/PERF/INC IDs; `a1c1e94` |
| `/push-standards` | 1.0.0 → 1.0.1 | `17eb3f0` — lang-rules layer |

**No skill file is touched.** Only `manifest.json` moves, so no skill directory changes and this
commit creates no new stale findings of its own. It is also not a portfolio sweep under
`/skill-health`'s own definition — a sweep touches ten or more skill *directories*, and this touches
none.

- **`forge_version` 4.9.5 → 4.9.6.** Renumbered from 4.9.4 on merge — #76, #75, #74 and #77 all
  landed first, taking 4.9.3 through 4.9.5. The number is sequential by merge, not by when the
  work was done. The fourteen skill bumps below are unaffected: none of those merges touched
  any of the fourteen.

---

## v4.9.5 — 2026-09-08

**A standing Amber is a check the reader learns to skip.**

`write-ord` 2.1.0 carries `version: 2.1.0` in its `SKILL.md` frontmatter, deliberately and at the
maintainer's instruction: the skill is published to `glensanders-gdev/skills`, where
`manifest.json` does not travel with it, so a reader of the public artefact has no other way to
tell which version they hold. `/skill-health` reported that Amber and recommended deleting the
line — a recommendation that contradicted the instruction, on a file that is now public, with the
reason recorded only in a commit message.

The exception belongs in the check, not in the skill. `/skill-health` 1.7.0 gains
`skill-health/EXCEPTIONS.md`, a declared-exception register, and `write-ord`'s row is its first
and only entry.

**An exception lowers a finding's severity. It never removes the finding from the report.** A
suppressed check is a check nobody can audit: the reader loses the ability to tell an exception
that was granted from one that was never noticed, and the grant goes invisible the moment its
author moves on. Every exempted finding is still produced, still listed, and still carries its
reason and grant date — at ℹ️ Info instead of ⚠️ Amber.

**Every row carries an invariant, re-checked on every run, and a broken one is 🔴 Critical.** An
exception is relief from a *finding*, never from the failure the finding exists to catch. A row
with nothing left to check is not an exception, it is a deletion. `write-ord`'s invariant is that
its frontmatter version equals its manifest version; where those diverge, the report ranks it
above the Amber it was granted against, and recommends correcting the **frontmatter** —
`manifest.json` stays authoritative, and deleting the line would strip a version a published
skill needs. That is the opposite instruction from the one an unexempted skill gets, and both are
the same rule: one source of truth, and where a second copy is unavoidable it is a copy, never a
claim of its own.

**Granted in one place only.** An exception is per-skill and per-check — never portfolio-wide,
never by category, never by wildcard, and never by a marker inside the file being audited. A
check that needs exempting everywhere is a wrong check, and the fix belongs in the check.

`FORMATS.md` had no home for `frontmatter_versions` at all — the tally existed with nothing to
render it into — and still carried a `Version mismatches (SKILL.md version != manifest version)`
section left over from before v4.1.0, when a mismatch was the finding and mere presence was not.
The Amber table is added, the stale section is replaced by the declared-exception and stale-row
tables, and drift on an exempted skill gets its own Critical section.

- **`/skill-health` 1.6.0 → 1.7.0** — `EXCEPTIONS.md` added and read in Phase 1; three new checks
  (broken invariant 🔴, granted exception ℹ️, stale row ℹ️); tallies `declared_exceptions`,
  `broken_exceptions`, `stale_exceptions`; six Failure Modes rows; two Rules; `FORMATS.md`
  sections as above.
- **Codex-native `skill-health` reviewed, unchanged, hash refreshed.** The parity gate holds the
  override for review whenever its shared source moves, which is what it is for. Reviewed and left
  alone: the Codex override audits the *plugin*, and the register it would inherit exists to guard a
  rule the plugin does not have — `manifest.json` as the sole source of a skill's version. Codex
  skills carry no version in frontmatter, the override checks none, and its own Rules already refuse
  to read Forge's upstream manifest as the plugin's. An empty second register for an absent rule is
  worse than no register.

- **`forge_version` 4.9.4 → 4.9.5.** Renumbered from 4.9.1 on merge — #76 and #75 landed first,
  taking 4.9.3 and 4.9.4. The number is sequential by merge, not by when the work was done.

---

## v4.9.4 — 2026-09-08

**Both gate skills said what to do when a document fails. Neither said what to do when the *review*
fails.**

`/review-brd` and `/review-ord` were the last two skills in the portfolio with no `## Failure Modes`
section — surfaced by `/skill-health`, and the reason they were missed is instructive: both cite
`GATE-PROTOCOL.md`, which already handles the obvious cases. Unreadable sources, a stale extract, a
pack that disagrees with it, a refusal nobody has the authority to exercise — all four were covered,
which made the skills look complete. What neither file covered is everything the protocol has no
view of.

**The extract can be unreproducible, and nothing said so.** `tools/build-review-criteria.py` stamps
a ⚠️ dirty-working-tree warning into `CRITERIA.md`'s provenance line when it is generated from
uncommitted pack state — the extract then corresponds to no committed version and cannot be
reproduced. Both skills now prefer the live pack in that case and, where the extract is the only
source, record in *Assessed against* that the bar itself is unreproducible. A review whose criteria
cannot be reproduced is not a conformance review; it just looks like one.

**The reviewer who authored the document.** §8 names *"a named independent reviewer on every ORD,
who did not author it"* as its highest-value Tier 1 control and its absence as the cause of silent
defect survival — which is the reason both skills exist. Neither said what to do when the reviewer
*is* the author. They now run the review and record the non-independence in the *Reviewer* line: an
unmarked self-review is the exact condition the record exists to make countable.

**The skill can be the defect.** Both Rules sections already said the standard wins where the two
disagree. Neither said what that means operationally when the pack defines an item the skill does
not name — a BH-11, a renumbered §7.1. Verdict every item the pack defines, report the ones the
skill does not name, and treat the skill as out of step rather than the document.

Also added, per skill: a wrong document type submitted to the wrong gate (stop, never map items
across bars); a document authored to a different pack revision (name both — a verdict is meaningful
only against a named bar). For `/review-brd`, a BRD with no objectives at all, and the case where
every absence is declared with an owner and a date, which makes the bar unfailable without the two
limits. For `/review-ord`, an ORD with no KPP-bearing requirement, where §5's tier rule has no input
and a declared tier is underivable rather than acceptable by default; a §7.3 item present while the
demand it displaced is absent, which is one defect and one verdict, never a gap; a characteristic
missing from §3, which fails OH-1 and is never satisfied by a §3.10 Coverage Gaps row, because that
table collapses **sub**-characteristics and all nine characteristics appear regardless.

**No criterion moved into either skill.** Every row cites the pack or the protocol and states only
what the skill does when a condition fires — the § *What this file is not* boundary in
`GATE-PROTOCOL.md`, applied to the tables that sit beside it.

- **`/review-brd` 2.0.4 → 2.1.0** — 12-row `## Failure Modes` table.
- **`/review-ord` 2.2.2 → 2.3.0** — 14-row `## Failure Modes` table.
- **`forge_version` 4.9.3 → 4.9.4.** Renumbered from 4.9.2 on merge: #76 landed first, taking
  4.9.3, and carried `review-brd` to 2.0.4 and `review-ord` to 2.2.2 — so the bumps below are
  measured from those, not from 2.0.3 and 2.2.1.

---

## v4.9.3 — 2026-09-08

**The BRD standard is Approved, and the three skills that carry it now say which revision they
carry.**

Pack v1.13 moves `write-brd/STANDARD.md` from *Draft for review* to **Approved** and regenerates
both review criteria extracts against pack commit `ac32d882c846`. The content change landed in
`77d3110`; the version numbers did not, which left three skills claiming a revision they no longer
carried — the `stale_skill_versions` condition `/skill-health` exists to catch, and the reason it is
Amber rather than cosmetic: the number is a claim that nothing changed, and it was wrong.

**Stamp-only, so patch on each.** The same treatment the v4.7.x entry gave `review-brd` 2.0.0 → 2.0.1
and `write-brd` 1.1.1 → 1.1.2 for exactly this shape of change. Nothing in any skill's instructions
moved; what moved is the revision of the bar they apply, and a reviewer reading a report needs the
extract's stamp and the skill's version to agree about which one that was.

- **`/write-brd` 1.2.0 → 1.2.1** — `STANDARD.md` at pack v1.13, status Approved.
- **`/review-brd` 2.0.3 → 2.0.4** — `CRITERIA.md` regenerated at pack v1.13.
- **`/review-ord` 2.2.1 → 2.2.2** — `CRITERIA.md` regenerated at pack v1.13.
- **`forge_version` 4.9.0 → 4.9.3.** 4.9.1 and 4.9.2 are claimed by the `/skill-health`
  declared-exceptions and gate-failure-modes branches, both open in parallel. This entry is older
  work than either; the number is sequential, not chronological.

---

## v4.9.0 — 2026-09-08

**`/write-ord` extracted what the source said. It did not ask what an operations team would
have asked.**

The skill was already strong on *form* — the demand-side ban, the status taxonomy, the KPP
split, the scenario axes. It was thin on *discovery*. A source that names three statuses and no
transitions, or an individual transaction and no bulk case, or a charge with no cessation event,
produced a conformant ORD with those questions silently unasked. Fifteen **elicitation lenses**
now sit in `write-ord/REFERENCE.md`, each gated by its own trigger and each constrained to six
governed outputs — a register row *only* where the source carries the tolerance and its evidence,
otherwise a `[TBD]`, a §3.10 gap, an explicit assumption, a decision item, or a referred
requirement.

**A lens finds a question, never an answer.** That is the whole of the anti-invention position and
it is stated once, at the top of the section, rather than repeated per lens. Two lenses run
unconditionally — operational purpose, and the consistency sweep. The other thirteen do not run
without their trigger, and **an inapplicable lens is not a coverage gap** — the same rule the
*(AI)* subsections already follow at §3.

Six traps are named because each is a place where a plausible inference is wrong:

- **Rollback is not reversal.** One is what is true after processing failed; the other is what is
  true after it succeeded and was later undone, with its own trigger, authority, notification and
  billing consequence. A source stating one has not stated the other.
- **A correctly processed rejection is not a failure** — it is a Sunny Day with `Outcome: Adverse`.
  Restated here only as the discovery consequence; the rule itself stays in `tables.md`.
- **Bulk is not individual repeated**, and automation does not remove exception handling.
- **A cross-party consequence is derived**, and derived is not stated — it goes to the affected
  business owner at the gate.
- **An engineering threshold is not a business tolerance.** Keep the technical wording as `Source`
  evidence; carry the tolerance as a `[TBD]`.
- **A defined period is still incomplete without its calendar basis** — timezone, and the holiday
  jurisdiction that decides which days count.

**The repetition the maintainer actually reported was in the skill, not the ORD.** Fourteen of
`SKILL.md`'s rules were verbatim restatements of the *Never* lists in `language.md` and
`tables.md` — the same rule in two independently editable places, which is how the two drift. They
are now named collectively and cited once, and the rules that remain are write-ord's own, grouped
under Process · Authorship · Consolidation · Structure. `SKILL.md` gained two Phase 1 steps, one
Phase 2 step, two Phase 1 Summary blocks and ten failure modes for **+61 lines net** — the rules
trim paid for roughly a third of it, and the fifteen lenses themselves cost `SKILL.md` six lines
because they live in `REFERENCE.md` (+155).

**The Executive Summary is now governed, because that is where the duplication lands.** It was
never in the template, so an author who wanted one wrote it free-hand against §1.1 and §2.1 and
restated them. It is now optional front matter — unnumbered, so no §-reference moves — headed as a
narrative that cites `ORD-NNN` and restates no value, **written last from the register that
exists**, and *omitted* where §1.1 and §2.1 already carry the narrative.

**One shared standard changed: a reported measure now has five parts, not four.**
`reporting.md` § *The measure definition* gains **the clock** — the period boundary and cut-off for
a period measure; the start event, stop event and every excluded interval for an elapsed one. An
elapsed figure with an unstated exclusion cannot be reproduced by anyone who did not compute it,
and that was the gap: the file governed population, rules, lineage and correction, and left the
clock to be assumed. Three class-map rows, four `Never` lines, and the worked example updated to
satisfy its own rule. `/write-prd`, `/write-ac` and `/write-reqs` are patch-bumped
because they consume the pack; `/write-brd` moves for its own reasons, below.

**Structural additions, all appended — nothing renumbers.** A second review round settled six more
changes, and the constraint that shaped every one of them is that `review-ord`'s criteria extract is
generated, pinned to the pack and marked *never hand-edit*. Its § *The demand-side ORD section
template* declares the ORD structure fixed. Inserting a subsection desynchronises a file this skill
does not own, so:

- **§1.6 Operational problem statement.** The BRD's §3 problem is enterprise-level; this is the
  operational drill-down, stated so the solution is unknown. Prose, tracing to `BO-N`, with each
  `OBJ-NNN` naming the problem it closes. **No `PRB-NNN`** — an objective already holds the
  measurable form, and a problem register is that content inverted into a second editable place.
- **§2.5 Target operational state.** §2 has been called *Operational Concept and Impact* throughout
  and contained no operational concept — a reader never saw the end state whole. A view of §2.4,
  outcomes only. **It is deliberately not called "solution vision"**: the name draws solution
  content from every author who reads it, whatever the guidance underneath says.
- **§2.6 Operational actor register.** Users, systems and — the value that was missing — external
  **parties**. Lens 7 findings and every cross-party consequence need a named subject. ID-less: the
  actor name is the key, an actor row commits nothing, and a prefix would cost a namespace every
  sibling must avoid. Governance roles are not actors and go to the header and E2/E3.
- **`IMP-NNN.Treatment`**, a closed three-value scope enum — `Addressed` / `No change required` /
  `Out of scope`. "Targeting vs not targeting" per impact had no home. **The design dispositions are
  refused by name** — *migrated*, *decommissioned*, *extended*, *replaced* each say what becomes of
  an impact, which is the response's answer. `Referred` stays the pointer; a referred impact still
  carries a treatment, because referral is what happens *after* an exclusion. Additive: existing
  rows read `[TBD]` and are not retrofitted.
- **Exclusion authority.** For a named impact, `Treatment` is authoritative and §1.3 is a view of
  it. §1.3 keeps prose for exclusions with no row — populations, geographies, timeframes.
- **Executive Summary and §2.5 divided by rule.** The summary says why, how mature, what is open —
  for someone who reads nothing else. §2.5 paints the operating picture. **The summary never
  describes the operating state**, or the two become one paragraph written twice, which is the
  defect that opened this release.

**Every extension is now declared** in a `REFERENCE.md` deviation table naming what the pack has and
why this document departs. A deviation declared is visible; one carried silently becomes an apparent
defect the first time someone reviews against the pack alone.

**The style problem was multi-author, so the fix had to work without the skill.** Authors write the
register in different voices; `language.md` § *Voice by Altitude* already governs it and nothing
checked. `write-ord` now carries a **worked register extract** — six rows and a matching wrong-form
table, so an author who copies the shape gets the rule right without having read it. It cites
`review-ord`'s full worked ORD and reproduces none of its values. Phase 2 gains a form self-check
that reports rows checked and rows corrected. A standalone human style card was **rejected** — it
would restate `language.md` in a second editable place.

**`STANDARDS.md` was 54% conditional and said so nowhere.** `ai.md` and `reporting.md` are 41,079 of
its 75,541 bytes, and an ORD that is neither AI nor reporting loaded ~10,270 tokens to answer "no"
twice. The parts were already ordered unconditional-first; what was missing was the stop line.
`tools/build-forge-standalone.ps1` now marks both parts *(conditional)* in the contents and emits an
explicit stop before them. **The three-file shape is kept** — a fourth file re-creates the
unreachable-citation failure that shape exists to remove. Whole skill: ~139 KB, ~34,850 tokens,
about a third of the smart zone before any source is read.

**Canonical schemas: two changed, and both are `tables.md`'s.** `IMP-NNN` gains `Treatment`; the
operational actor table is added, ID-less. No ID namespace, scenario value or numbered section
moved, and `IMP-NNN` is used only by `write-ord` and `tables.md` — verified, no sibling skill
affected. The fifteen lenses needed no schema at all.

**A second standard changed in the same train: the BRD anatomy, from a stakeholder review.**
Pack **v1.12** removes two sections and adds one. §10 *Risks* goes to the RAID log, where a risk has
an owner, a status and a review cadence that outlive the document that first noticed it. The
cost–benefit half of §11 goes nowhere, because it was restating §4 — an objective already carries a
baseline, a target and a date, and the benefit *is* the movement between them. **Cost of failure
stays**, since nothing else states it and BH-4 consumes it. §6, an **approving GM register**, splits
approval out of the stakeholder register: interest and authority are different things, and collapsed
together the approver is hard to find at exactly the moment sign-off is chased.

**The finding underneath all three was repetition, and it was structural rather than stylistic.**
The same fact appeared in four sections, and the second copy is always the one that goes stale.
§ *State it once* is the rule that came out of it; the removals are it applied.

Four sections changed shape. §3 opens with **one problem statement** at business altitude, with the
rest of the section as evidence for it. §9 holds **stakeholder** requirements in the BABOK sense and
carries a **routing register** of what it declined — no functional requirements document exists in
this chain, so a functional statement elicited and not routed is simply lost. §12 traces **both
directions**, because tracing downward alone finds an objective with no operational demand and
tracing upward alone finds an objective nobody stated a need against. §10 carries assumptions at
`Unvalidated / Validated / Falsified` and dependencies at `Open / Met / At risk` — and a **validated
assumption moves to the constraint table**, because leaving it at `Validated` keeps a confirmed given
looking provisional to everyone downstream.

Three additions are elicitation rather than structure: six **constraint categories** asked against
with *none found* recorded as an answer, **optional phasing** with a BRD-per-phase recommendation for
a large change, and the **Doc ID** in front matter, assigned at first draft rather than at approval.
`BH-3`, `BH-5` – `BH-7`, `BH-9` and `BH-10` were reworded to read the new shape; no gate item was
added or removed, and the four outcomes are unchanged.

**§2 is now an answer set rather than a paragraph** — the review's opening finding, and the anatomy
was the cause, since it *prescribed* "the business case in one paragraph". Five labelled lines in a
fixed order: **Problem · What will be true · Cost of not acting · Open · Asked of you.** It was also
the document's worst breach of § *State it once* — the worked example's summary carried five values
owned by §4, §10 and §11 — so §2 now carries **no figure of its own** and is written *last, from the
sections that exist*, never from the brief.

**An unfillable label is a finding**, which is what earns the form its place over a paragraph: no
*Asked of you* means no decision was ever established, and no *Cost of not acting* is BH-4 absent,
caught at §2 instead of at handoff. No gate item was added — BH-1 – BH-10 already reach everything §2
summarises.

`/write-ord` 2.1.0 · `/write-prd` 2.7.5 · `/write-ac` 1.6.2 · `/write-reqs` 1.4.2 ·
`/write-brd` 1.2.0 · `/review-brd` 2.0.3 · `/review-ord` 2.2.1 · pack v1.12

---

## v4.8.0 — 2026-09-08

**A skill folder is not the only way a skill is consumed. The standalone requirements skills
now ship as three files that work with no filesystem at all.**

v4.7.5 fixed the citations for someone who copies a skill *directory*. It did nothing for
someone who pastes `SKILL.md` and `REFERENCE.md` into a chat — `standards/tables.md` is exactly
as unreachable there as `~/.claude/rules/requirements/tables.md` was, and the blocked-run rule
added in the same release turns that into a refusal rather than a wrong document.

The standalone build now concatenates the pack into a single **`STANDARDS.md`** beside
`SKILL.md` and `REFERENCE.md`, and the `standards/` directory is gone:

- **Each part keeps the name of the file it came from.** The many inline citations — *"per
  `tables.md`"*, *"where `ai.md` fires"*, *"`tables.md` § Requirement register"* — resolve
  against a section name and are left untouched. Only the path forms are rewritten, which is
  what keeps the prose grammatical.
- **`Fold` absorbs a file the skill already owns.** `/write-brd` shipped a generated
  `STANDARD.md` beside the new `STANDARDS.md` — a one-letter difference in one folder, with no
  way for a reader to know which they had opened. It is now a part like any other.
- Pack-internal links become plain names, since inside one document a link to a sibling file
  resolves to nothing.

Every skill is at most three files and 85–131K — `/write-prd` and `/write-reqs` are two, having
no `REFERENCE.md`. Verified by resolving every name cited in `SKILL.md` and `REFERENCE.md`
against the part headings of `STANDARDS.md`: zero unresolved across all five.

**The Codex plugin keeps `standards/` as separate files.** It installs as a unit onto a real
filesystem and has no paste-into-a-chat mode, so the concatenation buys it nothing. The two
distributions diverge in how the standards travel, which is the generator doing its job rather
than the skills falling out of sync.

Also verified under CRLF: the new here-string is normalised at use, and a build from a CRLF copy
of the script produces byte-identical output. That is the v4.7.8 trap, checked rather than assumed.

---

## v4.7.8 — 2026-09-07

**The last two ambiguous standard citations were not citations. They were positioning
statements wearing a filename.**

`/git-guardrails` and `/security-assessment` were the two rows left in the standalone build
report. Neither skill ever reads the file it names:

- *"These guardrails complement `git-safety.md`, they do not replace it"*
- *"Goes beyond the pre-commit checklist in `security.md`"*

Bundling a six-file pack into each would have been the wrong fix — it implies a read the skill
never performs. The backticked filename was the defect: it offers a path the reader cannot open,
and in the Codex plugin it resolves to nothing under any install. Both now name the ruleset
instead of a file, which reads correctly in Forge, in the standalone and in the plugin.

`/git-guardrails` 1.0.1 · `/security-assessment` 1.0.1. Ambiguous bare standard citations: **0**.

**A cross-platform trap, caught by CI on Windows and not by the local build.** The multi-line
entry in `$BundledPackRewrites` is a here-string, so its line endings follow the checkout —
and `.gitattributes` normalises `global/`, `dist/`, `plugins/` and `project-template/` but not
`tools/`. On Windows the key was CRLF while the text it searched had been normalised to LF, so
`.Replace` found nothing, the rewrite never happened, and the self-containment invariant fired on
five bundled copies. Both sides of every rewrite are now normalised at use, which makes the match
independent of how the script was checked out. Verified by running the builder from a CRLF copy of
itself: byte-identical output. The Codex builder carries no multi-line rewrite key and was already
identical under both.

Both are Codex-native overrides, so `compatibility.json` was restamped after comparing each
variant against the changed source — `/security-assessment` carried the identical line and got the
same edit; `/git-guardrails` names `git-safety` nowhere in its Codex variant. Two hashes moved;
the other fifteen were unchanged.

**Known, not fixed:** the Codex `/test-coverage` relationship table cites `quality-checklist.md`
by bare filename. Same class, but Codex is a full distribution where that file exists, and the row
is a relationship note rather than a read instruction. The standalone build strips that section
already.

---

## v4.7.7 — 2026-09-07

**The Codex plugin cited `~/.codex/forge/rules/` twenty-one times. Nothing has ever created
that directory.**

The path is what a blind `~/.claude` → `~/.codex/forge` rewrite produces
(`tools/build-forge-codex.ps1`). The packs actually land in `references/coding-guidance/`, which
only `$lang-rules` knows about. So every requirements skill in the plugin ran with its authoring
standards unreadable — the same silent failure v4.7.5 and v4.7.6 fixed for the standalone build,
present in the plugin the whole time.

`tools/build-forge-codex.ps1` gains the same `$SelfContainedSkills` stage: the adapted pack is
copied into `skills/<name>/standards/` and all three citation forms are repointed. Copying from
`references/coding-guidance/` rather than upstream means the bundle is already Codex-adapted —
`$raid`, not `/raid`.

Seven skills, not five. `$roap` cites `language.md` and `$grill-me`'s `FRONTIER.md` cites
`common/model-selection.md` through the same dead path; leaving them would have made "the plugin is
fixed" false.

**Cross-skill `../` links are deliberately left alone.** A Codex plugin installs as a unit, so
`$write-brd`'s links to `../review-brd/GATE-PROTOCOL.md` resolve. The standalone bundles that file
because its README offers a single-skill copy; the plugin has no such install path, and the
self-containment invariant that fires for the standalone would be cargo-cult here.

A build check enforces the two things that were actually wrong: no skill names
`~/.codex/forge/rules/`, and every `standards/…` citation resolves beside the skill making it.
`plugin.json` declares `"skills": "./skills/"` and says nothing about the rest of the tree, which is
why the standards sit beside the skill rather than being cited at `../../references/`.

---

## v4.7.6 — 2026-09-07

**The four requirements skills beside `/write-ord` had the same standalone hole, plus two it
did not.**

`/write-prd`, `/write-brd`, `/write-ac` and `/write-reqs` join `$SelfContainedSkills`, each bundling
the `requirements` pack into `skills/<name>/standards/`. Two findings the mechanical fix would have
missed:

- **`/write-brd` cited `../review-brd/GATE-PROTOCOL.md` three times** — a markdown link, so the
  citation scan never saw it, and a cross-skill path resolves in a full install and nothing else.
  `$SelfContainedSkills` entries now carry a `Siblings` list; the file is copied out of the adapted
  output tree and the links repointed.
- **`/write-prd` carried a Forge-internal maintenance note** about `tools/build-review-criteria.py`
  and a `STANDARD.md` extract that deliberately does not exist — fenced `<!--forge-only-->`.

A new build invariant enforces the property rather than the fix: **a self-contained skill may cite
nothing outside its own folder.** Backticked paths, markdown links and `../` references all count;
runtime state under the user's home (an idea folder, a sprint calendar, a company style guide) does
not, being read-if-present and nobody's to bundle. It caught all thirteen escapes on first run,
including one inside the bundled pack — `ai.md`'s pointer to research upstream documents as
deliberately unpublished, now stated without the dead path.

Content fixes, all four skills: an unreadable authoring standard is a blocked run rather than a
degraded one. `/write-prd` also carries `[R-TBD]` on a falsified assumption where no RAID log
exists, matching `/write-ord`.

`/write-prd` 2.7.4 · `/write-brd` 1.1.4 · `/write-ac` 1.6.1 · `/write-reqs` 1.4.1.

**Still open:** two ambiguous bare citations of the `common` pack in `/git-guardrails` and
`/security-assessment`, listed in the build report. The Codex plugin's dead
`~/.codex/forge/rules/requirements/` paths are untouched.

---

## v4.7.5 — 2026-09-07

**`/write-ord` shipped in the standalone distribution citing four authoring standards a
single-skill install never provides. It ran anyway.**

The README offers `cp -r skills/<name> ~/.claude/skills/`. Under that install `/write-ord` lost the
`requirements` pack — and with it the §3 register schema, the modal ban, and two of the three
`Scenario` values, none of which are restated in `SKILL.md` or `REFERENCE.md`. Nothing errored: the
skill produced a plausible ORD with an invented column set. The citations also existed in three
inconsistent forms, of which the most-used (a bare `` `tables.md` ``) resolved from nowhere at all.

`tools/build-forge-standalone.ps1`:

- **`$SelfContainedSkills`** bundles a skill's rules pack into `skills/<name>/standards/` and
  repoints all three citation forms at it. Generated every build, so the copy cannot drift.
  `write-ord` is the first entry; the report names the skills that should follow.
- **Reference resolution** resolves every framework path a shipped skill cites — `~/.claude/rules/`
  and `~/.claude/skills/` through the mapping `install.sh` performs, `rules/` and `standards/`
  against the output tree — and fails the build on a miss. The existing scan checked skill *names*
  only, which is why this shipped. Runtime state under `~/` (a backlog, a token ledger) is the
  user's and is not resolved.
- **Ambiguous bare citations** are reported, not fatal: 21 remain across `/write-prd`, `/write-brd`,
  `/write-ac` and `/write-reqs`, each listed with the pack that would fix it.

`/write-ord` 2.0.1 — an unreadable standard is now a blocked run rather than a degraded one, and
§9.1 / §9.2 carry `[R-TBD]` / `[D-TBD]` where no RAID log exists rather than dropping the row.

**Not fixed here:** the Codex plugin cites `~/.codex/forge/rules/requirements/` for the same four
files, which nothing creates — they ship at `references/coding-guidance/requirements/`. That is a
blind `~/.claude` → `~/.codex/forge` rewrite in `tools/build-forge-codex.ps1` and it is untouched.

---

## v4.7.4 — 2026-09-07

**The Codex plugin was four releases stale and had never received `reporting.md`. Caught by CI on
the v4.7.0–v4.7.3 pull request, not by review.**

`plugins/forge-codex/` is generated by `tools/build-forge-codex.ps1` and its freshness is enforced by
the `parity` job. Its `upstream-manifest.json` read **4.6.4** while the tree was at 4.7.3, so the
first CI run on PR #68 failed with *"Codex plugin output is stale."*

**The consequence was the problem v4.7.0 exists to fix, one layer down.** A Codex user was running
the **pre-convergence** `write-ord` — the generic 11-column register with `Verification` and
`Delivery Agent` — against **post-convergence** review criteria, which is two standards disagreeing
about the same document. That is the exact failure v4.7.0 named and repaired for the Claude side.

### Changed — generated plugin output only

19 files, all emitted by the generator from `global/`. Nothing hand-authored.

- **`rules/requirements/reporting.md` reached the plugin for the first time.** It shipped in v4.7.0
  and was never propagated; the plugin carried only `language.md`, `tables.md`, `ai.md` and
  `README.md`. The adapted copy carries the v4.7.1 AS designations.
- **The `write-ord` 2.0.0 convergence** — the 707-line `REFERENCE.md` rewrite and the 309-line
  `SKILL.md` change.
- **A v4.7.0 cross-link change the plugin never received** — `write-reqs`'s Appendix B → Appendix A
  move, along with the `write-ac`, `testplan` and `review-ord` updates from v4.7.0 and v4.7.3.

Both version stamps now read 4.7.4. `test-forge-parity.ps1` passes: 113 shared skills, 114 Claude
commands, 115 Codex skills.

### Known — the review missed what the gate caught

The pre-push review of v4.7.0–v4.7.2 swept `global/` and `dist/` for residue of the removed register
columns and **never looked at `plugins/`**, despite the plugin's staleness having been flagged
earlier in the same session. **Three generated trees exist — `dist/`, `plugins/forge-codex/` and the
`review-*` extracts — and only two were checked.** The parity gate is doing work the review method
does not. This is the sixth occurrence of the class the v4.7.3 entry names, and the second in which
a mechanical check found what reading did not.

---

## v4.7.3 — 2026-09-07

**Five emitted-template lines still sourced register columns v4.7.0 removed. Found by pre-push
review of v4.7.0–v4.7.2.**

v4.7.0 removed `Verification` and `Delivery Agent` from the ORD register — both response-side, with
the instrument recorded at Appendix D instead — and converged the consuming skills' **prose**
thoroughly: instructions, `Never` lists and failure-mode tables were all corrected. **The output
templates those skills emit were not.**

The sweep was partial rather than deliberate, and the same files prove it. `write-ac/REFERENCE.md`'s
note *below* its table already read "from the ORD's **Appendix D**" while the row *above* it still
read "from the register's Verification". `testplan/SKILL.md` gained the sentence *"a demand-side ORD
carries no `Verification` column"* in the same commit that left four of its own templates reading
one.

**The consequence is worse than a stale comment.** A skill following its own corrected instructions
emitted a table with a column it could not fill — and all five lines shipped in
`dist/forge-standalone/` as well.

### Fixed

| File | Was | Now |
|---|---|---|
| `write-ac/REFERENCE.md` | `[carried from the register's Verification]` | `[carried from Appendix D, or "pending design response"]` |
| `testplan/SKILL.md` ×3 | `[verbatim from register]` / `[verbatim]` | `[verbatim from Appendix D]` |
| `testplan/SKILL.md` ×4 | `[Delivery Agent]` | `[Owner, from the register]` |

Two of the replacements do more than substitute a name, and both follow instructions the skills
already carry:

- **`[Owner, from the register]`** is not a rename of `Delivery Agent`. A demand-side register names
  the **business owner of the tolerance**, never a delivery team — which is exactly why `testplan`'s
  own prose was changed at v4.7.0 from *"Check `Delivery Agent`"* to *"Check `Owner`"*. The template
  now matches it.
- **One `testplan` row now shows `instrument: pending design response`.** v4.7.0 mandated that form
  where Appendix D has not been issued, and no template demonstrated it. A template that never shows
  the pending case produces plans that never use it.

### Known

- **This is the fifth occurrence of one defect class** — a rule correct in prose whose supporting
  structure does not match. Here it is inverted and sharper: the prose was right and the *emitted
  artefact* was wrong. The pack's response to the same pattern was `tools/check-pack.py`; this repo
  has no equivalent check over skill output templates, and a grep for a removed column name would
  have caught all five in one pass.
- **The §3.8 numbering disagreement is unchanged and unresolved** — see v4.7.2.

---

## v4.7.2 — 2026-09-07

**Review criteria regenerated against requirements-documents pack v1.11 — the AI-impact assessment
of the two gates.**

The pack assessed its BRD and ORD handoff gates for AI impact, a question carried across three
sessions and never asked: the AI work to date established *where an AI requirement goes* and never
whether the gates that **admit** and **release** the documents change. **Both gates hold** — no new
gate item, no new section, no change of position — because both are demand-side, and the demand side
is where an AI subject changes least. Everything AI changes is response-side and was routed there at
pack v1.6.

Four pack changes reach the generated extracts:

- **§5** — a tolerance over generated or learned output reaches Committed on its own evidence; the
  absence of an evaluation set is not a bar to it. `review-ord` now checks against this, so a
  reviewer will no longer read a missing evaluation set as grounds for Provisional.
- **OH-15 extended** — where the subject is generated or learned output, the requirement carries the
  obligation attaching to an **incorrect** answer, which is neither an adverse outcome nor a Rainy
  Day.
- **The BRD tolerance-or-figure table** gains a demand/response pair for an evaluation instrument,
  and its Existence test now states that a set which does not yet exist cannot carry a pass mark.
  Reaches `review-brd/CRITERIA.md` and `write-brd/STANDARD.md`.
- **Two §9 limitations** — E4's weaker yield where the subject is generated or learned output, and
  the effort figures deliberately not recomputed for it.

### Changed — generated extracts only

`review-ord/CRITERIA.md`, `review-brd/CRITERIA.md` and `write-brd/STANDARD.md`, regenerated by
`tools/build-review-criteria.py` from pack commit `d2f74eca4885` and stamped with it. **No skill
logic changed.** These files are generated — never hand-edit them; change the pack and regenerate.

### Known — a section-numbering disagreement between this repo and the pack

The pack's §3.8 Functional Suitability carries ISO/IEC 25010's three sub-characteristics —
Completeness, Correctness, Appropriateness. **`write-ord/REFERENCE.md` scaffolds §3.8 as Completeness
plus two ISO/IEC 25059 additions numbered 3.8.2 and 3.8.3**, which collide with Correctness and
Appropriateness, and `rules/requirements/ai.md`'s class map routes accuracy and fairness to §3.8.3 on
that basis.

Both readings are defensible — an ORD arguably carries Completeness only, Correctness being
functional content it declines — so **neither side was changed here.** The pack's new BRD row cites
§3.8 with no sub-characteristic rather than baking a contested number into teaching material.
**Resolve before either side cites the other.**

---

## v4.7.1 — 2026-09-07

**The `reporting.md` standards anchors verified, and one of them was already being cited wrongly.**

v4.7.0 shipped `rules/requirements/reporting.md` with its four standards claims stamped *adopted
from knowledge, not from the standard texts*. All four were checked. **None was wrong, and one
exposed a live defect** — an AS/NZS adoption of ISO/IEC 25012 exists, so `ai.md`'s own rule that an
ISO designation is never cited alone where an AS adoption exists was being broken by its sibling
file.

### Verified

| Claim | Outcome |
|---|---|
| ISO/IEC 25012 supplies the `DAT-NNN` characteristic names | Holds — fifteen characteristics, all names used are among them. Secondary sources only |
| An AS/NZS adoption of ISO/IEC 25012 exists | **It does** — `AS/NZS ISO/IEC 25012:2013`, identical, reconfirmed 2024 |
| ISO/IEC 20000-1:2018 carries the service-reporting clauses | Holds — **clause 9.4 Service reporting**. Read in ISO's own preview |
| DMN's decision / decision-logic separation matches `Required Decision` | Holds — read in the OMG DMN 1.5 specification |

DMN §5.3.1 defines a decision as *the act of determining an output value from a number of input
values, using logic defining how the output is determined* — the split the `BRL-NNN` column was
drafted to hold, confirmed in the primary text rather than assumed.

### Changed — `rules/requirements/reporting.md`

- **Standards of record carry editions and AS designations.** `AS/NZS ISO/IEC 25012:2013`,
  `AS ISO/IEC 25024:2019`, `AS/NZS ISO/IEC 20000.1:2019`, `OMG DMN 1.5`.
- **The `DAT-NNN` bullet's "and the rest" is resolved.** All fifteen 25012 characteristic names are
  listed, which is what makes *never coin a data quality term* mechanically checkable instead of a
  gesture at a paywalled list.
- **The stamp is rewritten as verified**, recording what was **not** read as plainly as what was —
  three named consequences, not a clean tick. The ISO texts are paywalled and were not purchased.
- **Three `Never` items added** — cite the AS designation where one exists; never cite
  ISO/IEC 20000-1:2018 without Amendment 1:2024; the fifteen names are the whole list.

### Recorded — two findings that were not claims

- **ISO/IEC 20000-1:2018 has been amended** (`/Amd 1:2024`). A document citing the 2018 edition bare
  cites a superseded state of the text.
- **The Australian designations are not uniform.** `AS/NZS ISO/IEC 25012:2013` and
  `AS/NZS ISO/IEC 20000.1:2019` are joint; `AS ISO/IEC 25024:2019` is Australian only. The 20000
  series uses a **dot** before the part number where the ISO original uses a hyphen. Each
  designation is checked, never inferred from its sibling.

### Known

- **Open Decision 2 is narrowed, not closed.** 25012's normative definitions were not read, the
  inherent / system-dependent split is unresolved between sources, and only 20000-1's front matter
  was read rather than clause 9.4's requirements. The bar stands: no document claims conformance to
  25012 or 25024 until the characteristic list is read in the standard.
- The requirements-documents pack cites none of these anchors, so `review-ord/CRITERIA.md` is
  unaffected and remains current against pack v1.10.

---

## v4.7.0 — 2026-09-07

**`write-ord` converged onto the demand-side ORD standard, and the requirements rules pack gained a
fourth file.**

Forge carried two ORD standards that disagreed. `write-ord/REFERENCE.md` held a generic template with
an 11-column register, `Verification` and `Delivery Agent` columns, and §6/§8 scaffolded for staffing
and infrastructure. `review-ord/CRITERIA.md` — generated from the requirements-documents pack — held
a demand-side standard with a 7-column register, a Committed/Provisional/Assumed status taxonomy,
§6 and §8 declared out of scope, and Appendices A–D that `write-ord` never authored. Documents
written by the skill were reviewed against criteria the skill had never been told about.

`write-ord` now authors what `review-ord` reviews.

### Changed — `write-ord` 1.5.3 → 2.0.0 (breaking)

- **Demand-side rule is now the skill's first statement.** The ORD carries quantified business
  tolerance and never the technical target that satisfies it. Phase 1 rewrites source-stated
  technical targets into tolerances and reports the rewrites at the gate; a target whose tolerance
  cannot be recovered is a gap, not a requirement.
- **Register schema replaced** — `ORD# · Requirement Title · Business Tolerance · KPP · MoSCoW ·
  Status · Owner · Traces to · Source`. `Requirement Title` is new and active verb-first per the
  existing `language.md` voice rule. `KPP` moves from an inline prefix to a column; `[AI]` stays a
  prefix. `Delivery Agent`, `Operational Owner`, `Timing` and `Verification` are **removed** — each
  is response-side, and stating one pre-empts the design review the document exists to inform.
- **Status taxonomy and document tier adopted** — Committed / Provisional / Assumed, with the tier
  set by the weakest status on any KPP-bearing requirement.
- **KPPs carry threshold and objective as two labelled values.**
- **§6 and §8 numbered and left empty** — staffing and infrastructure are out of scope; content
  falling there is referred, never omitted.
- **All nine 25010 characteristics now always appear.** The coverage-gap collapse rule was narrowed
  to sub-characteristic level, which is what it always meant — a missing characteristic heading is
  invisible to a reviewer, thirty empty sub-characteristic tables bury the document.
- **New registers:** operational objectives (`OBJ-NNN`, with baseline/target/target-date), scenarios
  (`SCN-NNN`), impacts (`IMP-NNN`), referred requirements (`REF-NNN`), business rules (`BRL-NNN`,
  conditional), data elements (`DAT-NNN`, conditional).
- **Appendices realigned to the standard** — A traceability (with `Proposed AC`, `Capability`,
  `Epic`, `PRD#` written back), B assumptions, C referred requirements, D conformance to the design
  response, E interface detail, F scenario catalogue, G business rules, H data elements.
- **Conformance claim corrected.** The header claimed `ISO/IEC Standard: 25010:2023`. The ORD is not
  an ISO document type at all — it is JCIDS heritage. It now claims **ISO/IEC/IEEE 29148:2018**
  (stakeholder and system requirements), *organised by* 25010:2023 at §3.
- **REFERENCE.md 732 → 466 lines.** The register schema was repeated in ~30 sub-characteristic
  stubs; it is now stated once and the subsections are a map. That repetition was the reason a
  column change had to touch forty tables.

### Added — `rules/requirements/reporting.md`

Fourth file in the pack, conditional like `ai.md` and independent of it. Fires where a change
creates, alters or retires a measure somebody reports. Supplies the four-part measure definition
(population · rule set and version · lineage · correction path), the `DAT-NNN` schema, a class map
routing reporting requirements into existing §3 subsections, reconciliation rules, and the competing-
methodologies procedure. Anchored to **ISO/IEC 25012** / **25024** (data quality) and
**ISO/IEC 20000-1:2018** (service reporting), with **OMG DMN** and **SBVR** behind the business-rule
register. Carries an `ai.md`-style verification stamp: the anchors were adopted from knowledge, not
from the standard texts, and the stamp says so.

### Changed — `rules/requirements/`

- **`tables.md`** — demand-side register schema; objective, scenario, business-rule, impact and
  referred-requirement schemas; `OBJ`/`BRL`/`SCN`/`IMP`/`REF`/`DAT` namespaces; assumptions gain a
  mandatory `Confirm by`; coverage-gap collapse narrowed to sub-characteristic level.
- **Scenario gains a second axis rather than a fourth value.** `Outcome` (Favourable / Adverse)
  applies on a Sunny Day only. A determination that runs correctly and returns bad news is not a
  Rainy Day — condition and outcome are orthogonal, and a fourth `Scenario` value would have
  conflated them. A determination requirement carrying only a Favourable row is now incomplete.
- **`language.md`** — new § *Demand, not design*. The INCOSE *Guide to Writing Requirements* is
  recorded under the existing `shall` deviation, which previously named 29148 alone and silently
  extended to the more prescriptive source. ISO/IEC/IEEE 24765 adopted as the vocabulary anchor.

### Changed — downstream consumers

- **`write-ac` 1.5.2 → 1.6.0.** Reads the new register; carries both labelled KPP values; takes the
  verification instrument from Appendix D and writes `pending design response` where it is not yet
  issued. `Proposed AC` in Appendix A is explicitly the author's input, not an assigned `AC-NNN`.
- **`testplan` 1.1.0 → 1.2.0.** Triages on the measurement population inside the tolerance plus
  Appendix D, instead of a `Verification` column that no longer exists. A pending Appendix D is the
  expected pre-response state, not a defect.
- **`write-reqs` 1.3.1 → 1.4.0.** The joint PRD+ORD cross-link lived at "ORD Appendix B — PRD
  Cross-Link". Appendix B is now the assumption register, so the link moved to the **`PRD#` column
  of Appendix A — Traceability**, which already holds the row's up-link and its written-back
  downstream links. A standalone ORD leaves the column empty rather than omitting an appendix.
- Both `write-ac` and `testplan` read a pre-convergence ORD as the same register and do not rewrite
  the source document.

### Changed — the pack, and the review side (pack v1.9 → v1.10)

`review-ord/CRITERIA.md` is a generated extract, so the review side was updated by revising the pack
and regenerating — never by hand-editing the extract.

- **Pack v1.10** adds `Requirement title` to the register schema and the worked example; adds
  **OH-14** (operational objectives with a baseline) and **OH-15** (scenario coverage including the
  adverse outcome) as supporting gate items; extends OH-11 where a reported measure changes; adds a
  rule that a competing methodology is never recorded as an assumption; and adds **Appendix E**, the
  scenario catalogue. The gate is now fifteen items; the seven bar items are untouched.
- **The business-rule dead end got a third exit.** §7.1 offered two outcomes where no functional
  requirements document exists and called both bad. It now names a third and prefers it where a
  referral has no recipient: the ORD **may** carry a rule register provided the carry is
  **declared** as a deviation. **The defect is silence, not carrying** — a review fails undeclared
  functional content and passes declared content, recording in both cases that the chain lacks a
  functional requirements document. This resolves the conflict the convergence had otherwise created
  between `write-ord`'s Appendix G and the pack's refer-it-instead position, without reversing the
  pack's reasoning.
- **`review-ord` 2.1.0 → 2.2.0** — verdicts OH-1 – OH-15; checks the OH-12 inline provenance
  (`Ver`, status, owner, confirm-by travelling with a proposed criterion), OH-14's baseline rule,
  OH-15's adverse-outcome substance, and assesses carried business rules on their *declaration*
  rather than their presence. Scans the assumption register for a methodology conflict filed as an
  assumption.
- **`review-brd` 2.0.1 → 2.0.2** and **`write-brd` 1.1.2 → 1.1.3** — **stamp only**; the BRD
  material did not move.

### Corrected during implementation

- **`Ver` was wrongly dropped** from the register in the first convergence pass. It is the
  requirement's own version and it carries the §6.2 inline provenance that travels with a proposed
  acceptance criterion — restored.
- **`Traces to` was wrongly added** as a register column. Traceability lives once, at Appendix A;
  carrying it in both places is the restatement the view rule forbids — removed.
- **`Operational Owner` was dropped rather than added**, reversing the review's earlier
  recommendation. The operating model is the design response's to specify, so naming who runs a
  requirement in production is the same pre-emption as stating an RTO.
- **Scenarios gained a second axis rather than a fourth value**, for the reason recorded above.

### Known

- **The standards anchors added by `reporting.md` are unverified** against their published texts —
  ISO/IEC 25012's characteristic list, whether an AS/NZS adoption of it exists, 20000-1's service
  reporting clauses, and DMN's decision separation. The stamp in that file records exactly what was
  and was not checked. No document claims conformance to them until they are.
- **The worked example's scenario catalogue covers three of seventeen requirements**, with the
  remainder declared as a gap. It demonstrates the form, not full coverage.

---

## v4.6.4 — 2026-09-02

**The review-criteria extracts were five pack revisions stale.**

The committed extracts were stamped pack **v1.4**; the pack is at **v1.9**. Only whoever holds the
pack can see this — `build-review-criteria.py --check` skips where the pack is absent, so CI has
been passing over it. Regenerated against pack v1.9 (`719eecb78e35`).

### Changed — regenerated extracts

- **`review-ord` 2.0.0 → 2.1.0.** The substantive change: +201 lines of AI-component criteria.
  A phrasing-to-section map for learned or generated behaviour (25059 sub-characteristics landing in
  existing §3.x rows — no section added, none renumbered); the demand/response boundary for an
  evaluation threshold (the ORD names the **population**, the design response draws the set, picks
  the scorer and sets the pass mark, recorded at Appendix D); where a model or provider dependency
  lands and when it lands nowhere; and an EU AI Act Arts. 9–15 + 50 → ORD section map. §9 is renamed
  *Trade-offs, risk and dependencies*.
- **`review-brd` 2.0.0 → 2.0.1** and **`write-brd` 1.1.1 → 1.1.2** — **stamp only.** Both content
  hashes are byte-identical across v1.4→v1.9 (`397b4a4489d959ef`, `9d3e57310592cd19`); the BRD
  material did not move. Patch bumps because the directories changed and `/skill-health` compares
  directory mtime against the version's commit date.

### Known

- **The pack HEAD is untagged.** Earlier extracts stamped `(tag v1.4)`; v1.9 stamps a bare commit,
  so the extracts now cite a commit no tag resolves. Tag the pack at v1.9 and regenerate to restore
  the tagged reference.
- **`write-ord/REFERENCE.md` §9.2 holds the assumption register; the pack's anatomy puts it at
  Appendix B.** Pre-existing divergence, not introduced here, and untouched by this regeneration.

---

## v4.6.3 — 2026-09-02

**`/prototype`'s variant switcher exempted itself from the accessibility it depends on.**

`ui-prototype.md` step 4 reasoned that because the floating switcher is gated out of production, it
carries "no conformance obligation of its own". True about shipping, and it contradicted step 5 one
paragraph later: where the surface is public-facing, the evaluation includes participants with
disability — and the bar is the only way to reach a variant. The exemption gated those participants
out of the study the same skill mandates.

### Changed — `prototype` 2.1.1 → 2.2.0

- **The exemption is narrowed to what is actually true.** Never shipping discharges the switcher's
  *shipping* obligation, not its *operability* one. Step 4 now says so and points at the floor.
- **New § Switcher operability** — five checks, none needing a tool: real `<button>` arrows,
  accessible names on both, an announced variant change (focus move or live region, chosen
  deliberately), 24×24 CSS px on the bar's own controls, and a visible focus indicator. Explicitly a
  floor and not an audit — the rest of WCAG remains the rewrite's, per the skill's existing position.
- **SC 1.4.13 Content on Hover or Focus (AA) added to the structural screen.** A hover-revealed
  primary affordance is an affordance decision in the same class as 2.5.7 Dragging Movements, which
  the table already carried.
- **Matching anti-pattern:** never hand over a switcher a participant with disability cannot drive.

The variant-set position is unchanged and was already correct — screen the structure, audit the
rewrite. The fourteen existing SC numbers and levels were verified against WCAG 2.2 and none moved.

---

## v4.6.2 — 2026-08-24

**`setup.sh` wrote company skills into the Forge repository.**

`/add-company` bundles 17 Forge skills into the company repo so a teammate without Forge still has
them, and `setup.sh` copies them to `~/.claude/skills` and `~/.claude/commands`. Forge's `install.sh`
symlinks both of those paths into the Forge repository — so on a machine with both installed, the
copy wrote straight into the Forge working tree. Verified against the live `nbn` repo before the fix:
11 of the 17 names matched live Forge skills and were overwritten with older copies, and 6 carried
pre-rename names (`pii-check`, `style-check`, `company-sync`, `tool-add`, `tool-check`,
`knowledge-onboard`) that landed as new untracked directories with no `standalone:` key — which
throws `build-forge-standalone.ps1` for every skill, not just those six.

### Fixed

- **`setup.sh` skips the bundle where Forge is installed.** A symlink at `~/.claude/skills` or
  `~/.claude/commands` is the signal that Forge owns those names, and the bundle is redundant there
  by construction — it exists for the machine that has no Forge. The template in
  `add-company/SKILL.md` § `setup.sh` now guards on it and says why.
- **A second bug, found by running the script rather than reading it.** Step 1 ran
  `ln -sfn "$REPO_DIR" "$CLAUDE_DIR/companies/$COMPANY_NAME"`. Where a company repo was
  initialised *in place* it already **is** that path, so `ln` saw an existing directory and created
  the link inside it — `companies/[name]/[name]` pointing at its own parent, which then gets
  committed to the company repo. Step 1 now resolves the target and skips when it already matches.
- **Verified end-to-end**, not by reading: the live `nbn` `setup.sh` was patched and run twice, the
  self-referential link did not reappear, and the Forge working tree came out byte-identical to
  before the runs.

### Added

- **§ Company Skills states what the bundle is** — copies of Forge skills for the no-Forge case, not
  company-authored skills — and that Forge's copies are canonical wherever both are present.
- **A rename rule.** A bundled directory keeps the name it was copied under; renaming the skill in
  Forge does not rename it in the bundle, so a stale name installs as a *new* skill on a no-Forge
  machine and shadows nothing. It fails silently, which is why it survived six renames.
- Two `Never` rules and a failure-mode row covering the symlink case.

### Known — outside this repository

The live `nbn` company repo carried all six stale names and all 17 bundled copies had drifted from
their Forge originals. Renamed and re-bundled there in its own local-only repository; that work is
not part of this commit and is not published.

---

## v4.6.1 — 2026-08-24

**The prototype's accessibility finding now has somewhere to land.**

v4.4.0 made `/prototype` capture the winning variant's structural accessibility constraints. It did
not say where they go, so `/write-prd` read them and synthesised them into prose — and under
`rules/requirements/tables.md` a binding statement written as prose is the defect that ruleset exists
to prevent. A capture with no consumer is theatre.

### Changed

- **Structural accessibility constraints become `CON-NNN` rows.** `/write-prd` § Solution Constraints
  already defined a demand-side given as "regulatory / contractual / business mandate, with its
  source" — which is exactly what an accessibility floor fixed at variant selection is. Phase 1 step 5
  now says so when it reads `/prototype/UI.md`, the section carries a worked `CON-NNN` example
  (reflow to 320 CSS px, SC 1.4.10, marked structural), and a new bullet draws the line: structural
  constraints bind and carry an ID; implementational accessibility — contrast, names and roles, live
  regions — is ordinary delivery work owned by `/accessibility`.
- **`ui-prototype.md` step 6 names the destination** rather than saying "the PRD inherits it".
- **`/prototype` SKILL.md gains the enforcement surface.** A `Never` rule against handing over an
  unscreened variant set, plus two failure-mode rows — set not screened, and winner's constraints not
  captured. The parent skill is what an agent reads first; the method file is a link away.
- **`/accessibility` 1.0.0 → 1.0.1 — Forge Integration Points now lists `/prototype`.** The cross-reference was
  one-way: the prototype pointed at the skill, and the skill did not know the stage existed.

### Not changed, deliberately

- The Logic Prototype branch — layout is not its question.
- `write-ord/REFERENCE.md` §3.7.1's unpinned "WCAG level" — correct, jurisdiction varies. Line 46 was
  the defect and v4.4.0 fixed it.
- Downstream coverage was already in place and needed nothing: `qa-plan` mandates the accessibility
  checklist for any UI feature and forbids omitting it, and `tdd` routes pure layout changes to an
  accessibility check.

---

## v4.6.0 — 2026-08-24

**`/write-a-skill` asks where the skill belongs before it asks anything else about publication.**

The skill knew about two outcomes — a Forge skill, or a Forge skill that also publishes. It had no
word for the third, even though `/add-company` has scaffolded `~/.claude/companies/[name]/.claude/skills/`
since it was written. An author writing something company-specific was walked through Forge's
manifest, changelog, README and command table, all of which are public.

- Step 3 is now a destination question — Forge, company, or standalone — put to the author, never
  inferred from the skill's topic. It settles the file location, the registries to update, and
  whether the text becomes public.
- The destination sets `standalone:`; the author is no longer asked both questions. Unsure between
  Forge and Standalone resolves to Forge, as before.
- A company skill lands under `~/.claude/companies/[active]/.claude/`, carries no `standalone:` key,
  and enters none of Forge's registries. `[active]` is resolved from `active_company` rather than
  assumed — an unset or ambiguous value stops and asks.
- The whole destination fork is fenced `<!--forge-only-->`. The published copy of the skill, if it
  is ever shipped, has one destination and asks nothing.

**A whole-line `forge-only` fence no longer splits a published table.**

`build-forge-standalone.ps1` removed the fenced span but not the newline it sat on. In prose the
leftover blank line was hidden by the existing `\n{3,}` collapse; where the fenced line was a table
row, the table split in two — silently, in the public repository. `/handoff` and `/standup` were
both shipping broken tables.

- Fence stripping is now two passes. A fence occupying whole lines takes its trailing newline with
  it; an inline fence leaves the surrounding sentence's newline alone. The line-anchored pass is
  guarded against stepping over a later fence to find a line-ending close.
- 6 stray blank lines removed across 5 published skills. No content changed.

**`/skill-health` audits the two version numbers nothing was checking.**

Parity checks that the Forge and Codex manifests agree with *each other*, never that an edited
skill was bumped at all. And every standalone check read `dist/`, so a published tree a release
behind stayed invisible — `dist/` matched source the whole time it was stale.

- `stale_skill_versions` compares the commit that set a skill's current version against the most
  recent commit touching its directory. Later directory, stale version. ⚠️ Amber.
- **Portfolio sweeps are excluded** — a commit touching 10 or more skill directories is
  mechanical, and counting it would bury real findings under the whole portfolio. Without the
  filter the check fires on 109 of 113 skills; with it, 17. The skipped sweeps are reported, not
  hidden, so the exemption stays reviewable.
- `publication_lag` and `published_skill_drift` compare `dist/` against the published repository
  itself — read live via `gh`, else from `.standalone-sync`'s `origin/main` with its fetch date
  stated. No fetch, no network write; the audit stays read-only.
- Where the published state cannot be read, the check reports `publication_unverified` rather
  than rendering an empty table. A check that passes silently when it could not run is worse
  than no check.

`/skill-health` v1.5.0 → v1.6.0, `/write-a-skill` v1.6.0 → v1.7.0.

---

## v4.5.0 — 2026-08-24

**The standalone distribution becomes visible to the skills that maintain it.**

The published repository could not answer "which version of `/tdd` is out there?" — its manifest
carried a release number and nothing per skill. And nothing told an author editing a skill that
the change reached a public audience; the `standalone:` key recorded the decision but no index or
skill surfaced it.

- `dist/forge-standalone/manifest.json` now carries a `version` per skill, read from the source
  registry. The build fails if a shipped skill is absent from that registry, so a published skill
  can never lack a version.
- `/skill-health` audits the distribution: shipped / held / unmarked counts, ship-set drift where
  the `standalone:` flag disagrees with the committed tree, published version drift, and staleness.
  An unmarked skill is **Critical**, not Amber — it blocks the build for every other skill.
- `/write-a-skill` asks for `standalone:` as a numbered step rather than leaving the build to fail
  later, and states plainly that `true` means the text is published publicly.

`/skill-health` v1.4.1 → v1.5.0, `/write-a-skill` v1.5.0 → v1.6.0.

---

## v4.4.0 — 2026-08-24

**Accessibility moves upstream in `/prototype` — from the rewrite to the variant choice.**

A UI Prototype exists to decide layout, information hierarchy and primary affordance. A subset of
WCAG 2.2 A/AA is *determined by exactly those three things* and cannot be retrofitted during
Implementation without discarding the decision the prototype was run to make. The skill previously
deferred all accessibility to the rewrite, so a variant could win on appearance and arrive at
Implementation structurally unable to reach AA.

### Added

- **`prototype/ui-prototype.md` § Structural accessibility — decided here, not later.** Fourteen
  A/AA criteria that follow from the layout choice — 1.3.1, 1.3.2, 1.4.1, 1.4.4, 1.4.10, 1.4.12,
  2.4.3, 2.4.6, 2.4.11, 2.5.7, 2.5.8, 3.2.3, 3.2.4, 3.2.6 — each with what the layout determines.
  Framed as a **screen over the variant set, not an audit of the spike**: auditing throwaway code is
  the effort the prototype method exists to avoid. `/accessibility` still owns everything else.
- **The Australian floor, stated once and generically.** WCAG 2.2 Level AA is the minimum for any
  public-facing digital service in **either** sector — DDA 1992 s.24 via the AHRC's April 2025
  guidelines — and is mandated for Commonwealth entities by the DTA's Digital Experience Policy
  (effective 1 January 2025). A procurement clause citing **AS EN 301 549:2024** names WCAG **2.1**
  and does not discharge that. No Australia-only section was added: the criteria are WCAG, which is
  jurisdiction-neutral.
- **Step 5 gains a participant requirement.** Where the surface is public-facing, the variant
  evaluation includes participants with disability — the DTA Digital Inclusion Standard requires
  co-design and usability testing with diverse user groups, and for everyone else it is the cheapest
  evidence against a DDA claim. A set judged only by a product owner and a designer was chosen the
  way the standard says not to choose it.
- **`/prototype` UI.md findings-note template gains § Structural Accessibility Constraints**, so
  step 6's capture has somewhere to land and the PRD inherits a known constraint rather than an
  Implementation surprise.
- Four `Never` rules: no drag-only primary affordance without a single-pointer alternative (2.5.7);
  no colour as the sole hierarchy mechanism (1.4.1); no switcher that obscures the variant or claims
  its keys; no full WCAG audit on throwaway variants.

### Changed

- **The switcher is now specified as a measurement instrument.** It ships nowhere, so it carries no
  conformance obligation — the file was right about that — but a fixed bottom-centre bar manufactures
  a 2.4.11 failure that belongs to the harness, and a global `←`/`→` binding swallows the keys any
  listbox, tablist, radio group, slider or screen-reader browse mode inside the variant needs. Both
  are now constrained.
- **Step 2 screens candidates.** A variant that cannot reach WCAG 2.2 AA without changing its layout
  is not a candidate — discard it before the human sees it, or record why it is shown anyway.
- **The *What carries forward* table splits accessibility** into *structural* (decided at prototype,
  inherited by the PRD) and *implementational* (contrast, names and roles, live regions, error
  handling — still the rewrite). The single undifferentiated word hid the distinction.
- **Design-system rule extended** — a mature system already ships the conformant behaviour; a
  government or GBE surface reuses the relevant government design system for the same reason.

### Fixed

- **`skills/write-ord/REFERENCE.md:46` named WCAG 2.1 AA** under Interaction Capability — one release
  below the Australian floor and below the `accessibility` skill's own 2.2 AA baseline. An ORD
  authored from that reference understated the legal minimum. Now 2.2 AA. §3.7.1 already said
  "WCAG level" without pinning a version, which is correct and is unchanged.

### Knowledge base

- **`knowledge/company/acronyms.md`** — AHRC, AS EN 301 549, DDA, DTA, WCAG.
- **`knowledge/company/context.md`** — *Accessible (of a digital service)* and *Structural
  accessibility* under Language; **WCAG version** added to Flagged Ambiguities, recording that three
  Australian instruments name different versions at once and the stricter obligation wins.

### Provenance

Research: `docs/research/australian-accessibility-standards-for-ui.md` in the workspace `docs/`,
**untracked by choice** per the v4.3.1 decision. Primary sources read: W3C WCAG 2.2 (updated
12 December 2024), the W3C WAI Australia policy register, Standards Australia's AS EN 301 549:2024
listing. The AHRC guidelines page returned HTTP 403 and `digital.gov.au` timed out on three
attempts — both are recorded from the DTA's own PDFs and secondary sources, and the research file
says so rather than implying they were read.

---

## v4.3.1 — 2026-08-24

**The AI Act dates are now verified, and Australian adoptions are recorded.**

### Changed

- **`rules/requirements/ai.md` — regulatory stamp verified.** `Last verified: 2026-08-24, by Glen
  Sanders`, against the European Commission's own announcement of the amending regulation entering
  into force, which states the 2 December 2027 (Annex III) and 2 August 2028 (Annex I) dates
  directly. The amending instrument is cited properly for the first time: Regulation (EU) 2026/1744
  (Digital Omnibus on AI), adopted 8 July 2026, OJ 24 July 2026, in force 27 July 2026, CELEX
  `32026R1744`, with ELI links for it and for the AI Act. Art. 5, GPAI and Art. 50 / Art. 4 dates
  added as separate rows — Art. 50 and the AI-literacy duty were **not** deferred, which the previous
  single "already in force" row obscured. Owner assigned.
- **What was not done is recorded too.** The consolidated **Article 113** text was not read — EUR-Lex
  served its Official Journal navigation page rather than the document on three URL forms. The dates
  rest on the Commission's announcement plus consistent independent legal analyses. Strong, and not
  the primary text; the stamp says to read Art. 113 before certifying conformity.

### Added

- **`ai.md` § Australian adoptions and instruments.** **AS/NZS ISO/IEC 25010:2025** (identical
  adoption of the taxonomy ORD §3 is keyed to) and **AS ISO/IEC 25059:2024** (the AI extension this
  file applies) both exist and are now cited beside their ISO designations — an Australian auditor
  asks for the AS number. **AS ISO/IEC 42001:2023** recorded and still out of scope. No Australian
  adoption of 29148 identified.
- **The Australian regulatory position, stated plainly.** VAISS and the Guidance for AI Adoption are
  **voluntary and bind nothing**; the September 2024 mandatory guardrails were **shelved**; the
  National AI Plan (2 December 2025) confirms **there is no Australian AI Act**. Watch item: an
  Office of AI in PM&C and a 15 July 2026 intent to legislate an Australian AI standard — scoped to
  large AI data centres, not to requirement classes, and not law yet.
- **The consequence for a domestic project is now explicit.** A purely Australian system has **no
  mandatory AI-specific requirement classes** and is governed by existing law plus voluntary
  adoption; the map's classes come from the EU AI Act and apply only within its scope. The
  evaluative criterion, evaluation-set discipline and shelf-life rule are engineering practice, not
  regulation, and apply either way.
- Four `Never` rules: no conformity date without Art. 113; no voluntary guardrail as a requirement's
  authority; no importing the AI Act into a domestic system by default; no ISO designation alone
  where an AS adoption exists.

### Decided

The research document stays **untracked, by choice** — the workspace `docs/` holds company-internal
material and is not published with the framework, as the `requirements-documents` pack is not. `ai.md`
now says so, so the absence reads as deliberate rather than as the oversight v4.3.0 reported.

---

## v4.3.0 — 2026-08-24

**The `/critic` P2s on the requirements pack.** v4.2.1 made `ai.md` reachable; this makes it
checkable. Five findings, each a way a requirement written under it could pass review and still be
unverifiable.

### Changed

- **`EVL-NNN` and `MDL-NNN` now have one assigning skill — `/write-ord`.** `tables.md` previously
  assigned both to "whichever document records it" while `ai.md`'s class map deliberately places AI
  requirements in *both* the PRD and the ORD, and `/write-reqs` authors the PRD **first** — two
  skills allocating from one flat sequential namespace, with the PRD guaranteed to go first. A PRD
  criterion needing a set that does not exist yet now writes `[EVL-TBD — <what must be measured>]`
  and `/write-ord` writes the real ID back, reusing the `Capability` / `Epic` write-back the pack
  already had. Where no ORD is produced, the PRD holds the registers and says so. The two TBD forms
  are now distinguished in a table — `[TBD — source: …]` is a missing *decision*, `[EVL-TBD]` is a
  missing *set*, and writing the first where the second is true buries a known measurement.
- **"Calibrated to human annotation" now carries a number.** `ai.md` banned "the model is
  explainable" as an unquantified adjective while accepting "calibrated" as a scorer. A judge-based
  `Scorer` cell now names the human-annotated calibration subset, the agreement statistic, and the
  value achieved with the minimum required; Krippendorff's α ≥ 0.800 convention is offered as a
  default to record, not to assume. An asserted-but-unmeasured judge is a `[TBD]`, as an
  uncalibrated one already was.
- **`Floor` split into two obligations.** The criterion defined it as "unacceptable at any rate, **or**
  the worst single case tolerated" — a categorical prohibition and a scalar minimum — while the
  register carried only the scalar, leaving the safety-relevant half homeless. `Floor` is now scalar
  only; a categorical prohibition is a zero-tolerance register row in new **ORD § 3.9.3 Prohibited
  Outputs** (or § 3.3 Security where it is a disclosure), and the `EVL-NNN` register gains a
  `Prohibited outputs` column holding those row **IDs and no values**, per the view-table rule. `—`
  means *considered, none apply*. Scoring a prohibition implies a rate at which it passes.
- **AI-governed rows are marked `[AI]`.** The trigger is per-component, so an ORD holds governed and
  ungoverned rows side by side with nothing to tell them apart — the ruleset became uncheckable at
  the moment someone tried to check it. Mirrors **[KPP]**: same column, same bracket form,
  **[KPP][AI]** where both. Orthogonal to MoSCoW and to KPP — it records which ruleset governs the
  row's form, not its priority. A `[AI]` row naming no `EVL-NNN` is rejectable on sight.
- **AI Act dates carry a verification stamp.** They are recorded once in `ai.md`, with provenance,
  so no requirement document restates them and no author cites them believing they were checked
  today. `Last verified: 2026-08-21`, against a **secondary** source — a law-firm briefing on
  Regulation (EU) 2026/1744 — never against the consolidated text of Regulation (EU) 2024/1689 on
  EUR-Lex. Owner unassigned; assign one before any conformity claim. **The requirement classes are
  unaffected** — Arts. 9–15 and Annex IV supply them whatever the deadlines prove to be.
- **The research document's citation path is disambiguated, not the document recovered.** It was
  briefly reported missing: `docs/research/requirements-for-ai-solutions.md` reads as repo-relative
  and resolves to nothing, because it is **workspace-local** — it sits beside the repo in the same
  workspace, as the `requirements-documents` pack does. ADR-0003 (×2), `ai.md` and the v4.2.0 entry
  now all write it as `../docs/research/requirements-for-ai-solutions.md` — resolved from the
  repo root — and say it is untracked, so the next reader does not repeat the search. Whether it should be tracked here is a separate, deliberate call.

### Skills

`/write-prd` 2.7.2 · `/write-ord` 1.5.2 · `/write-ac` 1.5.2 — namespace ownership, the `[AI]` marker,
and `[EVL-TBD]` resolution. `/write-brd` and `/write-reqs` unchanged since 4.2.1.

### Open

The missing research document is **not** reconstructed here — it is either recoverable from wherever
it was authored or it never existed, and inventing a replacement would fabricate the provenance the
stamp exists to flag.

---

## v4.2.1 — 2026-08-24

**`ai.md` was unreachable.** v4.2.0 shipped the ruleset and bumped five skills to cite it. The
rebase that landed it carried the version numbers across but dropped the edits they were numbering:
the merge touched **no `SKILL.md` file**, so no skill referenced `ai.md` and nothing ever asked the
trigger question. The ruleset was live in `rules/` and dead in practice — reachable only through
`tools/build-reqs-bundle.py`, which is the standalone-machine escape hatch, not the normal path.
Found by `/critic`.

The v4.2.0 entry below described the intended state. This release makes it the actual state.

### Fixed

- **`/write-prd` 2.7.1, `/write-ord` 1.5.1, `/write-ac` 1.5.1, `/write-reqs` 1.3.1,
  `/write-brd` 1.1.1** now cite `rules/requirements/ai.md` in their authoring-standards blocks,
  marked conditional on the trigger test.
- **The trigger is now asked, not assumed.** `/write-prd` and `/write-ord` each carry an explicit
  Phase 1 step and a named block in the Phase 1 Summary, so the answer reaches the human gate
  either way. `/write-reqs` settles it **once** during classification and passes it in both briefs,
  so the siblings cannot disagree about whether the ruleset is in force. Each states that the test
  judges the *delivered solution*, never the toolchain — a run in AI-assisted delivery mode is not
  itself a trigger, and the two questions are independent.
- **ISO/IEC 25059 sub-characteristics are in `write-ord/REFERENCE.md`.** ADR-0003 required the §3
  patch; v4.2.0 did not apply it, so the class map routed requirements to subsections that did not
  exist. Added as an *AI Extension* block in the taxonomy and scaffolded in the §3 template, marked
  *(AI — 25059)*: **3.2.5** Robustness · **3.3.7** Prompt Injection and Model Attack Surface ·
  **3.6.3** Record-Keeping and Inference Logging · **3.7.4** User Controllability and
  Intervenability · **3.7.5** Transparency and Explainability · **3.8.2** Functional Adaptability ·
  **3.8.3** Accuracy and Fairness Thresholds. §3 is not restructured; every existing §3.x reference
  still resolves, and the numbering only extends.
- **`ai.md`'s class map names the subsections** rather than the parent characteristics, and states
  that they are conditional: where the trigger does not fire they are omitted from the body *and*
  from §3.10 — an inapplicable subsection is not a coverage gap.

### Known gaps — not addressed here

Raised by the same `/critic` pass, deliberately left open: `EVL-NNN` / `MDL-NNN` have no single
assigning skill; "calibrated to human annotation" names no agreement statistic; `Floor` is defined
two ways in the criterion but has one column in the register; no marker distinguishes an
AI-governed register row; the AI Act dates carry no verification stamp.

---

## v4.2.0 — 2026-08-23

**AI as the *subject* of a requirement** — not AI as the author of the code

`ai-first-engineering` governs AI writing the solution. Nothing governed AI *being* the solution:
no coverage of non-determinism, drift, evaluation sets, model dependency, or the EU AI Act anywhere
in the requirements pack or the rules. Researched in
`../docs/research/requirements-for-ai-solutions.md` (workspace-local, not tracked here);
decided in **ADR-0003**.

### Added

- **`rules/requirements/ai.md`** — the third shared ruleset, and the first **conditional** one. It
  applies on top of `language.md` and `tables.md` when a delivered component's behaviour is learned
  or generated rather than specified, and relaxes neither. Carries the trigger test, the evaluative
  criterion form, the class map assigning all 15 AI requirement classes to existing BRD/PRD/ORD
  sections, the `EVL-NNN` and `MDL-NNN` schemas, the shelf-life rule, and the scenario triad read
  for AI.
- **ID namespace extended** to `EVL-NNN` (evaluation sets) and `MDL-NNN` (model / provider
  dependencies), under ADR-0001's rules — flat, sequential, never reused, never theme-encoding, no
  single-letter prefixes.
- **`tools/build-reqs-bundle.py`** carries `ai.md` in its PARTS list. The bundle's own thesis is that
  omitting a part makes the model invent the missing rule; the new file is subject to that thesis.

### Changed

- **`/write-prd` 2.7.0** cites `ai.md`, and owns the **intended purpose** and **prohibited uses** of
  an AI component — intended purpose in the scope boundary, prohibited uses in Out of Scope.
- **`/write-ord` 1.5.0** cites `ai.md`. Where triggered, §3 carries the ISO/IEC 25059:2023
  sub-characteristics on top of the ISO/IEC 25010:2023 nine. **§3 is not restructured and nothing is
  renumbered** — every existing §3.x reference still resolves.
- **`/write-ac` 1.5.0** — an eval threshold tagged **[KPP]** promotes to Capability AC with its
  `EVL-NNN` set named in the criterion.
- **`/write-reqs` 1.3.0** and **`/write-brd` 1.1.0** cite `ai.md`; the BRD records the risk
  classification decision once, for the chain below it.
- **`rules/requirements/README.md`** states the conditional-vs-unconditional split, and the boundary
  `ai.md` adds: AI as the *subject* of a requirement here, AI as the *author* in
  `ai-first-engineering`.

### Notes

- **No new document type, deliberately.** ISO/IEC 25059:2023 extends ISO/IEC 25010:2023 rather than
  replacing it — the body that could have defined a separate AI quality model chose not to. A peer
  "AI requirements document" would have duplicated most of the ORD template to carry a small delta
  and fragmented the ID namespace. Reasoning in ADR-0003.
- **Non-determinism is not licence to hedge.** The modal ban applies to evaluative criteria
  unchanged, and `ai.md` says so explicitly: variability belongs in the threshold, never in the verb.
- **Version drift note superseded.** This work was authored before v4.1.0 and originally corrected
  `SKILL.md` frontmatter versions by hand. v4.1.0 removed that field entirely — every skill version
  here is set in `manifest.json` alone. README carried `v4.0.0` in its title and `4.0.0` under Skill
  Versioning against a manifest of 4.1.2; both now read 4.2.0.
- **ISO/IEC 25059 second edition is under member-body vote** after its DIS enquiry closed March 2026.
  Its AI *service* quality model is the part most relevant to AI consumed as a third-party API.
  Recorded as a watch item in ADR-0003 — re-check before the §3 guidance is treated as stable.
- **Deferred:** a data-as-subject schema per the ISO/IEC 5259 series. Dead weight for inference-only
  work against a consumed service, and the series warrants proper reading first.

---

## v4.1.2 — 2026-08-23

**`/skill-health` reads frontmatter, not the whole file** — scoping the version check

v4.1.0 made `manifest.json` the sole source of a skill's version and had `/skill-health` flag any
`version:` field in a `SKILL.md`. The check did not say where to look, and the portfolio contains
a live trap: `update-forge` documents the `~/.claude/forge-version` file format inside a fenced
code block, and that block contains a literal `version:` line. A whole-file scan reports a clean
skill as a finding.

### Changed

- **`/skill-health` 1.4.1** — the `version:` and `name:` checks read the frontmatter block only:
  the opening `---` to its closing `---`, and nothing after it. A new failure-mode row states
  that a `version:` or `name:` inside a fenced code block is not a finding, and names
  `update-forge` as the case that proves it.

### Note

Found by running the v4.1.0 checks across all 113 skills rather than trusting them. Everything
else passed: no frontmatter name mismatches, no stale stub opening clauses, no orphaned commands.
Both deliberate alias stubs — `grill-with-codex` and `intent-layers` — were correctly exempted.

---

## v4.1.1 — 2026-08-23

**`/tdd` gains seams — and the exemption becomes a human decision** — assimilated from Matt Pocock's `implement` skill (github.com/mattpocock/skills)

Re-running `/assimilate` against the same source found v3.17.1 had taken its test-execution cadence
but left one clause behind: *"use /tdd where possible, at pre-agreed seams"*. Forge had neither half.
`/tdd` never named the seam — the boundary a test attaches to — and `/build` Step 3 read as *run the
TDD cycle for every AFK ticket*, unconditionally. Tickets that genuinely have no seam (dependency
bumps, config, one-shot migrations, scaffolding, pure visual work, spikes) were left to agents to
improvise around, silently.

"Where possible" is an escape hatch the moment an agent decides what was possible, so the exemption
is defined as a recorded human decision that swaps the test for named evidence — never a licence to
skip verification.

### Changed

- `/tdd` 1.0.0 → 1.1.0 — new **Where TDD Applies — Seams** section. Defines a seam as the boundary at
  which behaviour becomes observable through a public interface, makes naming the seams part of Step 1
  Plan, and tables the six ticket shapes that have none of their own against **the evidence required
  instead** — the exemption changes what the evidence is, never the obligation to produce it. A ticket
  is exempt only on a human decision recorded as `no-seam: [reason] — verified by [evidence]`, so the
  gap is visible at `/qa-plan` rather than in production. Three new negative-space rules and four new
  Failure Modes rows, including the one that matters most: *"where possible" invoked on a ticket that
  does have a seam* — the work is being avoided, not exempted.
- `/build` 1.2.1 → 1.3.0 — Step 3 gains a **seam check** before the RED/GREEN cycle, with a typed
  `NO-SEAM` / `TDD` gate. An agent that thinks a ticket is untestable now pauses and proposes the
  replacement evidence rather than deciding alone — an agent holding that judgement is how a sprint
  quietly loses its coverage. Two new rules and two new Failure Modes rows; a `NO-SEAM` ticket stays In
  Progress until the evidence exists.

### Assimilation notes

- **Kept:** the seam concept, and the pre-agreement — TDD attaches somewhere specific, agreed before
  the tracer bullet rather than discovered mid-cycle.
- **Changed:** "where possible" is Forge-hardened into a HITL gate (Principle 1) with recorded evidence
  and explicit negative space (Principle 2); the ticket shapes and their evidence are enumerated rather
  than left to judgement.
- **Dropped:** nothing new — the rest of the source remains covered by `/build`, `/tdd` and
  `/review-diff`, and "commit to the current branch" stays out of `/build`'s scope per the v3.17.1
  decision. No new skill created.

---

## v4.1.0 — 2026-08-23

**`manifest.json` becomes the single source of a skill's version** — 32 frontmatter copies removed

Chasing the `/review-diff` version drift found the drift was not the defect. Seven skills carried a
`version:` in `SKILL.md` frontmatter that disagreed with `manifest.json`; 25 more carried one that
happened to agree; **81 carried none at all**. The canonical `SKILL.md` template in `/write-a-skill`
has never had a `version:` field, so the 32 that carried one had drifted *away* from the documented
convention, and nothing read the value — which is exactly why seven of them went stale unnoticed.

Correcting the seven numbers would have restored a second source of truth. Removing the field
instead makes the drift unrepresentable.

### Changed

- **`version:` removed from 32 `SKILL.md` frontmatters.** `manifest.json` is now the only place a
  skill's version lives, matching the 81 skills that already worked that way and the template that
  always specified it. No version values were lost: every one is recorded in the manifest and in this
  changelog. Affected: `accessibility`, `add-term`, `ai-first-engineering`, `approve`, `assimilate`,
  `break-down`, `critic`, `diagnose`, `evolve`, `grill-me`, `grill-with-docs`, `grill-with-peer`,
  `handoff`, `ia`, `install-forge`, `intent-layers`, `knowledge-health`, `learn`, `pickup`,
  `prototype`, `research`, `review-brd`, `review-diff`, `review-ord`, `to-tickets`, `update-company`,
  `write-ac`, `write-article`, `write-brd`, `write-ord`, `write-prd`, `write-reqs`.
- `/skill-health` 1.2.0 → 1.4.0 — two checks. The version check **inverts**: It reported ℹ️ Info when a
  frontmatter `version:` disagreed with the manifest; it now reports ⚠️ Amber when a `version:` is
  present *at all*, regardless of value. The Phase 1 inventory asserts the field's absence, the
  `version_mismatches` tally becomes `frontmatter_versions`, and a new Failure Modes row directs the
  fix to **delete** the line rather than reconcile it — reconciling is what re-creates the second
  source of truth.
- `/skill-health` also gains a **stale stub name** check. It verified that a command stub *exists*
  but never read it, so a stub whose opening clause named a skill that no longer exists passed the
  audit — the stub still resolves, and nothing errors, so only reading it reveals the stale name.
  Now ⚠️ Amber, with an inventory step, a `stale_stub_names` tally, and a Failure Modes row that
  also directs a check of the rest of the stub body for the retired name. Stubs opening `Alias for
  /<other>` are deliberate and exempt.
- `/pickup` 3.0.1 → 3.0.2 and `/review-diff` 4.0.1 → 4.0.2 — **stub openings corrected.**
  `pickup.md` opened "Invoke the continue skill" and `review-diff.md` "Invoke the review skill",
  both naming the pre-v3.25.0 name. Those two renames updated the filenames and the skill bodies but
  not the sentence inside the stub. A sweep of all 114 stubs found no others, and a sweep for the 28
  retired command names across every stub and skill body found only two references, both correct
  historical citations rather than live pointers: the rename note in `pickup/SKILL.md` (deliberately
  `no-adapt` fenced, because it is a claim about a Claude Code built-in) and the `code-review` row in
  `RESERVED-NAMES.md`. The v4.0.0 verb-first renames updated all 26 of their stubs correctly.
- `/write-a-skill` 1.4.0 → 1.5.0 — states the convention its template already implied: never add
  `version:` to `SKILL.md`, because the copy in frontmatter is the one that goes stale silently,
  since nothing reads it. Added as a manifest-step rule, a Review Checklist gate, and a Failure
  Modes row.
- **`forge_version` 4.0.1 → 4.1.0.**

### Fixed

- **Seven version drifts resolved** by removal rather than correction: `write-prd` (2.5.1≠2.6.1),
  `approve` (1.1.0≠1.2.0), `install-forge` (2.0.1≠3.0.0), `write-ac` (1.4.0≠1.4.2), `review-brd`
  (1.0.0≠2.0.0), `review-ord` (1.0.0≠2.0.0), `update-company` (1.0.0≠2.0.0). In all seven the
  manifest held the correct value, confirmed against this changelog: the three non-renamed skills
  match their last recorded bump, and the four renamed at v4.0.0 took the major that rename required
  while their files kept the pre-rename number.
- **`update-forge` was never drifted.** It was reported as `[NEW_VERSION]≠3.0.0` in the v4.0.1 note;
  that string is a template literal inside a fenced example block the skill emits, and the detection
  pass matched it by reading the first `version:` anywhere in the file instead of parsing frontmatter.
  The v4.0.1 count of nine should have read seven.

---

## v4.0.1 — 2026-08-23

**`/review-diff` recovers two elements dropped at assimilation** — from Matt Pocock's `code-review` skill (github.com/mattpocock/skills)

A re-run of `/assimilate` against the upstream source found no methodology change since Forge took
it at v3.16.0 — the nine intervening upstream commits are all housekeeping (em-dash removal, YAML
quoting, harness-neutral sub-agent dispatch that Forge had already made independently, and an
invocation-type fix for a setup skill Forge does not have). The comparison did surface two small
elements present in the original at assimilation time that were dropped without a recorded reason.

### Changed

- `/review-diff` 4.0.0 → 4.0.1 — **a 400-word cap on each sub-agent's report**, stated in the brief:
  the main thread pays to read whatever comes back, and an unbounded Standards report on a large diff
  buries its own P1s. And a **per-axis closing summary** in the output format — total findings and the
  single worst finding *within each axis*. Forge stated the no-re-ranking rule three times in prose but
  never rendered it in the report, which is the one place a reader sees it. Two matching negative-space
  rules and two Failure Modes rows added (over-long sub-agent report; the clean-on-both summary reading).
  Attribution line updated to name both recovered elements.
- **`forge_version` 4.0.0 → 4.0.1.**

### Fixed

- **`/review-diff` declared `version: 3.0.0` while `manifest.json` said `4.0.0`.** The v4.0.0 verb-first
  rename bumped the manifest but not the skill file. Corrected as part of this bump. Eight further skills
  carry the same drift and are not fixed here — see the note below.

### Known

- **Seven skills disagree with the manifest on their own version.** Resolved in v4.1.0 — see below.

---

## v4.0.0 — 2026-08-22

**Action skills are verb-first** — 26 renames, decided in [ADR-0002](../../docs/adr/0002-verb-first-action-skill-names.md)

Forge had 113 skill names and no naming convention. The result was not untidy so much as
unpredictable: the same verb appeared in both positions, so `add-project` sat beside `tool-add`
and `update-readme` beside `forge-update`. A reader could not derive a skill's name from what it
did.

### Breaking

- **26 action skills renamed.** A skill that performs an operation now takes verb-first.

| `/backlog-add` | `/add-backlog-item` |
| `/company-add` | `/add-company` |
| `/tool-add` | `/add-tool` |
| `/pii-check` | `/check-pii` |
| `/scope-check` | `/check-scope` |
| `/style-check` | `/check-style` |
| `/tool-check` | `/check-tools` |
| `/pi-end` | `/end-pi` |
| `/sprint-end` | `/end-sprint` |
| `/forge-init` | `/init-forge` |
| `/forge-install` | `/install-forge` |
| `/knowledge-onboard` | `/onboard-knowledge` |
| `/pi-replan` | `/replan-pi` |
| `/sprint-replan` | `/replan-sprint` |
| `/security-resolve` | `/resolve-findings` |
| `/brd-review` | `/review-brd` |
| `/diff-review` | `/review-diff` |
| `/fy-review` | `/review-fy` |
| `/ord-review` | `/review-ord` |
| `/performance-review` | `/review-performance` |
| `/brain-setup` | `/setup-brain` |
| `/sprint-start` | `/start-sprint` |
| `/company-sync` | `/sync-company` |
| `/company-update` | `/update-company` |
| `/dependency-update` | `/update-dependencies` |
| `/forge-update` | `/update-forge` |

- **Every renamed skill takes a major version.** As established in v3.25.0, there is no soft
  landing: the old name stops resolving the day the rename lands, and a deprecation stub is not
  available as a mitigation. `/review-diff` reaches 4.0.0 — its second major in two releases,
  accepted deliberately and reasoned in ADR-0002.
- **`forge_version` 3.27.0 → 4.0.0.** A lifecycle change across a quarter of the portfolio.

### Fixed

- **`/graphify` declared the wrong name.** Its `SKILL.md` frontmatter read
  `name: graphify-windows` while its directory, its manifest key, its command stub and its own
  `trigger:` all read `graphify`. No Windows-specific variant ever existed — the name arrived
  wrong in 8c54d2f, the commit that added the skill, and survived every audit since. Frontmatter
  corrected to `graphify`; skill version 1.0.1 → 1.0.2.
- **`/skill-health` now checks that a skill's declared name is its directory name.** It checked
  that `name:` was *present*, and separately that a `version:` matched the manifest, but never
  that `name:` matched the folder it sat in — which is why the `graphify` mismatch survived. A
  skill that declares a different name registers under the declared name or not at all, and
  reports nothing: the same silent-failure class as the shadowed names in v3.27.0, so it carries
  the same 🔴 Critical severity and leads the summary warning alongside them. The comparison is
  literal — no case, hyphen or underscore normalisation, because the loader does not normalise
  either. Mirrored into the Codex-native override. Skill version 1.1.0 → 1.2.0.

Running the new check across all 113 skills found `graphify` and nothing else. The count was
unknown rather than one until it ran: the check had never existed, and it was verified against
the post-rename directory names above, not remembered ones.

### Unchanged

- **Seven state skills keep their noun shape** — `skill-health`, `context-health`,
  `knowledge-health`, `qa-plan`, `qa-report`, `token-report`, `security-assessment`. Their names
  are used as nouns in prose and as artefact references ("read the skill-health report"), not as
  imperatives; forcing `report-tokens` would split the skill name from the artefact name.
- **Single-word names are outside the convention** — there is no order to get wrong.
- **Historical records are not rewritten.** Old names inside past CHANGELOG entries, README
  version-history rows, prior ADRs, DEVLOG entries and handoffs record what shipped at the time
  and stand as they are — the rule set in v3.25.0. `graphify-out/` is likewise left alone: it is
  a dated generated snapshot, and rewriting it would falsify a record rather than update a
  reference.

### Note

Every one of the 26 new names was run through the v3.27.0 collision gate before adoption: none is
shadowed, none is on the At Risk list, and none collides with an existing skill. Three targets
depart from a literal word-order flip — `add-backlog-item`, `onboard-knowledge` and
`resolve-findings` — because verb-first requires naming the object acted on rather than the
register it sits in.

The `*-review` family carried an independent justification. <!--no-adapt-->Claude Code<!--/no-adapt-->
occupies three names in the `*-review` shape — `review`, `code-review`, `security-review` — and
none in `review-*`, so Forge's five names sat in the demonstrated expansion path. Moving them out
is collision avoidance, not tidiness.

---

## v3.27.0 — 2026-08-22

**Name-collision policy** — a shadowed skill name is caught at authoring time, not in use

> Version 3.26.0 is reserved for the in-flight `rules/requirements/ai.md` work on its own branch,
> which is already renumbered to it. This release takes 3.27.0 so neither has to move again.

v3.25.0 renamed two skills that <!--no-adapt-->Claude Code built-ins<!--/no-adapt--> were shadowing and noted that a check at
authoring time was the durable fix. This is that check. The failure it prevents is silent: a
shadowed skill loads nothing and reports nothing, so the only signal is a skill that mysteriously
never runs.

### Added

- **`skills/write-a-skill/RESERVED-NAMES.md`** — the names <!--no-adapt-->Claude Code<!--/no-adapt--> claims, in one file read by
  two skills and restated by neither (PRINCIPLE 6). Carries the bundled-skill names, the built-in
  slash commands, an **At Risk** watch list (`build`, `deploy`, `publish`, `research`, `commands`,
  `learn`, `teach`), a **Deliberately Avoided** register so a later tidy-up cannot walk back into a
  collision Forge already steers around, and a **Withdrawn** section for names the vendor releases.
- **A verification stamp and a written refresh procedure.** There is no API that emits the vendor's
  reserved names, so the list is hand-maintained and stale by construction. The stamp records the
  date, the <!--no-adapt-->Claude Code<!--/no-adapt--> version, and whether each row was *confirmed* in a live session or
  *recalled* — the two carry different weight, and collapsing them would be the whole defect. The
  procedure says how to move the date rather than leaving it to age quietly.
- **The <!--no-adapt-->Claude Code<!--/no-adapt--> version is recorded as not determined.** <!--no-adapt-->`claude` is not on `PATH`<!--/no-adapt--> on the
  authoring machine, so the stamp says so instead of guessing. The next refresh fills it in.

### Changed

- **`/write-a-skill` 1.4.0** — a new step 2 checks the proposed name before anything is scaffolded,
  and reports the result either way, naming the stamp date so the author knows what a pass is
  worth. A match **stops and gates**: rename, or type `CONFIRM` to proceed. The block is
  overridable because the list is stale in both directions — a name on it may since have been
  released, and an author who knows that should not be stuck. New failure-mode rows cover the
  shadowed-name symptom, the gate, and a stamp that has aged past the threshold.
- **`/skill-health` 1.1.0** — audits the whole portfolio against the same list, so a name that
  becomes reserved *after* the skill was written is caught rather than discovered in use. A
  shadowed name is 🔴 Critical and leads the critical warning ahead of a missing `SKILL.md`: a
  skill with no file is visibly broken, a shadowed skill is invisibly broken. An At Risk match and
  a stale stamp are ℹ️ Info. The audit stays read-only — a stale stamp is reported, never
  refreshed, because refreshing it needs a live session this skill does not have.
- **`/skill-health` never reports a name as clear.** It reports it as unchecked against a list
  stamped on a given date, which is what absence from a hand-maintained list actually means.

### Note

Zero of Forge's 113 skill names are reserved today — the two known collisions were fixed in
v3.25.0. Recommending no rename is the correct output of this release, and the check exists for
the names the vendor claims next.

---

## v3.25.2 — 2026-08-22

**`$write-a-skill` teaches the `no-adapt` fence** — the rule reaches the author who needs it

v3.25.1 added the fence and documented it in <!--no-adapt-->`CLAUDE.md`<!--/no-adapt--> and
`ADAPTATION.md`. Neither is where a skill author is looking while writing a skill, so the rule was
discoverable only by someone already hunting for it.

### Changed

- **`write-a-skill` 1.4.0** — a fifth "After Writing Files" step, a Review Checklist item, and a
  Failure Modes row for host-name falsification. The checklist item carries the decision rule
  rather than restating the mechanism (PRINCIPLE 6): *ask which host the sentence is about, not
  which host will read it.*
- **The Codex-native override** gains the matching guidance on its own step 3 — "review the
  generated Codex copy" now says to read it for host names, not just structure, since that is the
  moment a falsification is visible. It also carries the inverse rule: **never write a fence marker
  into a file under `plugins/forge-codex/`**. Those files are hand-maintained and never adapted, so
  a marker there is not an exemption — it is a leak, and parity fails on it.
- **`write-a-skill` now practises the rule.** Its own line about <!--no-adapt-->`/user:skill-name`
  registering in Claude Code<!--/no-adapt--> is fenced. That line was true only because the override
  skips adaptation entirely; fencing it means it stays true if the override is ever retired.

### Note

This is the follow-up flagged in v3.25.1. The ledger review it required was checked first: all 17
override hashes were in sync beforehand, so `update-forge-codex-overrides.ps1 -ConfirmReview`
re-stamped exactly the one changed entry. That tool rewrites **all 17** hashes on every run, so it
is safe only on a clean tree with no other override drift — logged for a `-Only` flag.

---

## v3.25.1 — 2026-08-22

**Host names stop being rewritten into lies** — a substitution exemption for the Codex build

`tools/build-forge-codex.ps1` rewrote <!--no-adapt-->`Claude Code` → `Codex` and `Claude` →
`Codex`<!--/no-adapt--> on every adapted file, unconditionally. That is correct where the text means
*the host*, and false where it names <!--no-adapt-->Claude Code<!--/no-adapt--> as a distinct
product. The shipped plugin therefore claimed "Codex ships built-in commands called `/continue` and
`/review`" — <!--no-adapt-->they are Claude Code's<!--/no-adapt--> — "Dual-runtime Forge — Codex and
Codex", and that `~/.codex/forge/` "is Codex's directory" in an entry describing a
<!--no-adapt-->Claude-Code-only<!--/no-adapt--> skill. Nothing failed; the statements just became
untrue.

The v3.25.0 name-collision work makes this sharper over time, because distinguishing which host
claims which name is the whole point of it.

### Added

- **`no-adapt` fences** — a marker pair (`<!--` `no-adapt` `-->` … `<!--` `/no-adapt` `-->`) in any
  adapted source withholds the fenced span from every substitution and restores it verbatim,
  stripping the markers. Fences wrap a phrase or a block, so a sentence can name
  <!--no-adapt-->Claude Code<!--/no-adapt--> while its surrounding paths and skill names still
  adapt. Documented in <!--no-adapt-->`CLAUDE.md`<!--/no-adapt--> § Naming a host product and
  `plugins/forge-codex/ADAPTATION.md` § Substitution Exemptions.
- **Two guards, because a silent exemption is the failure it replaces.** The build throws on an
  unbalanced fence; parity fails on a marker surviving into `plugins/forge-codex/skills/` or
  `references/` — either means the file was never adapted.

### Fixed

- **`references/CHANGELOG.md`** — the v3.25.0, v3.11.0, v3.9.0, v3.8.2, v3.5.0 and v2.7.0 entries no
  longer attribute <!--no-adapt-->Claude Code's built-in command namespace, command stubs,
  `~/.claude/` data directory, or the `$grill-with-claude`<!--/no-adapt--> alias to Codex.
- **`pickup` 3.0.1** — <!--no-adapt-->"shadowed by a Claude Code built-in"<!--/no-adapt--> survives
  as written. It was the sole non-override skill asserting a fact about another host's namespace,
  and it shipped false.
- **`vibe-security` 1.0.1** — the Usage block listed `**Codex:**` twice, having collapsed the
  <!--no-adapt-->Claude Code<!--/no-adapt--> line into a duplicate of the Codex one.
- **`graphify` 1.0.1** — `references/exports.md` told Codex users to configure MCP in "Codex app"
  via `claude_desktop_config.json`, which is <!--no-adapt-->Claude Desktop's<!--/no-adapt--> file.

### Note

Fences are needed only where a *non-override* skill names a host product. Codex-native overrides
(`write-a-skill` and the rest of `compatibility.json`) skip adaptation entirely, so their files are
safe by that route rather than by fencing — a protection that disappears the moment an override is
retired.

---

## v3.25.0 — 2026-08-22

**`/continue` → `/pickup`, `/review` → `/diff-review`** — two skill names were being shadowed

<!--no-adapt-->Claude Code ships built-in commands called `/continue` and `/review`.<!--/no-adapt--> A built-in wins the name, so
invoking `/continue` ran the built-in rather than the Forge skill — quietly, with no error to
explain why the skill never appeared. `/review` had the same collision and had not yet been noticed.

A deprecation stub is not available as a mitigation: the old name is shadowed, so a stub left at
`commands/continue.md` would never be reached either. The old names simply stop working.

### Breaking

- **`/continue` is now `/pickup`.** It pairs with `/handoff`: one session puts a stream down, the
  next picks it up. Skill moves to `skills/pickup/`, command to `commands/pickup.md`.
- **`/review` is now `/diff-review`.** It names what the skill actually reviews — a pinned diff —
  and joins the existing subject-namespaced family (`brd-review`, `ord-review`, `security-review`,
  `performance-review`), where the bare `review` was always the odd one out. Skill moves to
  `skills/diff-review/` with its `smell-baseline.md`, command to `commands/diff-review.md`.
- Both skills carry major versions (3.0.0) because every reference to the old names breaks. 30 files
  updated across skills, rules, commands, README, and the pipeline diagrams. Historical CHANGELOG
  and README version-history rows are **not** rewritten — they record what shipped at the time.

### Note

Only these two of Forge's 113 skill names collide with a <!--no-adapt-->Claude Code<!--/no-adapt--> built-in today. The vendor's
command namespace keeps growing, so a name check against built-ins at authoring time is the durable
fix — logged rather than built here.

---

## v3.24.0 — 2026-08-22

**One handoff per stream of work** — session state stops being a single file

`docs/HANDOFF.md` was one fixed path with overwrite semantics and three writers (`/handoff`,
`/save-state`, `/debrief`). A project running two threads of work at once had one entry point, so
the second handoff destroyed the first — and the loss was silent, because the file still existed
and still looked valid. The workaround in the wild was hand-named files in `docs/handoffs/` with
`-superseded` suffixes applied by hand, which is a stream register implemented in filenames.

### Added

- **`skills/handoff/STREAMS.md`** — the shared specification, cited by path from every session
  skill and restated in none of them (PRINCIPLE 6). Carries the file layout, the register and
  stream-file schemas, stream identity rules, the resolution table, the concurrent-writer conflict
  guard, the Active/Paused/Blocked/Closed lifecycle, and the migration procedure.
- **The stream register** at `docs/HANDOFF.md` — one pointer row per open stream (`Stream`,
  `Title`, `Status`, `Updated`, `Next action`, `Touches`), holding no content of its own. It is a
  view of the stream files in the sense of `rules/requirements/tables.md`: it restates by reference
  and introduces nothing.
- **Per-stream handoffs** at `docs/handoffs/<slug>.md`, archives at `docs/handoffs/archive/`, and
  `docs/handoffs/unassigned-*.md` for an emergency save with no resolvable stream.
- **`Touches` collision flagging** — two Active streams writing the same artefact are marked `⚠️`
  by whichever skill notices, rather than discovered later.
- **Concurrent-writer conflict guard** — a stream file whose `Last updated` moved under a session
  is never overwritten; the writer produces `<slug>.conflict-YYYY-MM-DD-HHMM.md` and stops for the
  human. Register updates are row-level, so two sessions on different streams do not collide.

### Changed

- **`/handoff` 2.0.0** — writes one stream, resolves which one before writing, and **stops and asks
  when more than one stream is Active and no slug is given**. Never infers the stream from what the
  conversation was about: the write is destructive and silent, so a wrong inference reintroduces
  exactly the failure this release removes. New `--close` flag retires a stream to the archive;
  `--archive` now writes into `docs/handoffs/archive/`.
- **`/continue` 2.0.0** — reads the register, presents a picker when several streams are open,
  takes a slug argument, and loads **one** stream's artifacts rather than everything. Age and
  stale-ticket checks are per stream. It never writes — a legacy handoff is read as-is and left for
  `/handoff` to migrate.
- **`/save-state` 2.0.0** — resolves the stream without ever asking a question, and where it cannot
  (two Active streams, nothing resolved this session) writes `unassigned-*` rather than guessing.
  An unassigned file is recoverable; an overwritten stream is not.
- **`/debrief` 2.0.0** — writes the stream it was run for and is the only session skill that
  **sweeps the register**: stale Active streams surfaced for Pause or Close, `Touches` collisions
  flagged, rows pointing at missing files reported as lost work rather than tidied away.
- **`/approve` 1.2.0** — closes the approved feature's stream (archive + drop the row) instead of
  resetting the whole handoff. Other streams keep running.
- **`/sprint-end` 1.1.0** — writes sprint close state to its own stream and leaves the others alone.
- **`/context-health` 1.2.0** — register budgeted separately at 300/400 tokens (it is pointers); the
  loaded stream file keeps the old 1,200/2,500 thresholds.
- **`project-template/docs/HANDOFF.md`** replaced with a register stub, plus `docs/handoffs/` and
  `docs/handoffs/archive/`. The template had been shipping a real handoff from Forge's own v2.3.7
  development.
- **`/commands` 1.0.1, `/write-a-skill` 1.3.2, `token-report` 1.0.1** — command descriptions, the
  worked stub example, and phase/session-count tracking updated for per-stream state.

### Migration

Automatic and idempotent. The next `/handoff` in a project detects a legacy single-document
`docs/HANDOFF.md` (heading `# Handoff:`, no `| Stream |` table), proposes a slug from its title for
confirmation, copies the body to `docs/handoffs/<slug>.md`, and writes the register in its place.
Nothing is deleted. Date-prefixed files already in `docs/handoffs/` are pre-2.0 archives; nothing
reads them and they can be moved into `archive/` at leisure.

---

## v3.22.2 — 2026-08-18

**Scenario naming gains negative space** — describing a rename does not enforce it

### Fixed

- A `/write-reqs` run still produced `Happy Path` in its output the day after v3.22.1 shipped. The
  source was correct everywhere — pack, rules, skills, no stale copy, `FORGE_REQ_PACK` unset — but
  **no rule anywhere forbade the old terms.** v3.22.1 described the new naming in the schema, the
  definition table and the template, and left the previous labels merely unused. Nothing stopped a
  revert to habit mid-document, which is exactly what a rename without a prohibition invites.
- `rules/requirements/tables.md` § Never now bans `Happy path`, `Happy Path`, `Error`, `Error Case`
  and `Edge` as scenario values and bans `Type` as the column heading, in tables *and* in prose.
- **`/write-prd` 2.6.1** carries the same rule as its first Never, scoped to every place the terms
  can surface — criteria tables, the Phase 1 summary, the coverage warning, the traceability
  matrix's criteria summaries — and requires a check of the finished document before presenting it.
- **`/write-reqs` 1.2.1** scans the returned PRD for the old terms before the Phase 3 gate and
  reports any found in the change set. Delegation does not transfer the check.
- **`/write-ac` 1.4.2** may read the pre-2.6.0 wording but never writes it back out — mapping on
  read is not licence to reproduce the old term on write.

### Notes

- Forge's own `PRINCIPLES.md` requires every skill to declare explicit negative space. v3.22.1
  changed positive instruction only and shipped without it; this is that omission, found in use
  rather than in review.

**`/write-prd`** — acceptance criteria say which weather they describe

### Changed

- **`/write-prd` 2.6.0** renames the acceptance-criteria column from `Type` to **`Scenario`** and its
  values from `Happy path` / `Edge` / `Error` to **`Sunny Day` / `Rainy Day` / `Edge Case`**. The
  column heading was the actual defect: `Type` invites the question "what type of criterion is this?",
  whose answer is always "an acceptance criterion" — the column was never naming a kind of row, it was
  naming the condition the requirement is put through. Each criteria table now carries a one-line
  lead-in saying so, and the template stub ships all three scenario rows rather than a lone happy path,
  so the shape of full coverage is visible before anything is filled in. Reported from repeated
  confusion in live showcases.
- Coverage warning at finalisation now names the missing scenario rather than reporting a count —
  *"PRD-003 is Sunny Day only"* — and states the consequence: specified for the demo, not production.
- **`rules/requirements/tables.md`** carries the canonical schema change and a definition table for the
  three values, plus an explicit note that the labels describe the *condition*, never the certainty —
  the `language.md` modal ban applies to a Rainy Day criterion exactly as to a Sunny Day one.
- **`/write-ac` 1.4.1** reads the new column and maps the pre-2.6.0 heading on sight
  (Happy path → Sunny Day, Error → Rainy Day, Edge → Edge Case) without rewriting the source PRD, so
  PRDs already in `docs/prd/active/` keep working.

### Changed — the pack and the rest of the portfolio

- **The requirements-documents pack now carries the naming**, so the skills read it rather than
  declaring a divergence from it. `reference/prd-standard.md` gains a § *The three scenarios* with the
  definition table and the demo-not-production warning; its INVEST coverage rule now reads "Cover
  Sunny Day, Rainy Day and Edge Case — at minimum"; the worked example's US-03 is retitled
  *(Rainy Day / Edge Case)*. A naming note records the one-to-one mapping from the pre-2026-08 wording
  so a reader holding an older copy is never stranded. `prd-standard-pack.html` carries the same
  content; `ord-standard-wiki.html` and `confluence-export/` regenerated from source; the
  `~/.claude/knowledge/learning` copy and both `_export` bundles rebuilt.
- **The naming is now portfolio-wide.** `/test-coverage` 1.0.1 (generation priority order and the
  0%-coverage failure mode), `/jira` 1.0.1 (ticket test-scenario template), `/testplan` (automated-test
  classification) and `project-template/.claude/TESTING.md` all use Sunny Day / Rainy Day / Edge Case.
- **`/write-a-skill` 1.3.1** drops the term without adopting the scenario labels. Its four uses were
  the English idiom — *"a 'never' that's really steering the happy path"* — describing a skill's
  intended instruction flow, not a requirement under a condition. Rewritten as "intended behaviour",
  which is what the sentences meant. Renaming these to Sunny Day would have produced prose that reads
  as a category error.

### Fixed

- **`/write-reqs` 1.2.0** cross-linked into columns that do not exist. Phase 3 targeted a PRD matrix
  `ORD NFR Ref` column — the PRD matrix ends at `SOAP Ref` and has never had an ORD column — and an
  ORD matrix `PRD Ref` column, whose real name is `PRD#`. Both now target the ORD template's
  **Appendix B — PRD Cross-Link** (`ORD#` · `Section` · `PRD#`), which the ORD template already
  describes as the one link its register cannot hold and already names `/write-reqs` as populating.
  The skill was writing into a table it had misremembered rather than one it had read.
- The Phase 1 ORD brief now **requires Appendix B be retained**. The ORD template omits that appendix
  for a standalone ORD, so joint authoring has to ask for it explicitly or Phase 3 has nowhere to
  write. Two failure modes added: an authored ORD with no Appendix B, and one whose column headings
  differ from the template — both stop before the cross-link pass rather than improvising a column.
- The reciprocal NFR-home rule told the PRD to cite an ORD section. `/write-prd` forbids carrying a
  technical figure at all and cites the BRD cost-of-failure instead, so the rule now resolves a
  duplicated NFR by deletion at source rather than by rewriting it into a citation this chain does
  not support.
- Intro states plainly that **the two halves keep their own schemas** — a PRD story is narrative with
  criteria rows, an ORD requirement is a register row; they are never merged or reconciled, and
  Appendix B is held once and read both ways rather than mirrored as a column in each document.

### Notes

- `/write-reqs` still runs the ADR-0001 model in which the PRD and ORD are siblings, while
  `/write-prd` has been reworked onto a chain placing the ORD downstream of the SOAP. This release
  fixes the mechanical break only — every column named now exists and matches its template. The
  underlying question of which chain model is correct is **unresolved**, and `/write-prd`'s failure
  mode still says so when a joint-authoring brief arrives. Settling it needs an ADR, not an edit.
- `happy path` survives in exactly three places, all deliberate: the back-compat mapping lines in
  `/write-ac` and `/write-prd`, and the pack's naming note. Historical `CHANGELOG.md` entries are
  left as written — they are a record.
- `/testplan` is **not version-bumped here**. It carries unrelated in-flight work (operational mode
  against the ORD register) that is uncommitted at the time of writing; whoever lands that should bump
  it once, covering both changes.

---

## v3.22.0 — 2026-08-10

**`/write-brd`** — the chain gains its first hop, and it ends by testing its own exit criterion

### Added

- **`/write-brd` 1.0.0** authors a Business Requirements Document to the requirements-documents
  pack's BABOK v3 standard — the twelve-section anatomy and Appendix A, SMART objectives carrying
  baseline, target and date, the solution-vs-outcome test, a cost-of-failure case for each objective
  carrying operational exposure, and a §12 traceability skeleton. Three phases: **[AFK]** ingest and
  classify by the BABOK taxonomy, **[HITL]** write behind a confirmation gate, **[AFK]** run the
  gate. `/write-ord` already read `docs/brd/` and `/brd-review` already judged what arrived there;
  nothing wrote it.
- **Phase 3 is the handoff gate, self-assessed.** BH-1 – BH-10 with a verdict and an evidence
  citation each, and one of the four outcomes derived by precedence rather than judged. The standard
  puts this gate in the author's hands — a document's readiness is its author's to establish — so the
  skill runs it on its own output and then names `/brd-review` as the independent pass it **does
  not** replace. §8 names a reviewer who did not author the document as the highest-value Tier 1
  control, and a self-assessment cannot be one.
- **A refusal at Phase 3 needs no authority, and the skill says so.** `GATE-PROTOCOL.md`'s
  refusal-and-authority handling exists because declaring *someone else's* document not-ready
  requires a right the standard states is not yet held. Refusing your own does not: an absent bar
  item is the author's to fix, so the outcome returns to Phase 2 rather than being recorded and
  overridden.
- **Where the shared authoring rules meet the pack, the pack wins on BRD-specific forms.** A `[TBD]`
  carries **a named owner and a date** rather than `language.md`'s source quote — the gate reads both
  and a `[TBD]` missing either is a hole that fails the bar, so the generic form would have failed
  BH-1 on a document that looked correctly written.

### Changed

- **`tools/build-review-criteria.py` generates a third extract.** `write-brd/STANDARD.md` carries
  `brd-standard.md` whole plus the size table `/write-brd` reads Appendix A against, so the skill
  authors to a stamped standard on a machine that does not hold the pack — the same reason the two
  review skills ship `CRITERIA.md`. Per-skill output filename and heading noun are now a table:
  calling the BRD standard a set of *criteria* misdescribes the one skill that authors from the pack
  rather than judging against it. `brd-review/CRITERIA.md` and `ord-review/CRITERIA.md` are
  regenerated; their preambles reword, their bodies are unchanged.

---

## v3.21.2 — 2026-08-09

**Every grilling round now closes with a prompt** — a round the human doesn't recognise as a gate isn't one

### Changed

- `FRONTIER.md` gains a **Closing the Round** section, and `/grill-me` 1.2.0 → 1.2.1 and
  `/grill-with-docs` 2.2.0 → 2.2.1 pick it up by reference. Reported from live use of v3.21.0: the
  round rendered its five numbered questions and recommendations correctly and then simply stopped,
  leaving the human to guess whether to answer all five, argue with one, or wait for the session to
  continue. The frontier model made the round a HITL gate; nothing in the output said so.
- **The close names three moves — change, discuss, accept — and the count held back.** `discuss` is
  called out as the one that gets dropped and the one most worth keeping: a recommendation the human
  half-agrees with is where the design actually gets decided, and a human offered only
  accept-or-rewrite takes the recommendation to avoid the friction. That failure is invisible in the
  transcript, which is why it is a rule rather than a matter of style.
- **An explicit "accept all" is an answer** and settles those decisions. Silence still is not — the
  v3.21.0 rule that unanswered questions stay on the frontier is unchanged, and the two cases are now
  stated next to each other so they cannot be conflated.
- New `never` rule and a failure-mode row in both skills.

---

## v3.21.1 — 2026-08-08

**`/handoff` becomes user-invoked only** — the model can no longer overwrite the next session's entry point

### Changed

- `/handoff` 1.1.0 → 1.2.0 — `disable-model-invocation: true` added to frontmatter, with an explicit
  `[HITL]` execution-mode line stating why it is load-bearing. `/handoff` **overwrites**
  `docs/HANDOFF.md`, and `/continue` treats that file as its primary source at the next session start.
  A model that ran handoff on its own initiative destroyed the next session's entry point, and the
  loss was silent — the file still existed and still looked valid. The frontmatter field enforces
  PRINCIPLE 1 as a mechanism rather than as prose the model may or may not honour. The `/handoff`
  slash command is unaffected; no skill chains into handoff programmatically, so nothing else breaks.
- **First use of `disable-model-invocation` anywhere in Forge.** Other skills that silently overwrite
  a file another skill depends on are candidates for the same treatment; none are changed here.
- New failure-mode row: when the session merely *looks* like it is ending, say so and let the human
  call it. `/save-state` remains the human's move for imminent context exhaustion.
- The secret-redaction failure-mode row now states the reason it exists: `docs/HANDOFF.md` is tracked
  — `project-template/.gitignore` excludes only `/prototype` — so every handoff is committed and
  pushed, and that rule is the only control between a session secret and the remote.
- `origin:` frontmatter added, crediting Matt Pocock directly rather than relying on the body line.

### Source

Assimilated from Matt Pocock's `handoff` skill
(`github.com/mattpocock/skills` · `skills/productivity/handoff/SKILL.md`) via `/assimilate`.
Five of the source's seven instructions were already in Forge, in most cases more specifically —
suggested skills, reference-don't-duplicate, redaction, `argument-hint`, and tailoring to a stated
next focus. Only the invocation gate was new.

### Deliberately not adopted

- **"Save to the temporary directory of the OS — not the current workspace."** Upstream keeps the
  handoff out of the repo, which makes a leaked secret structurally impossible. Forge writes
  `docs/HANDOFF.md` because six skills read or write that path — `/continue`, `/debrief`,
  `/save-state`, `/sprint-end`, `/approve`, `/context-health` — it ships in `project-template/docs/`,
  and a tmpdir file cannot be handed to a colleague, which the skill's own description covers.
  Recorded here as a known residual: Forge trades a mechanism for a rule on this one.

---

## v3.21.0 — 2026-08-08

**Grilling moves from depth-first single questions to bounded frontier rounds** — assimilated from the rewritten upstream

### Added

- `global/.claude/skills/grill-me/FRONTIER.md` — the traversal protocol shared by `/grill-me` and
  `/grill-with-docs`. Defines the **design tree**, the **frontier** (every decision whose
  prerequisites are settled), the round, the `❓`/`➡️` question format, the facts-vs-decisions
  boundary, and the stop condition. Both skills reference it; neither restates it, per PRINCIPLE 6.
  The previous arrangement had the same rules written out twice in two skills and already showing
  drift, which is the defect this file removes.

### Changed

- `/grill-me` 1.1.0 → 1.2.0 and `/grill-with-docs` 2.1.0 → 2.2.0 — **the `never batch questions`
  rule is replaced.** Both skills now ask the frontier in rounds of up to 5 numbered questions,
  each carrying its recommended answer, then wait. The rule that replaces it is narrower and
  mechanically checkable: *never place a question in the same round as the question its answer
  depends on.* That dependency, not the count, is what the original rule was reaching for — two
  questions asked together are only confusing when one presupposes the other's answer.
- **Traversal is now dependency-driven, not order-driven.** The prior instruction was "walk each
  branch depth-first, resolving dependencies before moving to siblings", which allows a constraint
  discovered on branch 4 to invalidate branch 1. Working the frontier makes that impossible: a
  question is only asked once everything it depends on is settled.
- **The session has a hard stop condition.** "After all branches are resolved" becomes *the frontier
  is empty* — every branch visited, nothing silently assumed. A satisfied-sounding human no longer
  ends the session; a new failure-mode row makes the skill name what is still open instead.
- **Environment facts are delegated, non-blocking.** A frontier question needing a fact from the
  codebase or filesystem dispatches a subagent (Haiku per `rules/common/model-selection.md`) rather
  than asking the human. A running exploration is an unsettled prerequisite, so only the questions
  downstream of it wait — the rest of the round is asked immediately.
- Round cap and subagent routing are Forge additions, not upstream. Upstream asks the whole frontier
  with no ceiling; the cap of 5 keeps a round inside a human's working memory and preserves the HITL
  gate that PRINCIPLE 1 requires. Both skills now declare `[HITL]` explicitly, which neither did.
- Command stubs, the `/user:grill-me` row in the command reference, and the `origin:` frontmatter on
  both skills updated. `origin:` now credits Matt Pocock directly rather than relying on the body
  credit line alone.

### Source

Assimilated from Matt Pocock's `grilling` skill
(`github.com/mattpocock/skills` · `skills/productivity/grilling/SKILL.md`) via `/assimilate`.
The upstream skill has been rewritten since Forge first adapted it — Forge's `one question at a
time` rule was a faithful copy of the earlier version, which upstream has since reversed.

### Known gap

- `/ia` carries its own `ask questions one at a time` rule (`SKILL.md` lines 38 and 101) while
  delegating to `/grill-with-docs`. Left unchanged in this release and recorded here rather than
  silently reconciled.

---

## v3.20.0 — 2026-08-07

**New skills `/brd-review` and `/ord-review`** — the requirements pack's own Tier 1 control, mechanised

### Added

- `/brd-review` 1.0.0 and `/ord-review` 1.0.0 — `[AFK]` advisory conformance reviews against the two
  handoff gates published in the `requirements-documents` pack. `/brd-review` applies the BRD gate
  (bar BH-1 – BH-4, supporting BH-5 – BH-10, the `[TBD]` treatment rule and its two limits);
  `/ord-review` applies §7.1 (bar OH-1 – OH-7, supporting OH-8 – OH-13) and adds three checks only
  the downstream hop can make: the §7.3 scan, where content the ORD must refuse to produce is
  reported as a **defect rather than a gap** because gaps drive the maturity tier and defects do not;
  the §5 tier rule, where the tier is the weakest status carried by any **KPP-bearing** requirement
  rather than the weakest anywhere; and §2.1, where a technical target is an antipattern **regardless
  of how well it traces**. Both derive one of the gate's four outcomes mechanically from the verdicts
  and emit no score — a percentage is trusted more than a conformance review earns.
- **Why these two, and why now.** §8 of the ORD Intake and Maturity Standard names *"a named
  independent reviewer on every ORD, who did not author it"* as its highest-value Tier 1 control and
  states that its absence causes **silent defect survival**. Every pass over that pack — including
  both `/critic` passes at pack v1.3 — has been its own author's, which the v1.3 critique named as
  the unfixed root cause behind three P1s. These skills are that control, mechanised.
- **The criteria are read at review time, never recalled.** This is the load-bearing constraint: a
  criterion copied into a skill drifts from the standard silently, and the drift is invisible in the
  output. No BH or OH item, no outcome and no threshold is restated in either skill's own prose.
- `tools/build-review-criteria.py` and a `CRITERIA.md` per skill — **the fix for a defect in the
  first cut of these skills.** They resolved the pack by path and stopped where it was absent; the
  pack is held locally and is not in this repo, so both skills were inert for everyone who cloned
  Forge and worked only on the author's machine. The generator now reads the pack and emits a
  stamped extract into each skill, committed like `build-forge-codex.ps1`'s output and never
  hand-edited. Sourcing order is the live pack first (authoritative), then the extract; where both
  are present and disagree, the pack wins and the extract is stale.
  - **Every report names the pack version it applied.** A verdict is only meaningful against a named
    bar — the pack's own thesis, applied to the review of it.
  - **`--check` fails the build on divergence and skips where no pack is held**, which is the CI
    case and is correct: only the pack's custodian can regenerate. Verified against all four states
    — current, drifted, restored, and pack-absent.
  - The generator **fails loudly on a missing section marker** rather than emitting a partial
    extract. A silently truncated criterion is worse than a failed build: the review still runs, and
    applies a criterion that lost half its text.
  - Extract sizes are 16 KB (BRD) and 63 KB (ORD, including the worked example ORD and the three
    desk references). The gate criteria themselves are ~15 KB — the earlier judgement that bundling
    was infeasible rested on measuring whole source files rather than the sections actually applied.
- `brd-review/GATE-PROTOCOL.md` — the protocol both gates share, cited by `/ord-review` by path
  rather than duplicated: the four-verdict vocabulary, the evidence rule (a verdict with no citation
  is an assertion), outcome derivation with its precedence order, refusal-and-authority handling, and
  the report format. It carries **no criterion** — protocol is tooling and has no home in the pack,
  which is barred from referencing Forge skills.
- **Refusal is recorded, not exercised.** The refusal outcome at both gates depends on the Tier 1
  control *"right to declare an ORD not-ready and refuse handoff"*, which the standard states is not
  currently held. Both skills report it as recorded, name the absent bar items, and state that the
  accumulation of those records is the evidence for establishing the control.

### Found while writing, and fixed in the pack

- **Both gates' second outcome had a hole**, and writing the derivation table is what exposed it.
  *Accepted with recorded gaps* / *Handed off with recorded gaps* was conditioned on an item in the
  **supporting** range being outstanding, so a document whose only gap was a declared one on a **bar**
  item matched no outcome row — met for the bar, not gap-free, and clear of the refusal. Neither gate
  stated which outcome wins when several apply, either; the precedence was being inferred from the
  worked assessment rather than stated. **Fixed at both gates in pack v1.4**, so `GATE-PROTOCOL.md`
  now quotes the precedence rather than reading it in. Same shape as the v1.3 defect where the worked
  example fell through all three outcomes — surfaced this time by mechanising the gate rather than by
  reading it, which is the argument for these two skills in one line.

---

## v3.19.0 — 2026-08-06

**New skill `/roap`** — grill a role definition into a single-page Role on a Page

### Added
- `/roap` 1.0.0 — fully HITL intake that produces `docs/roles/[role-slug]-roap.md`. Branches on **design** (role does not exist yet — answers are intent) or **document** (someone does the job today — answers are evidence), then asks nine questions one at a time: Role Title, Team, Reports To, Role Purpose, Key Accountabilities, Success Measures, Typical Activities & Allocation, Development Focus Areas, Key Relationships. The leading constraint is the page — capped sections (4–6 accountabilities, 3–5 measures, 4–7 activities, 2–3 development areas), allocation totalling exactly 100%, every success measure carrying a metric or named evidence source, and a ≤ 600-word page-fit check before review. Success measures follow `rules/requirements/language.md` (declarative present, no modals). Positions only — the skill never names an individual or records personal data, so a ROAP stays a role artefact rather than a performance record. Questions and probes in `GRILL.md`; section schemas, page template, and the soft-measure worked example in `FORMATS.md`.

---

## v3.18.0 — 2026-07-13

**New skill `/brain-setup`** — scaffold and audit the Karpathy second-brain knowledge model across three tiers

### Added
- `/brain-setup` 1.0.0 — sets up or audits the three-tier Raw/Wiki model (global `~/.claude/knowledge/`, company `~/.claude/companies/[name]/knowledge/`, and per-project folders), enforces a **mandatory human-declared scope** for every project (`personal` stays under the global tier permanently, whatever company context is active; `company` stays segregated under the company tier until deployment), and establishes the company `Wiki/pending-changes.md` ledger of potential/confirmed knowledge changes from in-flight company projects. Scope's sole source of truth is the `_scope.md` marker in the project's knowledge folder — **absence means company-restricted** (never shared, moved, or compiled into the global tier), so company information cannot leak global by omission and nothing is ever written to record restriction. `scope: company` must name an existing company install; scope change `company` → `personal` is forbidden in-skill (git history/team remote — manual action only); folder moves are typed-`CONFIRM`-gated per project with a git-sync warning. Design grilled via /grill-me and hardened via /critic (1 P1, 4 P2, 5 P3 — all resolved). Templates in `FORMATS.md`.

### Deferred (backlog 2026-07-13)
- **P2** — scope enforcement in `/ingest` and `/add-project` (read `_scope.md`, treat absence as restricted, ask scope at creation, pending-changes prompt): until it lands the scope model is only binding while `/brain-setup` runs.
- **P3** — merge-on-deploy: `/deploy` first needs a post-deployment cleanup hook, then fold a deployed company project's Wiki into the company Wiki and resolve its pending-changes rows; personal projects permanently exempt.

---

## v3.17.4 — 2026-07-10

**`write-a-skill` craft guidance gains the Negation failure mode** — assimilated from Matt Pocock's `writing-great-skills` skill + GLOSSARY (github.com/mattpocock/skills)

### Changed
- `/write-a-skill` 1.2.0 → 1.3.0 — added **Negation** to the skill-prose failure modes, the one substantive concept its `CRAFT.md` adaptation was missing. `CRAFT.md` gains a new **"Negation: Prohibition vs Guardrail"** section, a Failure Modes row, a Vocabulary entry, and a "Never" rule; the `SKILL.md` failure-modes quick-reference gets a matching row. (`CRAFT.md` was already origin-credited to this same source.)

### Assimilation notes
- **Resolved a real conflict, didn't just import it.** Pocock's Negation ("steering by prohibition backfires — frame positively") appears to contradict Forge PRINCIPLE 2 (*Negative Space Programming* — explicit "never" rules). The adaptation reconciles them by splitting "never" into two tools: **steering prohibitions** on the happy path (weak — reframe as a positive leading word) vs **guardrail prohibitions** on consequential/irreversible actions (strong — keep them; this is the negative space PRINCIPLE 2 protects). Net effect sharpens PRINCIPLE 2 rather than weakening it. No `PRINCIPLES.md` edit.
- **Already covered:** predictability, leading words, completion criteria, information hierarchy, split-by-invocation/sequence, pruning tests, invocation-load tradeoff, and ~16 GLOSSARY terms — all present in `CRAFT.md` from the original assimilation. No new skill created.
- **Dropped:** low-value GLOSSARY labels (Steering, Granularity, Post-Completion Steps) whose concepts `CRAFT.md` already conveys — adding the bare terms would fail CRAFT's own no-op test.

---

## v3.17.3 — 2026-07-10

**`/handoff` gains a secret-redaction rule** — assimilated from Matt Pocock's `handoff` skill (github.com/mattpocock/skills)

### Changed
- `/handoff` 1.0.0 → 1.1.0 — added an explicit **never-carry-secrets** rule: `HANDOFF.md` is a tracked workspace file read by `/continue`, so anything written to it is persisted. Never reproduce API keys, passwords, tokens, or PII surfaced during the session — reference where the value lives (env var, secrets manager, ticket) and redact anything sensitive that must be mentioned. Added a matching Failure Modes row. (Matt Pocock was already credited inline; the Forge `handoff` skill was originally adapted from this same source.)

### Assimilation notes
- **Kept:** the source's redaction instruction — the one point not already present in Forge's richer `handoff` skill; aligns with the security baseline ("never log raw bodies that may contain credentials or PII") and matters more in Forge because the handoff is a *persisted* artifact, not ephemeral scratch.
- **Dropped:** "save to the OS temp directory, not the workspace" — conflicts with Forge convention (Principle 6). Forge deliberately writes `docs/HANDOFF.md` in-workspace so `/continue` reads it and `--archive` snapshots it; the source treats the handoff as ephemeral. Forge's model is intentional and retained.
- **Already covered:** handoff summary, suggested-skills section, reference-don't-duplicate, argument tailoring. No new skill created.

---

## v3.17.2 — 2026-07-10

**Grilling skills sharpen the fact-vs-decision boundary** — assimilated from Matt Pocock's `grilling` skill (github.com/mattpocock/skills)

### Changed
- `/grill-me` 1.0.0 → 1.1.0 — the codebase-lookup rule is rewritten into an explicit **fact-vs-decision boundary**: *facts you look up; decisions you put to the human* — explore and answer any question the code can settle, but never decide on the human's behalf to keep the session moving. Added the rationale behind one-question-at-a-time (asking several at once is bewildering and buries the decision) and a first-time inline credit to Matt Pocock.
- `/grill-with-docs` 2.0.0 → 2.1.0 — same fact-vs-decision sharpening and one-at-a-time rationale applied to its Rules, so both grilling entry points give one consistent answer. (Matt Pocock was already credited inline.)

### Assimilation notes
- **Kept:** the crisp *look-up-facts / decide-nothing-for-the-human* split — it maps directly onto Forge Principle 1 ("The AI Executes. The Human Decides.") and hardens the existing lookup rule.
- **Changed:** phrased the decision half as an explicit Forge negative-space rule (*never decide on the human's behalf*); applied to both grilling skills for consistency.
- **Dropped:** the rest of the source — already covered, and more richly, by the existing grilling skills (CONTEXT.md grounding, term-conflict callouts, Shared Understanding Summary, next-stage routing, ADR offering). No new skill created.

---

## v3.17.1 — 2026-07-10

**`/build` gains an explicit test-execution cadence** — assimilated from Matt Pocock's `implement` skill (github.com/mattpocock/skills)

### Changed
- `/build` 1.2.0 → 1.2.1 — Step 3 (Execute with TDD) now states an explicit **test-execution cadence**: typecheck regularly and run single test files regularly during the RED/GREEN cycle, and run the **full suite once at ticket end** as the final gate before Step 4 review (a red full suite means the ticket is not done). Added a matching negative-space rule — *never run the full test suite after every change*. Credit noted inline in Step 3.

### Assimilation notes
- **Kept:** the tight-loop test rhythm — typecheck often, single files often, whole suite once at the end.
- **Changed:** attached the cadence to `/build`'s existing per-ticket TDD loop and phrased the whole-suite pass as the gate into Forge's `/review` step; expressed the "not every change" half as an explicit Forge negative-space rule.
- **Dropped:** "commit to the current branch" (per human decision — `/build` produces tested code only; committing stays out of its scope) and the rest of the source, already covered by `/build`'s existing TDD + `/review` wiring. No new skill created; Matt Pocock is already credited framework-wide in `PRINCIPLES.md`.

---

## v3.17.0 — 2026-07-10

**`/to-tickets` — plan/PRD → vertical-slice kanban tickets** — assimilated from Matt Pocock's `to-tickets` skill (github.com/mattpocock/skills)

### Added
- `/to-tickets` v1.0.0 — the missing "Kanban stage" that `/write-prd` hands off to. Converts a plan, PRD, spec, or conversation into a set of **vertical-slice tickets** (tracer bullets — each a narrow but complete path through every layer, independently demoable), sized to the **smart zone (<100k tokens)**, with **genuine, minimal blocking edges** and `[HITL]`/`[AFK]` tags. HITL by design: drafts autonomously, then **quizzes the human on granularity and blocking edges before writing** to `docs/kanban.md` in dependency order. Wide refactors are sequenced via **expand–contract** (one batch per ticket, CI green after each) rather than forced into a tracer bullet. "What to build" describes end-to-end user behaviour, never a layer-by-layer list. Delegates oversized slices to `/break-down`, sizing bands to `/estimate`, and external export to `/jira`.

### Changed
- `/break-down` 1.0.0 → 1.1.0 — reoriented toward **vertical-slice-first** to align with `/to-tickets`: a ticket touching several layers is now treated as a healthy tracer bullet, and **layer-based splitting is an explicit last resort** used only when a vertical slice still exceeds the smart zone (the old "touches multiple layers → split further" advice is gone). Cross-references `/to-tickets` as the plan→tickets entry point.
- `/write-prd` 2.1.2 → 2.1.3 — Phase 2 next-steps now names `/to-tickets` as the Kanban stage instead of describing it abstractly.
- `/commands` reference and README pipeline row/flow updated; README skill count 107 → 108; CLAUDE.md registry count corrected to 108.

### Assimilation notes
- **Kept:** vertical-slice/tracer-bullet discipline, quiz-before-publish, minimal genuine blocking edges, topological ordering, expand–contract for wide refactors, "end-to-end behaviour not layer lists", domain-vocabulary + ADR grounding.
- **Changed:** `.scratch/` files and GitHub/native issue publishing → Forge's `docs/kanban.md`; "one context window" → the smart zone; `/implement` + "work the frontier" → Forge's `/build`; oversized-slice handling → `/break-down`.
- **Resolved the layer-vs-vertical tension:** adopted vertical-first everywhere and nudged `/break-down` to match, so the two ticket-shaping skills give one consistent answer.

---

## v3.16.0 — 2026-07-10

**`/review` two-axis overhaul + per-ticket wiring into `/build`** — assimilated from Matt Pocock's `code-review` skill (github.com/mattpocock/skills)

### Changed
- `/review` 1.0.0 → 2.0.0 — rebuilt around a **two-axis** methodology adapted from Matt Pocock's `code-review`. A **Spec axis** (does the diff fulfil its originating requirement — missing behaviour, scope creep, incorrect implementation, checked against the active PRD/ticket) and a **Standards axis** (project ADRs/CONTEXT/coding standards plus an immutable Fowler code-smell baseline) are now judged by **isolated parallel sub-agents** so neither contaminates the other, then reported separately without merging or re-ranking. Adds **fixed-point diff pinning** (never review the codebase blind), the **"repo overrides"** doctrine (documented standards beat the baseline; tooling-enforced rules skipped; smells are judgment calls, never hard P1s), and a new supporting reference `review/smell-baseline.md` holding the twelve smells. Retains Forge's P1/P2/P3 severities, advisory-by-default stance, and ADR/CONTEXT/PRD sources of truth. Attribution recorded in frontmatter `origin:` and the skill body.
- `/build` 1.1.0 → 1.2.0 — added **Step 4 — Post-Build Review** to the per-ticket execution loop: once a ticket's `/tdd` cycle is green, `/review` runs on that ticket's diff before the next ticket. AFK and advisory; a **P1 finding pauses** the loop for a human decision (fix now / defer to backlog / stop) — never auto-fixed, never silently passed. Subsequent loop steps renumbered (sign-off → 5, mark-done → 6, checkpoint → 7); Rules, Pipeline Position, and Failure Modes updated.

### Assimilation notes
- **Kept:** two-axis isolation via parallel sub-agents, fixed-point diff scoping, the Fowler smell baseline, the repo-overrides doctrine, aggregate-without-merging.
- **Changed:** git plumbing → Forge's kanban-driven ticket diffs; source's categories → Forge P1/P2/P3; standards sources → Forge ADR/CONTEXT/coding-rules; `general-purpose` agents → Forge sub-agent + model-selection routing.
- **Dropped:** a second standalone `/code-review` command (Forge already owns this slot with `/review` — Principle 6, Reference Don't Duplicate).

---

## v3.15.0 — 2026-07-10

**`/prototype` gains the Logic + UI Prototype methods and a pick-a-branch decision** — assimilated from Matt Pocock's `prototype` skill (github.com/mattpocock/skills)

### Changed
- `/prototype` 1.0.0 → 2.0.0 — reframed around **answering one named design question**, with a new **"Pick a branch"** decision (logic/state question → Logic Prototype; visual/UX question → UI Prototype) and a mandatory **Step 0: name the question** before coding. Adds two methodology references:
  - `prototype/logic-prototype.md` — build the logic as a **pure, liftable module** behind a **throwaway interactive harness** (TUI that clears each tick, renders current-state + keyboard shortcuts, loops init→keystroke→dispatch→re-render), with a module-shape heuristic (pure reducer / state machine / pure-function-set / stateful class), purity rules (logic imports nothing from the harness; nothing flows backward; no I/O or control-flow logging in the logic), one-command run via the project task runner, and "surface the state after every action".
  - `prototype/ui-prototype.md` — build **3–5 structurally different variants** (distinct layout/hierarchy/primary action, never cosmetic) behind a **dev-only switcher** (URL-driven, keyboard nav, gated out of production), read-only with stubbed mutations, reusing existing data-fetching and the project's component library. Two sub-shapes: **A** (variants inside the existing page, preferred) and **B** (throwaway route, last resort). Winning variant is rebuilt under real constraints; losers + switcher go to the throwaway branch. Web/React patterns framed as the concrete case, generalised for other platforms.
  Keeps Forge's `/prototype` folder convention (never `src/`), `LOGIC.md`/`UI.md` findings notes, and the no-tests/no-reuse/no-silent-carryover rules.
- `/write-prd` 2.1.1 → 2.1.2 — the `/prototype` cleanup step now **preserves before it deletes**: the spike is committed to a throwaway branch `prototype/[feature-name]` with a pointer recorded in the PRD's Implementation Decisions before `/prototype` is removed from the working tree (Principle 8, Every Decision Gets Recorded). If no git branch can be created, the spike is left in place rather than destroyed.

### Assimilation notes
- **Kept:** question-first framing, the logic-vs-UI branch decision, both prototype methods (Logic: pure-module-behind-throwaway-harness + module-shape heuristic + purity rules; UI: structurally-different variants behind a dev-only switcher, sub-shapes A/B, read-only), surface-the-state, one-command run, no-tests/no-reuse anti-patterns.
- **Changed:** "place spike adjacent to target" → Forge's single `/prototype` folder; UI method's React/Next specifics (`?variant=`, `NODE_ENV`, shadcn) generalised to "the web case, adapt per platform"; findings wired into Forge's `LOGIC.md`/`UI.md` notes and `/write-prd` handoff.
- **Adapted the preservation conflict:** Pocock preserves the spike on a throwaway branch; Forge previously deleted `/prototype` outright — adopted preserve-on-branch so the code survives as recorded evidence while Forge keeps its clean-working-tree convention. (This also matches Pocock's UI cleanup: losers + switcher to the throwaway branch, winner rebuilt in `src/`.)

---

## v3.14.0 — 2026-06-19

**`/write-ac` — PRD + ORD → Jira Capability acceptance criteria**

### Added
- `/write-ac` v1.0.0 — transforms an authored PRD and ORD into testable Jira acceptance criteria positioned by altitude. Phase 1 (AFK) reads the PRD (`PRD-NNN` stories), the ORD (`ORD-NNN` requirements, `[KPP]` tags), and the joined cross-link matrix, resolves the linked Jira Capability from `external_ids.jira`, and sorts every requirement — KPPs and headline functional outcomes promote to Capability-level AC; detailed story criteria, edge and error cases flow to child Epics/Stories — presenting the split for confirmation. Phase 2 (HITL) translates each requirement into a testable AC (functional → Given/When/Then; operational → threshold + measurement method, kept verbatim), carries the `PRD-NNN`/`ORD-NNN` source ID into each criterion, assigns stable `AC-NNN` IDs, and writes `docs/ac/[capability]-AC.md`. Jira push is optional and gated behind a typed `PUSH` confirmation; child issues that do not yet exist are listed for the human to create, never auto-created. Consumes requirements — never authors them, and never resolves BRD↔PRD↔ORD traceability (that stays in `/write-prd`, `/write-ord`, `/write-reqs`). Handles PRD-only or ORD-only inputs. Sits downstream of `/write-reqs` and feeds `/jira` and `/link-jira`.

---

## v3.13.0 — 2026-06-19

**`/write-reqs` — joint PRD + ORD authoring from a single source**

### Added
- `/write-reqs` v1.0.0 — authors a PRD and an ORD together from one source, per ADR-0001 (BRD is the single origin; PRD and ORD are siblings). Phase 1 (AFK) reads the BRD and source material once and classifies every need by nature — functional ("what the system does") → PRD, operational/NFR ("how it runs") → ORD — splitting dual-nature needs into a linked pair; this phase is ungated routing only. Phase 2 (HITL) delegates authoring end-to-end to `/write-prd` then `/write-ord`, each keeping its own confirmation gate, then runs a cross-link pass that fills the bidirectional BRD↔PRD↔ORD traceability columns neither sibling can complete standalone (PRD's `ORD NFR Ref`, ORD's `PRD Req`) and enforces the reciprocal NFR-home rule (PRD cites, ORD owns). Orchestrates the two sibling skills — never reproduces their templates or quality rules — resolving the orchestrate-vs-inline question left open in ADR-0001.

### Fixed
- Command reference (`/commands`) and README were missing `/write-ord` (shipped in v3.12.0 but never listed) — added both `/write-ord` and `/write-reqs` to the Pipeline rows; corrected the README skill count 104 → 106.

---

## v3.12.0 — 2026-06-19

**`/write-ord` — Operational Requirements Document generator; `/write-prd` ID scheme aligned**

### Added
- `/write-ord` v1.1.0 — ingests a call transcript, meeting notes, document, or conversation context and synthesizes a structured ORD organized by ISO/IEC 25010:2023 quality characteristics (Performance Efficiency, Reliability, Security, Compatibility, Flexibility, Maintainability, Interaction Capability, Functional Suitability, Safety). Two-phase AFK ingest → HITL write with mandatory confirmation gate. Phase 1 reads the BRD if present (the ORD's origin), extracts and classifies operational requirements, tags provenance, identifies KPPs, flags vague statements, and surfaces coverage gaps. Phase 2 assigns stable flat `ORD-001` requirement IDs, writes testable quantified requirements, and populates a BRD-anchored Requirements Traceability Matrix (ORD req → 25010 characteristic → BRD objective → source), flagging orphan scope and BRD coverage gaps. Saves to `docs/ord/[system-name]-ORD.md`. The standalone ORD is a sibling of the PRD — both derive from the BRD; joint authoring is the planned `/write-reqs`. Full template and ISO/IEC 25010:2023 taxonomy (including 2011→2023 delta) in `REFERENCE.md`.

### Changed
- `/write-prd` v2.1.1 — renamed user-story IDs `US-NN` → `PRD-001` (flat, sequential) for symmetry with `/write-ord`'s `ORD-001` scheme; the PRD↔ORD traceability matrix now references `PRD-NNN`/`ORD-NNN` across both documents. Story concept unchanged (still canonical user stories). `manifest.json` write-prd entry corrected to 2.1.1 (was stale at 2.0.0 after PR #18).

---

## v3.11.0 — 2026-06-18

**`/teach` — stateful multi-session learning, assimilated from Matt Pocock**

### Added
- `/teach` v1.0.0 — teach a subject across sessions, grounded in the learner's real **mission** and pitched at their **zone of proximal development**; curates high-trust resources, delivers short self-contained HTML lessons, builds storage strength through desirable difficulty (spacing, interleaving, retrieval practice), and records insights as pedagogical ADRs. Workspaces live under `~/.claude/knowledge/learning/[topic-slug]/`. `SKILL.md` carries the workflow, gates, and pedagogy; `FORMATS.md` holds the MISSION / RESOURCES / learning-record / lesson / quiz formats. Reuses Forge's `/add-term` glossary convention, `/research` + research-first discipline, and the ADR/`/learn` record-everything spirit (PRINCIPLE 8) rather than duplicating them. Adapted from Matt Pocock's "teach" skill (github.com/mattpocock/skills) via `/assimilate`.

### Changed
- **All 104 skills** — added a `## Failure Modes` table and a `## Rules`/`## Never` section to every skill that lacked one, closing the P3 skill-completeness sweep (Failure Modes coverage 57% → 100%, Rules 93% → 100%). Each table is tailored to the skill's real failure conditions. Codex-native overrides `forge-update` and `grill-with-peer` updated in their own idiom; override review hashes refreshed. Documentation-only — no `forge_version` bump.
- Body attribution credits added to `accessibility`, `ai-first-engineering`, `context-health`, and `knowledge-onboard` (their `origin:` frontmatter named a source with no in-body credit).
- `grill-with-peer` — documented the <!--no-adapt-->`/grill-with-codex` (Claude) and `$grill-with-claude` (Codex)<!--/no-adapt--> command aliases inline, clarifying the intentional orphan stubs.

### Housekeeping
- CHANGELOG version coverage reconciled: `critic` v1.1.0 (the correctness/completeness/consistency fixes shipped under v3.8.1) and `ia` v1.3.0 (the Impact Assessment skill, added under v3.8.0) were present in `manifest.json` but not previously tied to their version numbers here.

---

## v3.10.1 — 2026-06-18

**Skill-craft guidance assimilated into `/write-a-skill`**

### Added
- `write-a-skill` v1.2.0 — new `CRAFT.md` reference covering the craft of skill prose: **leading words**, checkable **completion criteria**, the 3-tier **information hierarchy**, the invocation-load tradeoff (adapted to Forge's dual-invocation convention), pruning discipline (**no-op / sediment / sprawl** tests), a failure-modes table, and a vocabulary table. Adapted from Matt Pocock's "Writing Great Skills" (github.com/mattpocock/skills) via `/assimilate`.

### Changed
- `write-a-skill` `SKILL.md` — added a "Writing well" pointer to `CRAFT.md`, sharpened Description Requirements (front-load the leading word, one trigger per branch, prune the description harder than the body), added a craft item to the Review Checklist, and added a Failure Modes table (the skill previously had none).

---

## v3.10.0 — 2026-06-14

**Scan-first build/spawn gate**

### Added
- `/scan-first` v1.0.0 — verify a ticket or task brief against live source before building or spawning agents on it; treats examples, counts, and "this is open" claims as hypotheses until checked, classifies each item OPEN/GHOST/PARTIAL, and gates agent spawning (not just sizing). Promoted from instinct-003 (`scan-engine-before-coverage-tickets`, 5 observations across solo TDD builds and multi-agent waves in PROJ-003).

---

## v3.9.0 — 2026-06-06

**Dual-runtime Forge — <!--no-adapt-->Claude Code and Codex<!--/no-adapt--> from one repository**

### Added
- `/grill-with-peer` v1.0.0 — shared cross-model challenge protocol; <!--no-adapt-->Claude delegates to Codex and the Codex-native override delegates to Claude<!--/no-adapt-->, with explicit consent, redaction, non-interactive execution, and transparent reconciliation
- <!--no-adapt-->`/grill-with-codex` and `$grill-with-claude`<!--/no-adapt--> — thin runtime aliases that route to the shared peer-grilling protocol without duplicating workflow logic
- `/graphify` <!--no-adapt-->Claude<!--/no-adapt--> command stub and manifest entry — restores parity for the upstream graphify skill
- `plugins/forge-codex/` — committed Codex plugin generated from the shared `global/.claude/` workflow source, with reviewed Codex-native overrides
- `.agents/plugins/marketplace.json` — repository marketplace entry for Codex installation
- `tools/build-forge-codex.ps1` — deterministic Codex plugin generation
- `tools/test-forge-parity.ps1` and `.github/workflows/forge-parity.yml` — fail when shared skills are missing, versions drift, generated output is stale, or machine-specific paths enter the plugin
- `plugins/forge-codex/compatibility.json` and `tools/update-forge-codex-overrides.ps1` — explicit review ledger for runtime-specific overrides; parity fails when a shared source changes until its Codex override is reviewed
- `global/.claude/commands/raid.md` — restores the missing <!--no-adapt-->Claude Code<!--/no-adapt--> command stub so every shared skill is invocable in both runtimes

### Changed
- Forge now supports <!--no-adapt-->Claude Code and Codex<!--/no-adapt--> under one shared framework version and changelog
- Codex project templates use `AGENTS.md`, `.agents/skills/`, and `.codex/forge/`
- Codex runtime differences are isolated to documented native overrides instead of silently diverging

---

## v3.8.2 — 2026-06-06

**New skill: /vibe-security**

### Added
- `/vibe-security` v1.0.0 — active security auditor for AI-generated codebases. Produces severity-ranked findings (Critical → High → Medium → Low) with before/after fixes. Loads technology-specific reference files on demand (Supabase RLS, Stripe, mobile, AI/LLM, deployment, data access). Activates proactively when writing or reviewing auth, payment, database, or API key code. Compatible with both <!--no-adapt-->Claude Code (`/vibe-security`) and OpenAI Codex (`$vibe-security`)<!--/no-adapt-->.
- 9 reference files covering: secrets & env vars, database security, authentication, rate limiting, payments, mobile, AI/LLM integration, deployment, and data access.
- `agents/openai.yaml` for Codex compatibility.
- Adapted from [Chris Raroque / Aloa](https://github.com/raroque/vibe-security-skill) — MIT licensed.

---

## v3.7.1 — 2026-06-01

**Critic fixes — correctness, completeness, consistency**

### Fixed
- `/forge-install` v2.0.1 — scenario detection script now uses PowerShell ReparsePoint check for Windows junctions; `[ -L ]` alone returns false for NTFS junctions and would misidentify an already-linked machine as needing migration
- `forge-sequence.mmd` — added `/qa-report` step to Phase 6 pipeline (was missing since v3.6.0); fixed `qa-plan.md` filename reference to `qa-plan-[feature].md`
- `/build` v1.1.0 — testplan pre-flight check upgraded from passive read to active warning gate; prompts to run `/testplan` first if no testplan file found
- `/qa-report` v1.1.0 — added step 0: identify active feature from `docs/prd/active/` and validate report filename matches; confirms save path before writing
- `/write-a-skill` v1.1.0 — "After Writing Files" now requires manifest version bump on skill updates and CHANGELOG entry; frozen version numbers explicitly called out as an error
- `manifest.json` — corrected stale versions: `context-health` 1.0.0→1.1.0, `write-prd` 1.0.0→1.1.0, `write-article` 1.0.0→1.1.0, `knowledge-health` 1.0.0→1.1.0

---

## v3.7.0 — 2026-06-01

**Junction-based sync — install.sh, /forge-install, /forge-update rewritten**

### Changed
- `install.sh` v2.0.0 — rewritten to create junctions (Windows: `mklink /J`) and symlinks (Mac/Linux: `ln -s`) for `skills/`, `commands/`, `rules/` dirs and 4 loose framework files (`CHANGELOG.md`, `PRINCIPLES.md`, `SOUL.md`, `forge-sequence.mmd`). Removes copy and backup steps entirely. Idempotent — skips already-linked targets. User-owned dirs (`knowledge/`, `instincts/`, `tokens/`, etc.) are never touched. Platform auto-detected via `$OSTYPE`/`uname`.
- `/forge-install` v2.0.0 — auto-detects scenario: fresh install, legacy migration, already linked (no-op), re-link, or iOS. Migration flow moves repo from any detected location (incl. `OneDrive/Forge`) to `~/forge`, then runs `install.sh`. iOS branch provides PR-only contributor guidance. HITL confirmation required before any file system changes.
- `/forge-update` v2.0.0 — simplified to `git pull` + version check + CHANGELOG display. Drops `update.sh` dependency entirely. Checks junctions are in place before pulling; redirects to `/forge-install` if not. Updates `forge-version` stamp preserving original `installed:` date.
- `update.sh` — deprecated with notice at top of file. Retained for backwards compatibility with legacy copy-based installs. Not called by any skill or `install.sh` going forward.

---

## v3.6.0 — 2026-06-01

**New skill: /qa-report — QA execution evidence artefact**

### Added
- `/qa-report` v1.0.0 — formalises QA session results into a datestamped evidence artefact at `docs/tests/results/[feature]-YYYY-MM-DD.md`. Prompts for structured evidence (CI run link, automated test output file, screenshot folder), records pass/fail/waived per TC-NNN item, computes a summary verdict, and sets an approve gate status. Pipeline: `/testplan` → `/tdd` → `/qa-plan` → *human tests* → `/qa-report` → `/approve`.

### Changed
- `/approve` v1.1.0 — QA report hard-block gate added as step 2 (before PII check). Hard-stops if no `docs/tests/results/[feature]-*.md` exists, or if the report's approve gate status is `Blocked` (unresolved P1 failures). All subsequent steps renumbered (3–14). Two new Failure Mode rows added.
- `/qa-plan` v1.1.0 — output renamed from `docs/qa-plan.md` to `docs/qa-plan-[feature-name].md` for naming consistency with `/testplan`. Closing prompt updated to direct user to `/qa-report` before `/approve`.

---

## v3.5.0 — 2026-05-29

**New skills: /forge-init, /forge-update + /ingest scope prompt + /context-health Intent Layer + category fields**

### Added
- `/forge-init` v1.0.0 — generates <!--no-adapt-->`~/.claude/CLAUDE.md` and `~/.claude/AGENTS.md`<!--/no-adapt--> from a single source of truth. Writes skill-loading instruction and standing instructions (git safety, push confirmation, HITL gates, context limit) for <!--no-adapt-->Claude Code<!--/no-adapt-->. Overlays company config (ai_human_signoff_required, ai_data_restrictions, ai_monthly_spend_cap_usd) when `active_company` is set. Called automatically by `/company-add` as its final write step; runnable standalone after config changes or Forge upgrades. `compatibility: codex: unsupported` (writes to <!--no-adapt-->`~/.claude/` which is Claude Code's directory<!--/no-adapt-->).
- `/forge-update` v1.0.0 — self-update skill for Forge. Ensures `~/forge` clone exists, pulls latest, version-checks current vs incoming, surfaces the CHANGELOG section for the new version, confirms before running `update.sh`. Warns to start a new session after install.

### Changed
- `/company-add` v1.3.0 — runs `/forge-init` silently as its final write step, regenerating `~/.claude/CLAUDE.md` with company config overlays applied immediately after setup
- `/ingest` v1.2.0 — structured scope prompt replaces open-ended "which Raw/ folder?" question for all three modes. Reads active projects from `registry.md`, presents a numbered list, pre-highlights any project matching the current working directory, falls back silently to global when no projects registered. Frontmatter description corrected to reflect actual scope behaviour.
- `/context-health` v1.1.0 — Intent Layer child node recommendations added (adapted from Railly Hugo / Crafter Station, Tyler Brandt's Intent Layer framework). Phase 1 now scans first-level source directories (`src/`, `app/`, `lib/`, `packages/`, `services/`, `api/`, `components/`), flags subdirectories exceeding 20k tokens without an `AGENTS.md`, and adds a Child Node Recommendations section to the report with an inline `AGENTS.md` template. 3 new failure modes, 4 new rules.

### Housekeeping
- `category:` frontmatter field added to all 94 skill `SKILL.md` files — aligns with the README skill table groupings: `pipeline`, `ideation`, `session`, `code-quality`, `knowledge`, `metrics`, `pi-release`, `sprint`, `maintenance`, `company`, `framework`

---

## v3.4.0 — 2026-05-28

**Front-gate Phase 5 decision gate + sequence diagram documentation + install.sh auto-pull**

### Changed
- `/front-gate` v1.1.0 — Phase 5 revised from AFK write to HITL submission decision gate:
  - Option 1: **Submit to Jira** — saves brief with `status: pending-jira` to `docs/requests/YYYY-MM-DD-[slug].md`; flagged for company Jira integration to pick up
  - Option 2: **Save as draft** — saves brief with `status: draft` to `docs/requests/YYYY-MM-DD-[slug].md`
  - Option 3: **Discard** — exits without writing anything to disk
  - Rule added: nothing is written to disk until a Phase 5 selection is made — Phase 4 approval alone is not sufficient
  - FORMATS.md updated: YAML frontmatter added to Request Brief template (`status: draft | pending-jira`); `status` field rule added
  - Phase 4 cancel intent clarified: use when the brief itself is wrong; Discard in Phase 5 for a change of mind after approval
  - Failure mode added: re-prompt on invalid Phase 5 input
- `~/.claude/forge-sequence.mmd` — rewritten to 12-phase pipeline; Phase 0 (/front-gate) added; all phases numbered; company, framework, and new skills added to bottom notes

### Added
- `docs/diagrams/` — 13 Mermaid sequence diagrams added to the repo: individual phase diagrams for Phases 0–11 plus `framework-complete.mmd` (full pipeline). Render at [mermaid.live](https://mermaid.live) or any Mermaid-compatible tool.

### Fixed
- `install.sh` — auto-pulls latest from GitHub before installing when run inside a git clone; re-reads `forge_version` after pull so the installer banner shows the updated version; correct usage comments added

---

## v3.3.0 — 2026-05-28

**New skill: /front-gate**

### Added
- `/front-gate` v1.0.0 — structured intake for non-technical users submitting an idea or request for team consideration. Middle ground between `/grill-me` (no doc context) and `/grill-with-docs` (full codebase). Grills the requestor one question at a time using plain language and example answers. Checks `knowledge/systems/` for constraints on any mentioned systems and surfaces conflicts inline before continuing. Produces a Request Brief saved to `docs/requests/YYYY-MM-DD-[slug].md`.
  - Phase 1 [AFK]: interpret — restates idea in plain language, confirms with requestor, reads knowledge base for mentioned systems (silent)
  - Phase 2 [HITL]: grill — 7 questions one at a time: Problem Statement, Objective, Metrics (optional — baseline + goal), What Is Needed, Risk of Doing Nothing, Negative Impacts, Brief Summary
  - Phase 3 [AFK]: compile answers into Request Brief using `FORMATS.md` template
  - Phase 4 [HITL]: review gate — "yes / edit / cancel" before writing to disk
  - Phase 5 [AFK]: write to `docs/requests/YYYY-MM-DD-[slug].md`, confirm with next-step suggestions *(revised to HITL decision gate in v3.4.0 — see above)*
  - Integration: `/idea`, `/grill-with-docs`, `/write-prd`, `/ingest`, `knowledge/systems/*/Wiki/`

---

## v3.2.0 — 2026-05-28

**New skill: /caveman (assimilated from Matt Pocock / AIHero.dev)**

### Added
- `/caveman` v1.0.0 — behavioral toggle that strips articles, filler, pleasantries, and hedging from AI responses to reduce output token usage by ~75%. Technical accuracy fully preserved. State persisted in `preferences.md` (`caveman-mode: on/off`). Safety exception auto-pauses for all HITL gate confirmations and destructive action prompts. Deactivate with `/caveman --off` or "normal mode".
  - Origin: Adapted from Matt Pocock (AIHero.dev / github.com/mattpocock/skills)

---

## v3.1.0 — 2026-05-28

**New skill: /seo (assimilated from Affaan Mustafa / ECC)**

### Added
- `/seo` v1.0.0 — SEO audit and remediation planning. Reads source files directly (no external crawl tool required), ranks findings by severity, and produces a dated report to `docs/seo/`.
  - Phase 1 [AFK]: orient scope — reads `CLAUDE.md`, locates `robots.txt`, `sitemap.xml`, and HTML template layer; prompts for scope if no flag passed
  - Phase 2 [AFK]: audit against three-tier taxonomy — Critical (crawlability: robots, canonicals, redirects, broken sitemaps), High (on-page: titles, metas, headings, JSON-LD, Core Web Vitals), Medium (content: thin pages, alt text, orphans, cannibalization)
  - Phase 3 [HITL]: presents ranked findings, confirms which severity tiers to address before creating any tickets
  - Phase 4 [AFK]: writes `docs/seo/audit-YYYY-MM-DD.md` using `FORMATS.md` template; assigns `SEO-YYYYMMDD-NNN` IDs
  - Phase 5 [HITL]: optional kanban ticket creation for confirmed findings — detail stays in report, kanban holds ID + one-liner only
  - Flags: `--audit`, `--page <path>`, `--schema`, `--vitals`, `--content`, `--analyze-only`
  - Integration: `/review` (template changes), `/build` (remediation tickets), `/qa-plan`, `/go-nogo`
  - Origin: Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC)

---

## v3.0.0 — 2026-05-28

**New skill: /test-coverage (assimilated from Affaan Mustafa / ECC)**

### Added
- `/test-coverage` v1.0.0 — reactive coverage gap remediation for existing codebases. Distinct from `/tdd` (proactive, test-first): this skill analyzes what's already written and closes the gaps.
  - Phase 1 [AFK]: detect framework via `tools/global.md` `test-runner` category, fall back to file-based detection (jest, vitest, pytest, cargo, maven/jacoco, go)
  - Phase 2 [AFK]: run coverage command, capture output
  - Phase 3 [AFK]: rank files below threshold worst-first; identify untested functions, missing branches, dead code
  - Phase 4 [HITL]: show gap analysis, confirm which files to address before writing anything
  - Phase 5 [AFK]: generate missing tests (happy path → error handling → edge cases → branch coverage); assigns TC IDs via `docs/tests/registry.md`; matches existing project test style
  - Phase 6 [AFK]: verify full test suite passes; re-run coverage
  - Phase 7 [AFK]: before/after comparison table; updates `preferences.md` for `/go-nogo` integration
  - Flags: `--analyze-only`, `--file <path>`, `--threshold <N>`
  - Threshold: reads from `CLAUDE.md`; defaults to 80% (quality-checklist.md standard)
  - Origin: Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC)

### Version note
Bumped to v3.0.0 — four skills added in one session (git-guardrails, jira, skill-health, test-coverage) completes a significant capability expansion.

---

## v2.9.0 — 2026-05-28

**New skill: /skill-health (assimilated from Affaan Mustafa / ECC)**

### Added
- `/skill-health` v1.0.0 — read-only structural audit of the Forge skill portfolio. Checks every manifest.json entry for: SKILL.md directory, command stub, required sections (Failure Modes, Rules), frontmatter completeness, CHANGELOG coverage for version bumps, and attribution credit lines in assimilated skills. Saves report to `~/.claude/knowledge/skill-health-report.md`.
  - 🔴 Critical: manifest orphans (no SKILL.md), missing frontmatter
  - ⚠️ Amber: missing sections, missing command stubs, CHANGELOG drift, attribution gaps
  - ℹ️ Info: directory orphans, orphaned command stubs, version mismatches
  - Flags: `--critical`, `--skill <name>`
  - Sprint-start integration: warns if overdue (>30 days)
  - Completes the Forge health triad: context-health (tokens) + knowledge-health (articles) + skill-health (skills)
  - Concept adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC); Forge-native implementation — no runtime telemetry or Node.js scripts required

---

## v2.8.0 — 2026-05-28

**New skill: /jira (assimilated from Affaan Mustafa / ECC)**

### Added
- `/jira` v1.0.0 — live Jira API integration with four subcommands:
  - `get <TICKET-KEY>` [AFK] — fetch ticket and produce structured analysis: requirements, acceptance criteria, test scenarios (happy/error/edge), dependencies, and recommended next steps
  - `comment <TICKET-KEY>` [HITL] — gather session progress from DEVLOG + kanban, preview comment, post on confirmation
  - `transition <TICKET-KEY>` [HITL] — fetch available transitions, present options, execute on selection; offers to sync `docs/kanban.md`
  - `search <JQL>` [AFK] — run JQL query and return a summary table (max 20 results)
  - `setup` [HITL] — guided credential configuration: MCP server (preferred) or env vars
  - Auth: MCP server → env vars fallback; never stores credentials in source files
  - Complements `/link-jira` (static ID mapping) with live API interaction
  - Origin: Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC)

---

## v2.7.0 — 2026-05-28

**New skill: /git-guardrails (assimilated from Matt Pocock)**

### Added
- `/git-guardrails` v1.0.0 — hard-blocks dangerous git commands via a `PreToolUse` hook, enforced at the <!--no-adapt-->Claude Code<!--/no-adapt--> tool level rather than the AI instruction level. Complements `rules/common/git-safety.md` (soft rules) with OS-level enforcement. Guided setup for project or global scope, with Windows/Git Bash compatibility notes. Includes deployable `block-dangerous-git.sh` hook script.
  - Blocks: `git push`, `git reset --hard`, `git clean -f/fd`, `git branch -D`, `git checkout .`, `git restore .`
  - Flags: `--project`, `--global`, `--verify`, `--remove`
  - Origin: Adapted from Matt Pocock (AIHero.dev / github.com/mattpocock/skills)

---

## v2.6.0 — 2026-05-25

**New skill: /company-update + critic resolution (16 issues)**

### Added
- `/company-update` v1.0.0 — post-install maintenance for company repos. Two modes:
  - `--reconfigure`: re-run any of the 8 grilling topics from `/company-add` against the existing config; shows a diff of changes before writing; fields from unselected topics are untouched
  - `--update-skills`: compare version fields of the 17 bundled skills against `~/.claude/skills/`; show an update inventory; copy newer versions on confirmation
  - `--all`: reconfigure then update-skills in sequence
- `decisions/ADR-001-one-company-per-install.md` — formal ADR documenting the one-company-per-install constraint: rationale (unambiguous path resolution, knowledge contamination risk, config conflicts), alternatives considered, and revisit criteria

### Changed
- `/company-add` v1.2.0 — multiple correctness and completeness fixes:
  - `setup.sh` template: replaced `sed -i` (broken on macOS — requires backup suffix) with portable `awk` equivalent
  - Frontmatter description: removed stale "instincts" reference
  - Confirm block and CLAUDE.md template: corrected bundled skill count from 18 to 17 (learn was removed last patch)
  - Embedded CLAUDE.md template: removed `instincts/` from repository structure section
  - Company Skills section header: corrected "18 skills" to "17 skills"
  - `config.md` template: added `git_remote` / `git_branch` fields (default `origin` / `main`) — read by `/company-sync`
  - Next steps: added step 10 — rename `technology1–technology8` to actual domain names with example `mv` command and follow-up note
- `/company-sync` v1.1.0 — safety and portability improvements:
  - Push phase now reads `git_remote` and `git_branch` from `config.md` (defaults to `origin` / `main`)
  - Added HITL gate before committing: shows a `git status --short`-style file list and requires `SYNC` before staging or committing
  - Merge conflict guidance expanded: explains that knowledge article conflicts should be merged (combining content), not overwritten; provides step-by-step resolution commands
  - Failure modes: added branch protection rejection and missing git config fields
- `/ingest` v1.1.0 — technology sub-category routing:
  - When processing items from `technology/Raw/`, after classifying, lists available sub-categories and asks the user which domain each item belongs to (HITL per item)
  - `top` option available to route to `technology/Wiki/` without a sub-category; flagged in compile log for later review
  - Step numbering corrected (10 and 11, not 9 and 10)
- `/build` — fixed duplicate `### Step 5` label in execution loop; second Step 5 renamed to Step 6 — Context Checkpoint
- `/write-a-skill` — two checklist corrections:
  - "SKILL.md under 100 lines" replaced with realistic guidance (~400 lines for workflow logic; dense reference material extracted to REFERENCE.md)
  - Added `forge-sequence.mmd` review item: update diagram when a new pipeline phase is added or phase order changes
- `SOUL.md` — added AFK exception to the file-writing rule: during `/build` AFK execution, writing code, tests, and kanban updates is the expected autonomous output (not a HITL violation)
- `install.sh` — FORGE_VERSION now read dynamically from `manifest.json` instead of hardcoded; never drifts on version bumps
- `update.sh` — added `decisions/` directory to framework file sync; ADRs are now updated alongside PRINCIPLES.md and SOUL.md on `bash update.sh`

### Fixed
- P1-1 `setup.sh` macOS portability — `sed -i` → `awk`
- P1-2 Stale "instincts" in company-add frontmatter description
- P1-3 Wrong bundled skill count (18 → 17) in three locations
- P1-4 `/company-sync` blind commit — HITL gate added
- P1-5 `/build` duplicate Step 5 numbering
- P2-7/P2-8 No post-install update path — resolved by `/company-update`
- P2-9 `/ingest` had no technology sub-category routing
- P2-10 `/write-a-skill` 100-line rule was fiction in practice
- P2-11 `/company-sync` hard-coded `origin main` — now reads from config
- P3-12 One-company constraint undocumented — ADR-001 written
- P3-13 No rename-domain guidance — step 10 added to /company-add next steps
- P3-14 SOUL.md contradiction with AFK mode — exception clause added
- P3-15 forge-sequence.mmd update criterion vague — checklist item added to /write-a-skill
- P3-16 Merge conflict guidance for prose knowledge files was absent

---

## v2.5.8 — 2026-05-25

**Company structure mirrors global: Raw/Wiki/Outputs, rules, projects, tools, legal, technology**

### Changed
- `/company-add` v1.1.0 — scaffold now mirrors global `~/.claude/` structure:
  - Added `knowledge/Raw/`, `knowledge/Wiki/`, `knowledge/Outputs/` — three-tier knowledge pipeline lands in company repo; `/ingest` already routes here when `active_company` is set
  - Added `knowledge/legal/` with full three-tier structure (Raw/Wiki/Outputs) — contracts and legal advice are ingested via Raw/ first; Wiki index stub notes legal privilege sensitivity and suggests `/pii-check` before sharing
  - Added `knowledge/technology/` with Raw/Wiki/Outputs at the domain level; 8 placeholder sub-categories (`technology1/`–`technology8/`) with Wiki/Outputs only — Raw/ lives at `technology/` level, `/ingest` classifies and routes articles into the correct sub-category Wiki/; each sub-category also has a `hardware/` folder (Wiki/Outputs, no Raw/); sub-categories renamed to actual domains at company install
  - Added `projects/` with `registry.md` stub — company-level project index; populated by `/add-project` and `/create-project`. Distinct from `knowledge/projects/` (which holds knowledge content per project)
  - Added `tools.md` — required/approved/prohibited tools registry; scaffolded by `/company-add` and populated via `/tool-add --company [name]`
  - Added Topic 8 — Tools Policy grilling: captures prohibited tools (compliance/licensing), required tools (security scanners, test runners), and approved standard tools; writes skeleton entries to `tools.md` with TODO comments
  - Added `rules/` with `README.md` stub — company rule extensions layer on top of global `~/.claude/rules/common/` baseline
  - Fixed `ideas/archive/` → `ideas/archived/` to match global naming
  - Added `.claude/` scaffold to company repo: 17 company knowledge skills bundled verbatim from `~/.claude/` at install time (commands + SKILL.md files); teammates who clone the repo run `setup.sh` — no full Forge install required
  - Added `setup.sh` — symlinks `~/.claude/companies/[name]` → repo root, sets `active_company` in preferences.md, installs bundled skills to `~/.claude/`; works on macOS/Linux (Git Bash/WSL for Windows)
  - Added `.claude/CLAUDE.md` — repo-level onboarding context: explains structure, lists available commands, documents setup process
  - Bundled skills (17): `ingest`, `knowledge-health`, `add-system`, `add-term`, `summarise-system`, `update-context`, `lookup`, `style-check`, `pii-check`, `company-sync`, `add-project`, `incident`, `pir`, `idea`, `tool-add`, `tool-check`, `knowledge-onboard`
  - **Instincts intentionally excluded from company repo** — instincts are personal (tailored to individual way of working) and stay in global `~/.claude/instincts/` only; not a shared team artefact
  - Updated confirm summary, skills list, and next steps to reflect full structure
- `/learn` v1.0.0 — reverted to global-only; no company routing
  - Instincts always write to `~/.claude/instincts/` regardless of `active_company` setting
  - Removed Step 0 scope selection that was added in v1.1.0

### Fixed
- `rules/common/git-safety.md` — present in `forge/global/` but missing from installed `~/.claude/rules/common/`; added to live install

---

## v2.5.6 — 2026-05-23

**New skills: /knowledge-onboard, /style-check + company knowledge layer**

### Added
- `/knowledge-onboard` — guided company knowledge setup for a new employer. Four-stage sequence: style guide → acronyms → domain terms → core systems. HITL gate between every stage. Multi-source ingestion: Confluence URL, file path (PDF/Word), manual paste (SharePoint), or verbal description. Produces `style-guide.md`, populates `acronyms.md` and `context.md`, and scaffolds system knowledge via `/summarise-system` logic.
- `/style-check` — reviews any document against `~/.claude/knowledge/company/style-guide.md`. CRITICAL/HIGH/LOW severity model (mirrors `/pii-check`). Pass/fail gate: APPROVED or NEEDS REVISION. Gracefully degrades if style guide is a placeholder.
- `~/.claude/knowledge/company/style-guide.md` — placeholder template covering written style, formatting, fonts, colour scheme, approved/banned terminology, logo usage, and document types. Populated via `/knowledge-onboard` or manually at the company.

### Changed
- `/write-article` — reads `style-guide.md` before writing (step 0 of writing process); quality gate now includes a `/style-check` reminder for external deliverables
- `/write-prd` — reads `style-guide.md` in Phase 2 before writing
- `/knowledge-health` — company knowledge scan now checks for `style-guide.md`: missing = P1, all-placeholder = P1, partially populated = P2

### Deferred
- `api.md` template and `/add-system` extension — deferred for future build
- `/summarise-system` API ingestion path — deferred for future build

---

## v2.5.5 — 2026-05-23

**New skill: /lang-rules + common coding rules layer + rules/README enrichment**

### Added
- `/lang-rules` — install and activate language-specific coding rule sets for the current project. Detects languages from project files, copies matching rule sets from `~/.claude/rules/<lang>/` into `.claude/rules/`, and writes `.claude/rules/active.md` so `/review`, `/build`, and `/push-standards` know which baselines apply. HITL gate before writing. Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC) via /assimilate.
- `~/.claude/rules/common/coding-style.md` — universal baseline: immutability, KISS/DRY/YAGNI, file/function size limits (800-line cap, 50-line function cap, 4-level nesting cap), error handling, input validation, naming conventions.
- `~/.claude/rules/common/quality-checklist.md` — pre-ship checklist covering code quality, testing, security, and CI integration. Referenced by `/review` and `/qa-plan`.
- `~/.claude/rules/common/research-first.md` — search-before-writing rule: codebase → package registry → GitHub → docs → web. Explicit never rules.
- `~/.claude/rules/common/security.md` — pre-commit security checklist and escalation triggers for `/security-review`.
- `~/.claude/rules/README.md` — documents the layered rules architecture and how skills consume it.

### Changed
- `/push-standards` — now reads `.claude/rules/active.md` before exploring the codebase. Uses installed language rules as the baseline; only documents patterns that extend beyond what global rules already define.
- `~/.claude/rules/README.md` — added "Rules vs Skills" distinction (rules = what to meet; skills = how to do it) and "Scaffold a new language" file spec with required opening line format. Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC).
- `/lang-rules` — added scaffolding spec: exact file set for a new language directory (`coding-style.md`, `testing.md`, `patterns.md`, `hooks.md`, `security.md`) and required `> This file extends...` opening line convention.

---

## v2.5.4 — 2026-05-22

**New skill: /write-article**

### Added
- `/write-article` — write long-form content in a concrete, human voice. Covers Confluence pages, README, stakeholder summaries, Go/No Go briefs, research outputs, and release notes. Core rules: lead with concrete thing, use proof over adjectives, banned patterns list (AI filler), format guidance per document type, quality gate checklist. Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC) via /assimilate.

---

## v2.5.3 — 2026-05-22

**New skill: /assimilate**

### Added
- `/assimilate` — adapt external ideas into Forge with proper attribution. Phase 1 (AFK) fetches source and evaluates fit (what maps, what adds value, what doesn't apply). Phase 2 (HITL) adapts with Forge conventions and writes the skill. Mandatory `origin:` frontmatter field and body credit. Checks against PRINCIPLES.md for conflicts. Attribution standard: "Adapted from [Author] ([Source] / [URL])".

### Changed
- `/write-a-skill` checklist — note added: if adapting from an external source, use `/assimilate` instead

---

## v2.5.2 — 2026-05-22

**New skill: /ai-first-engineering**

### Added
- `/ai-first-engineering` — operating model for AI-assisted delivery teams. Five core process shifts, agent-friendly architecture requirements, AI-first code review focus (behaviour/security/integrity over syntax), testing standards for generated code, anti-patterns, and Forge pipeline alignment table showing which phase embodies which principle. Adapted from ECC (github.com/affaan-m/ECC) by Affaan Mustafa.

### Changed
- `PRINCIPLES.md` — reference to `/ai-first-engineering` added as Further Reading

---

## v2.5.1 — 2026-05-22

**New skill: /accessibility**

### Added
- `/accessibility` — WCAG 2.2 Level AA compliance skill. Covers Web (ARIA/HTML5), iOS (SwiftUI), and Android (Compose). Implementation steps (POUR), cross-platform attribute mapping, code examples, anti-patterns, and a QA checklist for /qa-plan integration. Adapted from ECC (github.com/affaan-m/ECC) by Affaan Mustafa.

### Changed
- `/qa-plan` — rules updated: for any feature with a UI component, the accessibility QA checklist from /accessibility is included in the plan

---

## v2.5.0 — 2026-05-22

**Continuous learning — instincts system. Inspired by ECC.**

### Added
- `/learn` — capture a session pattern as a Forge instinct. Accepts inline description, asks one behaviour question, checks for duplicates, increments observation count if match found. Low/Medium/High confidence based on observation count (1/3+/5+). Human override to High available.
- `/evolve` — review High confidence instincts and promote to formal skills. PROMOTE/DEFER/RETIRE per instinct. Never auto-promotes. Shows Medium instincts approaching High.
- `~/.claude/instincts/registry.md` — instinct counter and index with confidence scores
- `~/.claude/instincts/_template.md` — instinct file template
- `~/.claude/SOUL.md` — agent-facing identity document (core principles, behavioural rules, what the agent is not)

### Changed
- `/debrief` — instinct prompt added at session end: "Did anything this session produce a pattern worth capturing?"
- `/handoff` — instinct prompt added at handoff

### Inspired by
ECC (github.com/affaan-m/ECC) continuous-learning-v2 pattern: instinct-based learning with confidence scoring and cluster promotion.

---

## v2.4.0 — 2026-05-22

**Knowledge base health checking and research promotion.**

### Added
- `/knowledge-health` — read-only diagnostic across all knowledge layers. Coverage scorecard with change tracking. P1 structural health (stale files, missing fields, unresolved ambiguities, undocumented systems, undefined terms). P2 cross-reference findings (Do Not Attempt conflicts with active PRDs, cross-system risk patterns). P3 interesting connections (promotion candidates, new article suggestions, knowledge gaps). Saves to `~/.claude/knowledge/health-report.md`. Suggested at sprint-start if last check > 30 days ago.
- `preferences.md` — `knowledge-health-last-run` field added

### Changed
- `/research` — knowledge base promotion step added at session end: asks whether findings should be promoted to system knowledge, company terms, or company context
- `/commands` — `/knowledge-health` added to Knowledge Base section

### Inspired by
LLM knowledge base pattern: raw data → compiled wiki → health checks → connections surfaced. Applied to Forge's knowledge layer: research files → knowledge base → `/knowledge-health` → promotion via `/research`.

---

## v2.3.7 — 2026-05-21

**New skill: /add-term**

### Added
- `/add-term` — lightweight company-level glossary maintenance. Acronyms → `acronyms.md`, domain concepts → `context.md`. Minimum definition captured immediately, marked `_Needs enrichment_` for later. Conflict detection against existing entries. Optional inline argument. Offers to also add to project `docs/CONTEXT.md` after writing.
- `~/.claude/knowledge/company/context.md` — new company-level domain concept file (companion to `acronyms.md`)

---

## v2.3.6 — 2026-05-21

**Documentation cleanup and design principles.**

### Added
- `~/.claude/PRINCIPLES.md` — 8 Forge design principles: AI executes/human decides, negative space programming, HITL/AFK explicit, smart zone thinking, structure as default, reference don't duplicate, estimates as signals, every decision recorded. Referenced in `/write-a-skill` checklist.

### Changed
- `/commands` — `push-standards` description updated to reference `CODING-STANDARDS.md`
- `push-standards` command file — updated to reference `CODING-STANDARDS.md`
- `/handoff` — description clarified: use for passing work to another agent/person vs `/debrief` for thorough session close
- `/debrief` — description and intro updated with `/handoff` vs `/debrief` distinction
- `/write-a-skill` — checklist now requires reading `PRINCIPLES.md` before finalising
- `README.md` — skill count updated to 50, command count to 51; `PRINCIPLES.md` added to global structure; skill/command counts in global structure updated
- Attribution standardised across handoff skill, grill-with-docs skill, and Confluence page: "Matt Pocock (AIHero.dev / github.com/mattpocock/skills)"
- Confluence page — attribution and Further Reading updated

---

## v2.3.5 — 2026-05-21

**New skill: /handoff**

### Added
- `/handoff` — compact the current session into a structured handoff for the next agent or human. References Forge artifacts by path rather than reproducing content. Suggests which skills the next session should use based on pipeline position. Optional argument: next session focus. Optional `--archive` flag saves a timestamped copy to `docs/handoffs/`. Adapted from AIHero.dev / Matt Pocock's handoff skill.

---

## v2.3.4 — 2026-05-21

**Project-level known issues tracking.**

### Added
- `docs/known-issues.md` — project template file for tracking Active, Deferred, and Resolved issues, plus Known Limitations. Entries use `KI-NNN` sequential IDs.
- `KI-NNN` counter added to `docs/tests/registry.md`

### Changed
- `/qa-plan` — reads `docs/known-issues.md` before generating checklist; "Known Issues to Verify" section added to QA plan output with KI-NNN references
- `/standup` — surfaces active known issues count in daily brief
- `/go-nogo` — reads `docs/known-issues.md` for each project; Active issues included in brief; Critical active issues can block Go/No Go
- `/sprint-start` — surfaces High/Critical active known issues and asks whether any should be scheduled as sprint tickets
- `CLAUDE.md` — `docs/known-issues.md` added to key files table
- `INSTALL.md` — `docs/known-issues.md` listed in project scaffold

---

## v2.3.3 — 2026-05-21

**Post-split cleanup and documentation.**

### Changed
- `/push-standards` — now appends to `CODING-STANDARDS.md` "Project-Specific Patterns" section instead of a separate `STANDARDS.md`. Forge defaults never modified. Single file, two sources.
- `CODING-STANDARDS.md` — "Project-Specific Patterns" placeholder section added at bottom
- `CLAUDE.md` — on-demand table note added: "agent loads these automatically — no manual action needed"
- `TESTING.md` — "Diagnose Before Fixing" section removed (duplicate of CLAUDE.md — single source of truth)
- `README.md` — global file structure updated with `tokens/ledger.md` and `registry.md`; key concepts table updated with correct buffer window, ID types, and `/lookup`
- `registry-README.md` — new file explaining the ID registry, how IDs work, lookup usage, conflict resolution
- Reference files — Forge version comment added to top of each (CODING-STANDARDS, ERROR-HANDLING, SECURITY, TESTING)

---

## v2.3.2 — 2026-05-21

**CLAUDE.md split — 427 lines → 186 lines.**

### Added
- `.claude/CODING-STANDARDS.md` — pre-change protocol, layer tags, rollback policy, dependency awareness, versioning rules, advisory discipline, what good looks like
- `.claude/ERROR-HANDLING.md` — error infrastructure, display rules, iOS Safari notes, silent failure discipline, logging standards, common bug patterns
- `.claude/SECURITY.md` — security checkpoints, PII awareness, credential rules
- `.claude/TESTING.md` — test scenarios, platform/compatibility checklist, TDD discipline, test coverage rules, diagnose rule

### Changed
- `CLAUDE.md` — rewritten to ~186 lines (session instructions only). On-demand reference table added pointing to 4 extracted files. All extracted content removed from main file.
- `INSTALL.md` — reference files listed in project scaffold; `docs/tests/registry.md` added to docs listing

---

## v2.3.1 — 2026-05-21

**ID system fixes.**

### Changed
- `~/.claude/registry.md` — conflict resolution rule added (never reuse, skip on conflict)
- `/lookup` — ID assignment conflict rule added; stale path recovery: searches for moved files, offers registry update
- `docs/tests/registry.md` — TC status lifecycle documented (Defined → Implemented → Passing | Failing | Waived | Skipped)
- `/qa-plan` — TC-NNN IDs carried from testplan into QA checklist and results table; status values aligned with TC registry
- `CLAUDE.md` project template — `← set automatically by /create-project or /onboard` comments added to ID fields

---

## v2.3.0 — 2026-05-21

**Unique entity IDs across ideas, projects, and test cases.**

### Added
- `~/.claude/registry.md` — global ID registry for IDEA-NNN and PROJ-NNN counters, cross-reference links
- `docs/tests/registry.md` — per-project TC-NNN counter and test case index (project template)
- `/lookup` skill — find any entity by ID (IDEA-NNN, PROJ-NNN, TC-NNN), returns summary + file path

### Changed
- `/idea` — assigns IDEA-NNN at pitch time, adds to `idea.md` header and global registry
- `/create-project` — assigns PROJ-NNN, adds to `CLAUDE.md`, updates cross-references in `idea.md` and registry
- `/onboard` — assigns PROJ-NNN for existing projects, adds to `CLAUDE.md` and registry
- `/testplan` — assigns TC-NNN per test case when testplan is confirmed, updates `docs/tests/registry.md`; testplan format updated with TC column and range in header
- `idea.md` template — `**ID:** IDEA-NNN` and `**Project:** PROJ-NNN` fields added
- `CLAUDE.md` project template — `**Project ID:** PROJ-NNN` and `**Origin:** IDEA-NNN` fields added

### ID conventions
- `IDEA-NNN` — assigned at `/idea` start, global counter
- `PROJ-NNN` — assigned at `/create-project` or `/onboard`, global counter
- `TC-NNN` — assigned when testplan is confirmed, project-wide counter
- Bidirectional cross-references: idea.md ↔ CLAUDE.md ↔ registry.md

---

## v2.2.3 — 2026-05-21

**Documentation cleanup.**

### Changed
- `README.md` — removed `/update-readme` duplicate from QA category; version history updated through v2.2.2; token tracking category corrected
- `INSTALL.md` — hardcoded skill/command counts replaced with "see manifest.json" reference
- `forge-sequence.mmd` — token recording note added at bottom
- `~/.claude/tokens/README.md` — new file explaining the global ledger, how to read it, reporting, data quality, and correction procedure

---

## v2.2.2 — 2026-05-21

**Token recording housekeeping and documentation.**

### Changed
- `docs/tokens/template.md` → renamed to `_template.md` (underscore prefix distinguishes template from data files)
- `INSTALL.md` — global install listing replaced with full directory tree including `~/.claude/tokens/ledger.md`; `_template.md` referenced correctly
- `TOKEN-RECORDING.md` — feature name derivation convention added ("PRD filename without .md, lowercase, hyphens"); multi-PI feature handling documented; manual correction procedure documented
- `README.md` — skill count updated to 48; token tracking category added; planning category updated with `/grill-with-docs` first and `/estimate` included

---

## v2.2.1 — 2026-05-21

**Token recording completeness fixes.**

### Changed
- `/research`, `/prototype`, `/testplan`, `/estimate`, `/deploy` — token recording steps added (5 missing phases now complete — all 11 phases recorded)
- `INSTALL.md` — `docs/tokens/` folder listed with description
- `HANDOFF.md` template — "Current phase: [name] — Session N of this phase" field added; example comment updated
- `CLAUDE.md` — session start now increments phase session counter in token record when same phase continues
- `/approve` — token rollup failure mode added (missing token file doesn't block approval); ledger summary recalculated from all entries (not just incremented) to prevent drift
- `/token-report` calibration report — in-progress features can be included with ⚠️ partial label

---

## v2.2.0 — 2026-05-21

**Token recording and program-level reporting.**

### Added
- `/token-report` — program-level token usage analysis by feature, sprint, PI, or calibration. Reads from per-project token files and global ledger.
- `~/.claude/tokens/ledger.md` — global cross-project token ledger, updated at `/approve`
- `docs/tokens/template.md` — per-feature token record template (project template)
- `~/.claude/skills/token-report/TOKEN-RECORDING.md` — estimation guide and phase recording format reference

### Changed
- `/idea` — records token usage after decision gate
- `/grill-with-docs` — records token usage at session end
- `/write-prd` — records token usage after Phase 2
- `/build` — records token usage at completion with per-ticket breakdown
- `/qa-plan` — records token usage after QA phases complete
- `/approve` — rolls up feature token record to `~/.claude/tokens/ledger.md` at feature close
- `/standup` — shows current feature token spend line
- `/sprint-end` — shows sprint token total line
- `/pi-end` — shows PI token total line, suggests `/token-report`

### Token recording approach
- AFK automatic at phase end — agent estimates, not exact counts
- Input tokens: based on files loaded, estimated by type and size
- Output tokens: based on content generated
- Both separately recorded, band derived from combined total
- Session count tracked per phase

---

## v2.1.3 — 2026-05-21

**Richer domain modelling in /grill-with-docs.**

### Added
- `grill-with-docs/ADR-FORMAT.md` — full guide: minimal ADR template, "when to create" rules, what qualifies, Forge-specific notes
- `grill-with-docs/CONTEXT-FORMAT.md` — full guide: Avoid aliases, example dialogue, flagged ambiguities, single vs multi-context repos, Forge-specific notes

### Changed
- `/grill-with-docs` SKILL.md (v2.0.0) — references new format files, adopts Avoid aliases in term updates, adds Flagged Ambiguities and Example Dialogue guidance, lighter ADR format (1-3 sentences), multi-context repo support, richer Shared Understanding Summary
- `docs/CONTEXT.md` project template — updated to richer format with Avoid aliases, Relationships, Example Dialogue, Flagged Ambiguities sections
- `docs/adr/README.md` project template — updated to lighter ADR format with correct template

---

## v2.1.2 — 2026-05-21

**Commands reference cleanup and convention clarifications.**

### Changed
- `/commands` — `/grill-with-docs` now listed first in Pipeline as planning phase entry point; `/grill-me` labelled "Ad-hoc stress-test only"
- `/grill-me` — description and intro updated to clarify ad-hoc use; directs project planning to `/grill-with-docs`
- `forge-sequence.mmd` — planning phase updated to `/grill-with-docs`; deploy day updated to Monday
- `QUICKSTART.md` — essential commands table annotated: `create-project` labelled "after idea accepted", `/grill-with-docs` vs `/grill-me` distinction added
- `README.md` — pipeline block updated to show `/grill-with-docs`
- `preferences.md` — buffer window clarified: Friday EOD is last working day for feature tickets
- `CLAUDE.md` — buffer window clarified in core concepts
- `/build` — buffer window check updated to Friday–Sunday language with Friday EOD callout

---

## v2.1.1 — 2026-05-21

**Convention updates — deployment day and planning phase.**

### Changed
- Release day: Sunday → **Monday** (3rd Monday of each month)
- Sprint start day: Sunday → **Tuesday**
- Buffer window: Thursday → **Friday–Sunday** before release Monday
- Go/No Go cutoff: unchanged — Friday 5pm
- Planning phase pipeline: `/grill-me` → **`/grill-with-docs`** — uses domain model and codebase context
- Updated: `preferences.md`, `/piplan`, `/sprintplan`, `/go-nogo`, `CLAUDE.md`, `INSTALL.md`, `QUICKSTART.md`, PI plan template

---

## v2.1.0 — 2026-05-21

**Token and complexity estimation across the full planning pipeline.**

### Added
- `/estimate` — on-demand token cost band (S/M/L/XL) and story point (1/2/3/5/8/13) estimation. Table-based, human confirms in aggregate. XL flags `/break-down` requirement.
- `/save-state` — emergency state save: HANDOFF.md → kanban.md → DEVLOG in priority order. Manual or auto-triggered on context exhaustion.
- `QUICKSTART.md` — 5-minute path from idea to first feature

### Changed
- `/idea` — feature-level estimate generated before decision gate, added to `idea.md`
- `/write-prd` — per-module estimates generated in Phase 2, added to PRD header and Implementation Decisions. PRD header now includes `Estimate (AI Token Cost)`, `Estimate (Story Points)`, `Estimate Status`, `Last estimated`
- `/sprint-start` — sprint capacity check against `preferences.md` limits (story points + token budget). XL tickets flagged. Warning not block.
- `/build` — actuals tracked per ticket. Estimated vs actual band recorded in `kanban-archive.md`. Over-band actuals flagged ⚠️
- `/scope-check` — stale estimate detection. Marks PRD estimate as Stale when scope changes, prompts `/estimate`
- `preferences.md` — `sprint-capacity-points` and `sprint-capacity-tokens` fields added
- `kanban.md` template — `S|M|L|XL | Npts` and `XL ⚠️` tags added
- `kanban-archive.md` template — `estimated: M | actual: L` actuals format added
- `CLAUDE.md` — stale estimate detection instruction, context exhaustion protocol
- `CHANGELOG.md` — conventions section added with version bump guidance and diagram update trigger
- `README.md` — CHANGELOG and QUICKSTART referenced

---

## v2.0.0 — 2026-05-21

**Full lifecycle — idea to production.**

### Added
- `/build` — executes sprint AFK tickets in sequence with TDD, buffer window check, context checkpoints, lightweight PII scan
- `/deploy` — staged or direct deployment with Go/No Go gate, health check, rollback validation, deploy log
- `/deploy-pi` — full PI release in configured sequence, per-project status tracking, partial success handling
- `/rollback` — emergency project rollback with mandatory reason, diagnose handoff, deploy log entry
- `/rollback-pi` — full PI rollback in reverse deploy order, stops on failure, PI plan reflects exact state
- `/piplan` — PI creation with auto-derived release dates, Go/No Go gates, buffer windows
- `/pi-end` — formal PI closure with delivery summary, retrospective, stakeholder view
- `/go-nogo` — release gate with AI-prepared brief, GO/NO-GO human decision, NO-GO next step suggestions
- `/standalone-release` — urgent deploy outside monthly cycle, deploy log integration
- `/sprint-replan` — mid-sprint injection with absorb/swap options
- `/pi-replan` — mid-PI scope change with Fixed Deadline risk check and two-gate confirmation
- `/pii-check` — AFK codebase scan + HITL review, Necessary vs Incidental classification, living report
- `/tdd` — red-green-refactor with deep-modules, interface-design, mocking, refactoring reference files
- `/testplan` — testing strategy design before implementation
- `/idea` — structured idea capture with grill, diagrams, impact/effort, ACCEPT/DECLINE/HOLD
- `/create-project` — progress accepted idea to git repo with Forge scaffold
- `/onboard` — bootstrap Forge onto existing project
- `/backlog-list`, `/backlog-proj`, `/backlog-add` — backlog management with priority grouping
- `/critic` — honest prioritised critique across correctness, completeness, consistency, risk
- `/update-readme` — diff-style README proposal against PRD and DEVLOG
- `/write-adr` — explicit ADR creation skill
- `docs/HANDOFF.md` — always-overwritten session handoff, read at session start
- `.claude/deploy.md` — per-project deployment config with build-check, environment variable section
- `docs/releases/deploy-log.md` — deployment audit log with archiving convention
- `~/.claude/priorities.md` — cross-project feature priority list
- `~/.claude/backlog.md` — framework-level backlog with priority grouping
- `~/.claude/forge-sequence.mmd` — framework sequence diagram

### Changed
- `CLAUDE.md` — session start now reads `HANDOFF.md` first, staleness warning for knowledge files, session end writes `HANDOFF.md`
- `/approve` — PII gate added, HANDOFF reset on feature close, README update suggestion, fixed step numbering
- `/write-prd` — two-phase AFK explore + HITL write, Sprint and PI fields in PRD template
- `/sprint-end` — kanban archiving to `kanban-archive.md`, HANDOFF update
- `/debrief` — HANDOFF update added as step 2
- `/standup` — reads priorities, flags deadline risk, Go/No Go proximity, auto scope-check for Fixed Deadline features
- `manifest.json` — `forge_version` field added

### Removed
- Nothing removed — all v1.0.0 skills retained

---

## v1.0.0 — 2026-05-20

**Initial release — planning pipeline and sprint management.**

### Skills
`/grill-me`, `/grill-with-docs`, `/research`, `/prototype`, `/write-prd`, `/diagnose`, `/approve`, `/standup`, `/debrief`, `/scope-check`, `/write-adr`, `/break-down`, `/qa-plan`, `/review`, `/push-standards`, `/add-system`, `/summarise-system`, `/update-context`, `/sprint-start`, `/sprint-end`, `/piplan`, `/sprintplan`, `/write-a-skill`, `/commands`
