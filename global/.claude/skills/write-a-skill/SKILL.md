---
name: write-a-skill
category: framework
standalone: true
description: Create a new skill with the right structure, file locations, and registry updates. Use when user wants to create, write, or add a new skill, or mentions /write-a-skill. For a single paste-ready prompt for Microsoft 365 Copilot Chat, use /write-copilot-prompt.
---

# Write a Skill

Create a new skill following the standard structure. Skills live in `~/.claude/skills/` (global) or `.claude/skills/` (project-level override).<!--forge-only--> The Destination section below settles which of three destinations it belongs to — Forge, a company, or the public standalone distribution — and that answer drives every registry step below.<!--/forge-only-->

> **Writing well** — this file covers *structure* (which files, what to update). For the
> *craft* of the prose inside them — **leading words**, checkable **completion criteria**,
> information hierarchy, and pruning out **no-ops** — read [CRAFT.md](CRAFT.md) before
> drafting a description or step. Predictability (same process every run) is the goal.
>
> **Names** — [RESERVED-NAMES.md](RESERVED-NAMES.md) holds the names Claude Code already claims,
> and step 2 below gates on it. A shadowed skill never loads and says nothing about why.
>
> **One file for a chat assistant?** This skill writes the folder an agent installs. To adapt a
> skill into one paste-ready prompt for Microsoft 365 Copilot Chat, or write one from scratch, use
> `/write-copilot-prompt`. A skill can have both: write the folder here first, then adapt it there.

## Process

1. **Gather requirements** — ask the user:
   - What does this skill do?
   - What triggers it? (keywords, slash command, context)
   - Is it global (all projects) or project-specific?
   - Does it need supporting files (REFERENCE.md, EXAMPLES.md, scripts)?<!--forge-only-->
   - **Where does it belong — Forge, a company, or the public distribution?** (see Destination below)<!--/forge-only-->

2. **Check the name against [RESERVED-NAMES.md](RESERVED-NAMES.md)** — compare the proposed
   name to every Reserved row before anything is scaffolded. Report the result either way:
   "`<name>` is not on the reserved list (last verified YYYY-MM-DD)" is the pass, and it names
   the date so the author knows what the clearance is worth.

   **On a match, stop and gate.** Name the collision, quote the row's source and the stamp date,
   and offer two paths: a different name, or proceeding under the existing one. Proceeding
   requires the human to type `CONFIRM` — the list is stale by construction, so an author who
   knows the name has since been released may override it. Never scaffold through a match on
   your own judgement.

   Check the At Risk table too. A hit there is not a block — say so, and move on.

3. **Draft the skill** — create:
   - `SKILL.md` with concise instructions — target under 100 lines; if workflow logic exceeds this, extract supporting content (reference tables, templates, examples, scripts) to additional files (`REFERENCE.md`, `FORMATS.md`, `scripts/`, etc.)
   - Additional files for any content that would push `SKILL.md` over 100 lines or has a distinct domain
   - A command file if a `/user:skill-name` trigger is needed

4. **Review with user** — present the draft and ask:
   - Does this cover your use cases?
   - Anything missing or unclear?
   - Should any section be more or less detailed?

5. **Write the files** — once confirmed, create all files and make the updates in *After Writing Files* below.

<!--forge-only-->
## Destination

**Confirm the destination — ask, do not guess.** Three destinations, settled before step 3. The
answer settles where the files land, which registries are updated, and whether the text becomes
public.

Put it to the author plainly: *"Is this a Forge skill, a company skill, or a standalone skill?"*

| Answer | Files land in | Frontmatter | Registries |
|---|---|---|---|
| **Forge** — it reads or writes Forge's document estate, sprint state, or company config | `global/.claude/skills/[name]/` | `standalone: false` | `manifest.json`, `CHANGELOG.md`, `README.md`, the `/commands` table |
| **Standalone** — it is useful to someone with no kanban, no sprint and no knowledge base, just a repository | `global/.claude/skills/[name]/` | `standalone: true` | all of the above, **and the text is published publicly** |
| **Company** — it encodes one company's systems, processes, or vocabulary | `~/.claude/companies/[active]/.claude/skills/[name]/` | no `standalone:` key — the standalone build never scans there | none of Forge's; the company repo's own git history is the record |

