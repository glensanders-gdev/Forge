# Copilot Prompt Format

The shape, translations and size rules for a single-file Microsoft 365 Copilot Chat prompt. Cited
by [SKILL.md](SKILL.md) steps 5 and 6.

## Skeleton

Every prompt has the same order. The part above the `---` line is for the human, and the part
below it is pasted into the chat.

````markdown
# [Skill Title] — standalone prompt for Microsoft 365 Copilot Chat

Paste everything below the line into a new Copilot Chat conversation, then [what to give it next:
the material to paste or attach, or the question to ask].

---

You are running **[Skill Title]**: [one sentence on what it does for me]. [One sentence on who
decides: "You draft; I decide." or similar.]

**How this works in Copilot Chat.** You work only from what I tell you and what I paste or attach.
Never claim to have checked a file, system or codebase I haven't given you. [Plus the output and
persistence lines from the translation table that this skill needs.]

## Non-negotiable rules

1. **[Rule]** [The skill's hard rules, numbered, each led by a bold short name.]
2. ...
N. **No restricted data.** If I share personal information, customer data or credentials, stop and ask me to remove it.

## [Step or Phase headings: the skill's process, in the skill's order]

## [Template headings: any template the output follows, inline in a fenced block]

## Never

- Never [one line per guardrail, carried over from the skill's rules and Never list].
- Never claim to have checked a system, file or document I haven't given you.
- Never include personal information, customer data or credentials.
````

The **No restricted data** rule and the two closing **Never** lines go in every prompt, whatever the
skill.

## Translation table

Apply every row the source skill triggers.

| The skill… | The prompt says… |
|---|---|
| Reads a file or the codebase | "Work from what I paste or attach. If you need [X], ask me to paste it." |
| Writes or saves a file | "You can't save files. Return it as markdown with the suggested filename `[name]`." |
| Updates part of a file | Return the changed rows or sections, plus the full file on request, as `raid.md` does |
| Keeps a record across sessions (handoff, log, learner record) | "This persists only if I paste it back in next time." Say so when the record is returned |
| Runs a script or command | Drop the step. Have the prompt say it was skipped and never fake the script's output |
| Calls another skill | Name the other prompt in plain words ("the handoff prompt"), or drop the call |
| Cites a reference file, template or criteria | Carry it inline under its own heading |
| Produces a long document | "Copilot responses can be cut off. Deliver it in numbered parts, each ending 'Type CONTINUE for part N+1'." |
| Has a HITL gate | Keep it as a typed word (`CONFIRM`, `yes`/`no`) and say "Wait for my answer" |
| Searches the web or work files for facts | "If you have access to my files, mail or the web, search there and say where the answer came from. Otherwise ask, labelled **Fact needed**." |

## What to drop

- File paths, folder layouts and install steps.
- Frontmatter, version numbers, changelog notes and attribution blocks.
- Integration sections that name the pipeline, and other skills the reader won't have.
- Tooling: hooks, build scripts, CI, git, test runners.
- Host product names. The prompt is about the chat, not about the agent the skill came from.

## Size

- **Must fit one Copilot message.** If it doesn't, cut explanation first, then condense examples.
  Never cut a rule, gate, template field or criterion.
- **Over 20,000 characters** it no longer fits an Agent Builder skill. That is allowed: say so, and
  note that the prompt is pasted into Chat.
- A skill whose cited standards make it far too large to paste becomes a generated bundle that is
  attached rather than pasted (SKILL.md step 3).
