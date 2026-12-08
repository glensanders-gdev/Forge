---
name: write-ac
category: pipeline
standalone: true
description: Transform a PRD and ORD into Jira acceptance criteria — promote KPPs and headline outcomes to Capability-level AC, flow story detail to child Epics/Stories, carry PRD-NNN/ORD-NNN traceability into each criterion, and optionally push to the linked Jira Capability behind a confirmation gate. Use when the user runs /write-ac, has a PRD and/or ORD ready to turn into Jira acceptance criteria, or is promoting a project to a Jira Capability.
---

# Write AC

Turn an authored PRD and ORD into testable acceptance criteria positioned at the right altitude for a Jira Capability and its child Epics/Stories. This skill **consumes** requirements — it never authors them. Runs in two phases with a confirmation gate; any external Jira write is gated separately.

See [REFERENCE.md](REFERENCE.md) for the altitude rules, the PRD-story and ORD-requirement translation patterns, the AC document template, and the Jira field mapping.

**Authoring standards** — `~/.claude/standards/requirements/language.md` governs the wording of every
criterion written here. Translation carries a requirement's meaning across, not its defects: an AC
derived from a hedged source requirement is rewritten to the declarative end-state form, never
copied through. Never restate these rules here.

`~/.claude/standards/requirements/ai.md` applies **conditionally**, on top of `language.md` and relaxing
nothing, to any criterion derived from a requirement over learned or generated behaviour: a delivered component whose output for a given input is not fully determined by written logic — a trained model, an LLM call, a retrieval-augmented pipeline, an agent, or a third-party AI service consumed as an API. Such an AC carries its threshold, its named `EVL-NNN` set, its floor and its review
hook across intact — dropping any of the four makes it untestable, and a source requirement missing
one is a defect to flag, never one to silently inherit. The source row's **[AI]** prefix carries
across to the criterion, and an unresolved `[EVL-TBD]` in a source requirement is a blocker: an AC
cannot name the set that proves it.

**If an authoring standard above cannot be read, stop and name it.** The register and criteria
schemas, the modal ban and the scenario values live there and nowhere else. Drafting them from
memory produces a document that looks conformant and is not, and no reviewer can see the
difference. An unreadable standard is a blocked run, never a degraded one.

---

## Phase 1 — AFK Select [AFK]

Runs unattended. Reads the source requirements and sorts them by altitude — no authoring, no questions.

1. Read the PRD at `docs/prd/active/*.md` if present — stories (`PRD-NNN`), their `MoSCoW` priority, and their acceptance-criteria rows (`PRD-NNN.N`, each with a `Scenario` of Sunny Day / Rainy Day / Edge Case). A PRD authored before v2.6.0 carries the earlier column heading `Type` with the values `Happy path` / `Edge` / `Error` — read it as the same three scenarios (Happy path → Sunny Day, Error → Rainy Day, Edge → Edge Case) and do not rewrite the source document.
2. Read the ORD at `docs/ord/*.md` if present — the requirement register at §7. Each row carries `ORD#`, an active `Requirement Title`, a declarative `Business Tolerance` holding its own value, a `KPP` column, `MoSCoW`, a `Status`, a named `Owner`, `Traces to` and `Source`.
   - **A demand-side ORD carries no `Verification` column.** The measurement *population* is inside the tolerance sentence; the *instrument* is the design response's and is recorded at **Appendix D** once that response is issued. Read Appendix D where it is populated; a 4.x ORD omits Appendix D until the response is issued, so an absent Appendix D means pending. Where it is pending, the AC carries the population and names the instrument as pending — never invent one.
   - **A KPP carries threshold and objective as two labelled values.** Carry both across. Collapsing them to one figure is the defect this handoff is most prone to.
   - **Where it lives:** in a 4.x ORD (header line `**Structure:** write-ord 4.x`) conformance is **Appendix D** and traceability **Appendix A** — the same letters as a 2.x ORD; in a 3.x ORD they are §17 and §11. Read whichever the marker line names.
   - **A 2.x ORD** — one with no `**Structure:** write-ord 3.x` or `write-ord 4.x` header line — uses the earlier numbering: the register at §§3–5, 7 and 9, conformance at **Appendix D**, and traceability with the `Capability` / `Epic` / `PRD#` write-back at **Appendix A**. Read and write it in that numbering; never renumber an existing ORD.
   - `Capability` / `Epic` write-back lives at **Appendix A Traceability**, alongside `Proposed AC`. A `Proposed AC` is the ORD author's input, not an assigned criterion — `/write-ac` owns `AC-NNN` and mints it. Reuse a proposed criterion where it holds; never treat it as already numbered. In a 4.x ORD the `Proposed AC` cell cites `SCN-NNN` rows rather than restating them — read the criterion from Appendix E, and carry its provenance tag `[ORD-NNN · vN.N · Status · owner · confirm by]` verbatim into the AC.
   - An ORD authored before the demand-side convergence carries the earlier columns (`Requirement Description`, `Verification`, `Delivery Agent`, `Timing`, inline `[KPP]` prefix). Read it as the same register — `Requirement Description` → `Business Tolerance`, inline `[KPP]` → the `KPP` column — and do not rewrite the source document.