**The destination sets `standalone:` — never put both questions to the author.** The key is
mandatory for anything under `global/.claude/skills/`: the standalone build refuses to run
when a single skill lacks it, so one unanswered question blocks the distribution for every
other skill.

**`true` means public.** The skill's text, including its examples and failure modes, is
published under the author's name to a repository anyone can read. Say so when asking —
an author who knows that writes differently.

**Unsure between Forge and Standalone? Take Forge.** A held skill is invisible; a shipped
one that makes no sense outside Forge is a bug report from a stranger.

**Resolve `[active]` before writing a company skill** — read `active_company` from
`~/.claude/preferences.md`. Where it is unset, or more than one company is installed, ask
which. Never write into a company directory on an inference, and never add a company skill
to Forge's `manifest.json` — company content is not committed to the Forge repository.

**A company skill is installed into `~/.claude/skills/` alongside the Forge portfolio**, so
its name shares one discovery namespace with every Forge and standalone skill. Check the
manifest for a collision as well as [RESERVED-NAMES.md](RESERVED-NAMES.md); a company skill
taking a Forge skill's name silently replaces it at install time.
<!--/forge-only-->

## File Structure

```
~/.claude/skills/[skill-name]/
  SKILL.md           ← required
  REFERENCE.md       ← if content exceeds 100 lines
  EXAMPLES.md        ← if examples would clutter SKILL.md

~/.claude/commands/[skill-name].md   ← if slash command needed
```

<!--forge-only-->A company skill uses the same two-file layout one level down, under
`~/.claude/companies/[active]/.claude/` — `skills/[skill-name]/SKILL.md` and
`commands/[skill-name].md`. Nothing else about the layout changes.

<!--/forge-only-->## SKILL.md Template

```markdown
---
name: skill-name
category: [pipeline|ideation|session|code-quality|knowledge|metrics|pi-release|sprint|maintenance|company|framework]
standalone: [true|false]
description: What this skill does. Use when [specific triggers].
---

# Skill Name

Brief description of what this skill does and when to use it.

## Process

1. Step one
2. Step two
3. Step three

## Rules

- Rule one
- Rule two

## Output Format

[Describe what the skill produces]
```

## Description Requirements

The description is the primary signal the agent uses to select the right skill. Write it carefully:

- Max 1024 characters
- First sentence: what it does — front-load the skill's **leading word** (see [CRAFT.md](CRAFT.md))
- Second sentence: "Use when [specific triggers]" — one trigger per genuine branch; collapse synonyms that just rename the same branch
- Be specific — vague descriptions cause the wrong skill to be selected
- Prune harder than the body: a description is paid for on every turn, so cut any identity already stated in the skill body

**Good:**
```
Generate release notes from completed tickets, commit log, and decision records. Use when user runs /changelog, or a release is being prepared.
```

**Bad:**
```
Helps with releases.
```

## Command File Template

If the skill needs a `/user:skill-name` trigger, create `~/.claude/commands/[skill-name].md`<!--forge-only--> (in the repository, `global/.claude/commands/[skill-name].md`)<!--/forge-only--> containing plain text only — **not** a SKILL.md frontmatter file. The format is one short paragraph:

```
Invoke the [skill-name] skill. [What it does and what it produces.] [Key arguments or flags if any.] Use when [trigger conditions].
```

**Example** (`~/.claude/commands/handoff.md`):
```
Invoke the handoff skill. Compact the current session into a structured handoff for one stream of work, written to docs/handoffs/[stream].md and indexed in the register at docs/HANDOFF.md. References project artifacts by path rather than reproducing them. Suggests which skills the next session should use first. Optional arguments: the stream slug, and a description of what the next session will focus on (e.g. /handoff login-flow "next session: implement the login flow"). Add --archive to also save a timestamped copy, or --close to retire the stream.
```

<!--no-adapt-->The command file is what registers `/user:skill-name` in Claude Code.<!--/no-adapt--> Without it, the skill exists but cannot be invoked as a slash command.

## After Writing Files<!--forge-only-->

**A company skill stops at step 2 below.** Forge's `manifest.json`, `CHANGELOG.md`, `README.md`
and `/commands` table index the Forge portfolio only — a company skill in any of them leaks
company content into a public repository. Commit it in the company repo instead, via
`/sync-company`.<!--/forge-only-->

