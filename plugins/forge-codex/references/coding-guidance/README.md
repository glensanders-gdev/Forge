---
paths:
  - "**.codex/forge/rules/**"
origin: Adapted from Glen Sanders (Forge / https://github.com/glensanders-gdev/Forge)
---

# Forge Rules

Language-agnostic coding standards and language-specific rule sets for AI-assisted development.

Origin: Adapted from Affaan Mustafa (ECC / github.com/affaan-m/ECC)

## Structure

```
rules/
├── common/                   # Language-agnostic baselines (always apply)
│   ├── ai-use.md             # What may enter an AI tool, checking AI output, owning the decision
│   ├── coding-style.md       # KISS/DRY/YAGNI, file limits, naming, error handling
│   ├── mock-data.md          # Never invent identity data; pointer to ../standards/mock-data/
│   ├── model-selection.md    # Opus main thread, offload grunt work to cheap subagents
│   ├── quality-checklist.md  # Pre-ship checklist
│   ├── research-first.md     # Search-before-writing rule
│   └── security.md           # Pre-commit security checklist
├── typescript/               # TypeScript rules; path-scoped to TypeScript sources (install via $lang-rules)
├── python/                   # Python rules
├── golang/                   # Go rules
├── [other languages]/        # Added via lang-rules; path-scoped like typescript/
├── requirements.md           # Path-scoped pointer to ../standards/requirements/
└── README.md                 # This file; path-scoped to .codex/forge/rules/ folders
```

Claude Code and VS Code load every `.md` file under `~/.claude/rules/` into every
session unless it carries `paths:` frontmatter. A file belongs here only if every session needs it
or it is path-scoped. Only `common/` loads everywhere: each language pack is scoped to its own
source files, `requirements.md` to requirements documents and this README to rules folders.
Standards a skill reads on demand live in `../standards/`.

## How Rules Are Used

- `review-diff` — reads common + active language rules as review baseline
- `build` — applies common + active language rules during TDD cycles
- `push-standards` — uses active rules as baseline; only documents project-specific additions
- `lang-rules` — installs and activates language rule sets per project

## Project Activation

Each project declares which rule sets apply via `.codex/forge/rules/active.md`. `$review-diff`,
`$build` and `$push-standards` read it, and without it they apply only the common rules.

Claude Code also loads a language pack on its own whenever a session reads a file
the pack's `paths:` covers, activated or not. A pack that `$lang-rules` copies into a
project keeps that frontmatter.

## Rules vs Skills

**Rules** define standards, conventions, and checklists that apply broadly — what the code must meet (e.g. "80% test coverage", "no hardcoded secrets", "functions under 50 lines"). They are reference documents the AI consults during `$review-diff`, `$build`, and `$push-standards`.

**Skills** provide deep, actionable instruction for specific tasks — how to do something (e.g. `$tdd`, `$review-diff`, `/security-review`). Skills may reference rules as the standard to enforce.

Language-specific rule files reference relevant Forge skills where appropriate. Rules tell you *what* to do; skills tell you *how* to do it.

## Rule Priority

Language-specific rules extend common rules and may override them where language idioms differ.
Common rules are never deactivated — they form the universal baseline.