3. Read the PRD↔ORD cross-links if present — the PRD's traceability matrix and the `PRD#` column of the ORD's Appendix A Traceability. Reuse them rather than re-deriving. A standalone ORD leaves `PRD#` empty; that is expected, not a gap.
4. Resolve the target Jira Capability — read `external_ids.jira` (type `capability`) from the linked idea/project file. If none, note it; the run still produces the AC document.
5. Classify every requirement by altitude (see REFERENCE.md § Altitude). Apply the **MoSCoW gate first** — `Won't` produces no AC at all, `Could` never reaches Capability level — then the altitude tests:
   - **Capability AC** — every **[KPP]** from any register section, and each headline functional outcome.
   - **Child Epic/Story AC** — detailed story-level criteria, edge and error cases, and every delivery enabler (staffing, training, patch windows, SLA governance, infrastructure) unless tagged **[KPP]**.
6. **Test each selected requirement for derivability** (see REFERENCE.md § Not safely derivable). One that rests on a business decision its source does not make is set aside as *Not safely derivable* rather than given an altitude.
7. Present the Selection Summary and pause.

### Selection Summary Format

```
## AC Selection — [Capability name / Feature]

Target Jira Capability: [CAP-NN or "none linked<!--forge-only--> — run /link-jira<!--/forge-only-->"]
Sources read: [PRD path / "none"] · [ORD path / "none"]

### Promote to Capability AC
| Source ID | Type | Why it promotes |
|-----------|---------|-----------------|
| ORD-004 | KPP | program-failure threshold |
| PRD-002 | Outcome | headline user outcome |

### Flow to child Epics/Stories
| Source ID | Maps to | Note |
|-----------|---------|------|
| PRD-005 | Story | edge/error detail |

### Not safely derivable — no AC will be written
| Source ID | Decision required | Owner |
|-----------|-------------------|-------|
| ORD-003 | [question, never an answer] | [role / Unowned] |

Unclassifiable / missing source: [list or "none"]

---
Confirm the split to proceed to Phase 2, or re-assign altitude before I write.
```

---

## Phase 2 — HITL Write & Push [HITL]

Runs after the human confirms the split.

1. Incorporate altitude re-assignments from the confirmation.
2. Translate each selected requirement into a testable AC (see REFERENCE.md § Translation):
   - **Functional (PRD)** → the criterion is already a declarative row. Carry it across verbatim with its `PRD-NNN.N` ID. Do not carry the story's "As a… I want…" narrative — that is context, not a criterion.
   - **Operational (ORD)** → the register row's `Business Tolerance`, carrying the `ORD-NNN` ID, both labelled values of a KPP, and the measurement population stated in the tolerance. Where Appendix D is populated, carry the instrument verbatim; where it is pending, say so rather than inventing a method.
3. Assign each AC a stable `AC-NNN` ID with a Source column tracing to its `PRD-NNN`/`ORD-NNN`.
4. Write the AC document to `docs/ac/[capability-name]-AC.md` using the template in REFERENCE.md, with every requirement set aside in Phase 1 recorded under *Not safely derivable*.
5. **Jira push is optional and gated.** If a Capability is linked and the human wants it pushed:
   - Show exactly what will be written to which Capability key (Capability AC field + child issue AC).
   - Require the human to type `PUSH` to confirm. On confirm, write via the `jira` MCP<!--forge-only--> (`/jira`)<!--/forge-only-->. Never push without it.
   - List child issues that do not yet exist for the human to create — never auto-create Jira issues.
6. **Write back the Capability and Epic mapping into the ORD register.** The ORD's `Capability` and `Epic` columns exist for this and stay `—` until this step runs.

   **Only write an ID that exists in Jira.** This skill never creates issues, so an Epic listed in step 5 as "not yet created" has no key — writing one back would put a forward reference to nothing into an approved document. Write `TBD` for those. If no Capability is linked at all, skip this step entirely.

   The ORD is already an approved document, so present the change set and require a typed `CONFIRM`:

   ```
   ## ORD write-back — [ORD path]
   | ORD# | Capability | Epic | Exists in Jira? |
   |------|-----------|------|-----------------|
   | ORD-004 | CAP-12 | EPIC-31 | yes — both |
   | ORD-009 | CAP-12 | TBD | Epic not yet created |

   N rows updated. Columns touched: Capability, Epic only.
   Type CONFIRM to apply.
   ```

   Never touch any other column. Never write back to a requirement that has no AC.