1. Confirm the files created/updated and their locations.
2. Remind the user: project-level skills go in `.claude/skills/[skill-name]/SKILL.md` and override global skills of the same name.<!--forge-only-->
3. Update `~/.claude/skills/manifest.json`:
   - New skill: add entry with version `"1.0.0"`
   - Updated skill: bump the existing version (`1.0.0` → `1.1.0`, `1.1.0` → `1.2.0`, etc.). Never leave the manifest at the old version after a meaningful change — a frozen version number is the same as no version number.
   - **`manifest.json` is the only place a skill's version lives.** Never add a `version:` field to `SKILL.md` frontmatter — the template above has none. A version in both files is two sources of truth for one number, and the copy in frontmatter is the one that goes stale, silently, because nothing reads it. `/skill-health` reports one as ⚠️ Amber.
4. Update `~/.claude/CHANGELOG.md` — add an entry for the new or changed skill under the current framework version.
5. Fence any host-product claim. The Codex build rewrites <!--no-adapt-->`Claude Code` → `Codex` and `~/.claude/` → `~/.codex/forge/`<!--/no-adapt--> on every adapted file, so a sentence naming one host as a *distinct product* ships as a false statement. See <!--no-adapt-->`CLAUDE.md`<!--/no-adapt--> § Naming a host product.
6. **Copilot prompt.** If `global/.claude/copilot/[skill-name].md` exists, the change is not done until that prompt matches it: update it with `/write-copilot-prompt`. For a new `standalone: true` skill that works without a repository, offer `/write-copilot-prompt` to adapt it. Never write a Copilot prompt from this skill.<!--/forge-only-->

## When to Split Files

Split into separate files when:
- `SKILL.md` exceeds 100 lines — extract supporting content to `REFERENCE.md`, `FORMATS.md`, or other named files
- Content has distinct domains (e.g. workflow logic vs output templates vs scripts)
- Advanced reference material (reference tables, stub templates, config schemas) is rarely needed during normal use — keeping it out of `SKILL.md` keeps the workflow scannable

## Review Checklist