7. Suggest next steps:<!--forge-only--> `/link-jira` if no Capability is linked yet.<!--/forge-only--> Note that `/qa-plan` generates its checklist from the PRD's user stories and definition of done — it does **not** read `docs/ac/`, so the AC document is the Jira-facing artefact rather than the QA input.

---

## Rules

- Never emit `Happy path`, `Error` or `Edge` as a scenario label. Where a source PRD carries the pre-2.6.0 wording, read it and write `Sunny Day`, `Rainy Day` or `Edge Case` in the AC — mapping on read never means reproducing the old term on write.
- Never author or invent requirements — every AC traces to an existing `PRD-NNN` or `ORD-NNN`. A need with no source is out of scope for this skill; flag it.
- Never make a criterion more specific than its source allows. Where the source rests on an unresolved business decision, record it as *Not safely derivable* — never supply the rule, threshold, boundary or precedence that would make it testable.
- Never write a non-functional AC without its verification method — an ORD requirement with no way to prove it is not an acceptance criterion.
- Never push to Jira without a typed `PUSH` confirmation showing the exact target Capability and payload.
- Never put detailed story-level criteria on the Capability — Capability AC are KPPs and headline outcomes only; detail flows to child issues.
- Never carry a requirement's *narrative* into the AC — no "As a… I want…", no full register row, no priority, timing, delivery agent or comments. Carry the testable condition and its verification method verbatim; that is what makes the criterion readable standalone in Jira. See REFERENCE.md § Verbatim vs reference.
- Never edit a carried value in the AC document — the source PRD/ORD is authoritative. Change it there and re-run.
- Never write `could`, `should`, `would`, `may`, `enables`, `is able to`, or `can [verb]` into a criterion, and never refer to "the system" — a criterion derived from a hedged source requirement is rewritten to the declarative end-state form, never copied through. See `standards/requirements/language.md`.
- Never translate a `Won't` requirement into an AC, and never promote a `Could` to Capability level.
- Never promote a delivery enabler to Capability AC on priority alone — only a **[KPP]** tag promotes one.
- Never reuse a retired `AC-NNN` ID.
- Never ask questions during Phase 1 — select, then present.
- Never resolve BRD↔PRD↔ORD traceability here — that belongs to `/write-prd`, `/write-ord`, `/write-reqs`. The `Capability`/`Epic` write-back is the one exception, and it touches those two columns only.
- Never write back to the ORD without a typed `CONFIRM` — the ORD is an approved document, and approval of the ORD did not cover this edit.

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| Neither PRD nor ORD found | Stop. "No PRD or ORD found — author requirements with /write-prd, /write-ord, or /write-reqs first." |
| Only a PRD (no ORD) | Proceed — Capability AC are headline functional outcomes only; note no operational/KPP AC exist. |
| Only an ORD (no PRD) | Proceed — Capability AC are KPP thresholds only; note no functional AC exist. |
| No [KPP] tagged in the ORD | Proceed — promote headline outcomes; flag "no KPP designated — confirm the Capability has no program-failure threshold." |
| An ORD requirement is still `[TBD]` | Do not turn it into an AC. List it as blocked pending the ORD; do not invent a threshold. |
| A requirement reads complete but fails the two-reader test | Record it as *Not safely derivable* with the decision required, its owner and a proving scenario. Never pick the reading that makes the criterion testable. |
| A BRD review or ORD already records the decision as unresolved | Carry that record into *Not safely derivable* rather than re-deriving it, and cite where it came from. |
| No Jira Capability linked | Produce the AC document only<!--forge-only-->. Suggest `/link-jira PROJ-NNN CAP-NN --type capability`<!--/forge-only-->; never push. |
| AC document already exists at target path | Stop. "An AC document already exists at docs/ac/. Confirm overwrite or provide a new name." |
| jira MCP not configured at push time | Write the document, skip the push, and direct the user to <!--forge-only-->`/jira setup` — <!--/forge-only-->configure the `jira` MCP. |
| Every ORD requirement is `Won't` | Stop. "All operational requirements are marked Won't for this release — no AC to author." |
| User declines the write-back `CONFIRM` | The AC document stands; the ORD is untouched. Report which `ORD#` rows remain unmapped. Never apply a partial set without a fresh `CONFIRM`. |
| ORD not found or not writable at write-back time | Write the AC document, skip the write-back, and list the `ORD# → Capability/Epic` mapping for the human to apply manually. |
| An ORD row already carries a *different* Capability or Epic | Do not overwrite. List the conflict — existing value vs proposed — and ask which stands. A changed Capability usually means the ORD was re-scoped. |
| No Jira Capability linked at write-back time | Skip the write-back entirely — there is no key to write. The AC document is still produced. |
| An Epic does not yet exist in Jira | Write `TBD` in the Epic cell. Never invent or predict an issue key. |