Before finalising, verify:<!--forge-only-->
- [ ] Read `~/.claude/PRINCIPLES.md` — does this skill follow the 8 design principles?<!--/forge-only-->
- [ ] Read [CRAFT.md](CRAFT.md) — description front-loads a **leading word**, every step has a **checkable completion criterion**, and the prose survives the **no-op test** (no line that changes nothing versus the agent's default)
- [ ] **Name checked against [RESERVED-NAMES.md](RESERVED-NAMES.md)** — no Reserved row matches, or a match was overridden by a typed `CONFIRM` and the reason recorded<!--forge-only--> in the CHANGELOG entry
- [ ] **Destination confirmed** — Forge, company, or standalone; put to the author, never inferred from the skill's topic (see Destination)
- [ ] **If a company skill** — written under `~/.claude/companies/[active]/.claude/`, with `[active]` resolved from `active_company` rather than assumed, and absent from Forge's `manifest.json`, `CHANGELOG.md`, `README.md` and `/commands` table
- [ ] `standalone:` field set to `true` or `false` — asked of the author, never inferred; the standalone build fails without it
- [ ] If `standalone: true`, the skill reads correctly for someone with no kanban, sprint, or knowledge base — no dangling `/skill` references to held skills<!--/forge-only-->
- [ ] `category:` field set — valid values: `pipeline`, `ideation`, `session`, `code-quality`, `knowledge`, `metrics`, `pi-release`, `sprint`, `maintenance`, `company`, `framework`
- [ ] Description includes "Use when [triggers]"
- [ ] `SKILL.md` is under 100 lines — dense reference tables, stub templates, and rarely-needed config extracted to `REFERENCE.md` or additional named files
- [ ] No time-sensitive information included
- [ ] Command file created if slash command needed<!--forge-only-->
- [ ] **Copilot prompt in sync** — `global/.claude/copilot/[skill-name].md`, if one exists, updated via `/write-copilot-prompt` in the same change
- [ ] **If adapting from an external source** — use `/user:assimilate` instead. It handles attribution, fit evaluation, and adaptation automatically.
- [ ] Terminology consistent with `docs/CONTEXT.md`
- [ ] `manifest.json` updated with new skill and version `"1.0.0"`
- [ ] `SKILL.md` frontmatter carries **no** `version:` field — the manifest owns the version
- [ ] **Host names fenced** — every sentence that names <!--no-adapt-->Claude Code, Claude Desktop, or a `~/.claude/` path<!--/no-adapt--> as a specific product, rather than meaning "the host you are running on", is wrapped in a `no-adapt` fence. Ask which host the sentence is *about*, not which host will read it
- [ ] **`~/.claude/skills/commands/SKILL.md` updated** — add the new command to the correct section in the command reference table. This is mandatory — never skip it.
- [ ] **`~/.claude/CHANGELOG.md` updated** — add the new skill under the current `forge_version` entry (or create a new version entry if bumping the version). Version bump guidance: patch (x.x.N) for skill fixes, minor (x.N.0) for new skills, major (N.0.0) for lifecycle changes (new pipeline phases, fundamental workflow changes). Never let the changelog drift from the actual skill set.
- [ ] **`README.md` updated** — increment the skill count in the "What's Included" intro line (e.g. "**94 skills**"), add the new skill to the correct category row in the table, and update any other inline counts (e.g. the file structure section).
- [ ] **Git tag and GitHub Release created** — after merging to `main`: (1) push the tag: `git tag v[forge_version] <main-sha> && git push origin v[forge_version]`; (2) create a GitHub Release using that tag, pasting the relevant CHANGELOG section as the release body. Tags anchor version strings to specific commits; Releases surface them in the repo UI and enable future API-based version checks.
- [ ] **Diagrams reviewed** — if a new pipeline phase was added, or the delivery lifecycle changed materially, update `~/.claude/forge-sequence.mmd` (installed single-file) and `docs/diagrams/framework-complete.mmd` + the relevant `docs/diagrams/phase-NN-*.mmd` file. Not required for every skill — only when a diagram would be materially wrong without the update.<!--/forge-only-->

## Failure Modes

When the skill you just wrote misbehaves, the cause is usually one of these. Full diagnosis and cures in [CRAFT.md](CRAFT.md#failure-modes-of-skill-prose).

| Condition | Behaviour |
|-----------|-----------|
| Agent stops a step before it's genuinely done | **Premature completion** — sharpen the step's completion criterion first; only split by sequence if it stays fuzzy in practice |
| Same instruction restated in two places, now drifting | **Duplication** — keep one authoritative copy, reference it from the other |
| Skill keeps growing; nobody dares delete | **Sediment** — run the relevance test on every edit and cut dead lines |
| Skill is too long though every line is live | **Sprawl** — disclose tier-3 reference behind context pointers in a sibling file |
| A line that changes nothing versus the agent's default | **No-op** — delete it, or replace a weak leading word with a stronger one |
| A "never" rule that's really steering intended behaviour | **Negation** — reframe as a positive leading word; keep "never" only for guardrails on consequential/irreversible actions |
| Skill was authored and never loads, with no error | **Shadowed name** — a vendor command won it. Check [RESERVED-NAMES.md](RESERVED-NAMES.md); a rename is a major version, and no stub or alias survives at the old name |
| Proposed name matches a Reserved row | Stop and gate — offer a rename, or a typed `CONFIRM` to proceed. Never decide it alone |
| Reserved list stamp is older than the staleness threshold | Say so at the point of the check, run the refresh procedure in [RESERVED-NAMES.md](RESERVED-NAMES.md), then check the name |<!--forge-only-->
| `SKILL.md` frontmatter has a `version:` field | Delete the line, whatever it says. Never reconcile it against the manifest instead — that keeps the second source of truth alive |
| Destination inferred from the skill's topic | Ask. A skill can be entirely about code and still be company-private |
| A company named, but `active_company` unset or several installed | Stop and ask which company. Never write into a company directory on an inference |
| Company skill appears in Forge's `manifest.json`, `CHANGELOG.md`, `README.md` or `/commands` table | Remove it — those index the Forge portfolio, which is public. Commit the skill in the company repo via `/sync-company` instead |
| Source is an external skill/article | Stop — use `/user:assimilate`, which handles fit evaluation and attribution |
| Generated Codex copy states something untrue about its host | **Host-name falsification** — an unfenced product name was rewritten by the build; fence the span and rerun `tools/build-forge-codex.ps1` |<!--/forge-only-->
