---
name: write-copilot-prompt
category: framework
standalone: true
description: Adapt a skill into one paste-ready prompt file for Microsoft 365 Copilot Chat, update a prompt after its skill changed, or write a new single-file prompt. Use when user wants a skill to run in Copilot Chat, a skill with a Copilot prompt has changed, or mentions /write-copilot-prompt. For a multi-file skill folder, use /write-a-skill.
---

# Write a Copilot Prompt

**[HITL]** Turn a skill into **one self-contained prompt file** that someone pastes into Microsoft 365
Copilot Chat. Copilot Chat cannot install a skill, read a repository, run a command or save a file,
so everything the skill needs travels inside the prompt and everything it produces comes back as
markdown. The format, the capability translations and the size rules are in
[PROMPT-FORMAT.md](PROMPT-FORMAT.md). Read it before drafting.

This skill writes the chat prompt only. The multi-file folder an agent installs is
`/write-a-skill`'s job.

## Process

1. **Name the mode.** Ask which one applies, and settle it before reading anything:
   - **Adapt:** an existing skill gets its first Copilot prompt.
   - **Update:** the skill changed and its prompt must match it again.
   - **New:** there is no source skill yet.<!--forge-only--> In Forge a prompt must name a shipped skill, because the build fails on one that doesn't. Run `/write-a-skill` first with `standalone: true`, then come back to adapt it.<!--/forge-only-->

   Done when the mode and the source skill's name are stated back to the user.

2. **Check the skill converts.** A skill has no useful chat version when its core needs a
   repository, a terminal, git, a test runner, a second AI model, the agent's own memory, or the
   user pasting restricted data into the chat. Stop there and say which need blocks it.<!--forge-only--> Offer a row
   for the *Not converted* table in `global/.claude/copilot/README.md` instead. The skill must also
   ship, with `standalone: true`, because the build fails on a prompt whose skill is held.<!--/forge-only-->
   Done when the blocking need is named, or when every step of the skill maps to something a chat can do.

3. **Choose the form.** The default is a **hand-adapted prompt**: condensed and rewritten for the chat.
   A skill that cites a standards pack, which must travel whole, is a **generated bundle** instead.<!--forge-only--> Add it
   to `$SelfContainedSkills` in `tools/build-forge-standalone.ps1`, which writes
   `copilot/<skill>-standalone.md`. Never hand-write a `-standalone.md` file.<!--/forge-only--> A skill may have both.
   Done when the form is stated. A generated bundle skips steps 4–6.

4. **Read the whole source.** Read `SKILL.md` and every file it cites. List what the prompt must
   carry inline (templates, criteria, tables, ID schemes) and what it drops (paths, scripts,
   tooling, references to skills the reader won't have). In **Update** mode, read the
   existing prompt too, and diff the skill change against it.
   Done when the carry and drop lists account for every section of the source.

5. **Draft the prompt** to the skeleton in [PROMPT-FORMAT.md](PROMPT-FORMAT.md). Apply every row of its
   translation table, and keep every gate the skill has.
   Done when no line asks Copilot to read, write, run or remember something outside the chat.

6. **Measure.** Count the characters. The prompt must fit in one Copilot message. Above 20,000
   characters it no longer fits Agent Builder, so name the size and say it is pasted into Chat.
   Done when the size is reported.

7. **Review with the user.** Present the draft, the carry and drop lists, and the size. Ask whether
   anything dropped is something the skill can't do without. Wait for an explicit **yes** before
   writing. Silence and "looks fine so far" are not approval.

8. **Write and register.** Save it as `<skill>.md` beside the skill, or wherever the user keeps
   prompts, and report the path.<!--forge-only--> In Forge, follow *Registering in Forge* below instead.<!--/forge-only-->

<!--forge-only-->
## Registering in Forge

1. Write `global/.claude/copilot/<skill>.md`. The filename is the skill's name exactly.
2. In `global/.claude/copilot/README.md`, add a row to *Prompts* in alphabetical order. Add the
   prompt to *Typical chains* where it belongs. Remove its row from *Not converted* if it has one.
   Add any prompt over 20,000 characters to the *Size* paragraph. Add a *Maintenance* note if the
   prompt embeds a fixed copy of criteria from a versioned pack.
3. Bump the patch of `forge_version` in `global/.claude/skills/manifest.json`. A prompt alone
   doesn't change the skill's version. An **Update** made alongside a skill change rides that
   change's bump instead.
4. Add a `CHANGELOG.md` entry naming the prompt, what it carries, and how output comes back.
5. Run `tools/build-forge-standalone.ps1 -Strict` and `tools/build-forge-codex.ps1`. Commit
   `dist/forge-standalone/` and `plugins/forge-codex/` with the change.
<!--/forge-only-->

## Rules

- One file. If something the prompt needs lives in another file, carry it inline.
- Write to Copilot as **you** and to the user as **I**, as the existing prompts do.
- Keep plain language. A Copilot reader may never have seen a repository.
- Keep every gate the skill has, as a typed word or a yes/no the user must send.

## Never

- Never write a prompt for a skill whose core needs a repository, terminal, git or the agent's own state. Say why it doesn't convert.
- Never let the prompt claim to have read, checked, saved or run anything the user didn't give it in the chat.
- Never cite a file path, script or skill the reader can't reach. Inline it or drop it.
- Never weaken or remove a gate to make the prompt shorter. Cut explanation instead.
- Never write the files before the user's explicit yes at step 7.<!--forge-only-->
- Never hand-write or edit a `-standalone.md` bundle, or anything under `dist/`. The build owns both.
- Never cite a Copilot prompt from a skill. The skill is the source and the prompt is a copy of it.<!--/forge-only-->

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| Prompt tells Copilot to "read `REFERENCE.md`" or "run the script" | **Dangling citation.** Inline the content or drop the step, and say in the output what was skipped |
| Copilot claims it saved a file or checked a system | **Phantom capability.** Add the matching row from the translation table to *How this works in Copilot Chat* |
| Long output stops mid-document | **Truncation.** Add numbered parts that end "Type CONTINUE for part N+1" |
| Prompt drifts from its skill after an edit | **Stale copy.** Run in Update mode, and diff the skill change against the prompt |
| Skill has a gate the prompt lost | **Dropped gate.** Restore it as a typed response. Shorten elsewhere |<!--forge-only-->
| Build fails: prompt names no shipped skill | **Orphan prompt.** Ship the skill (`standalone: true`), rename the file to match it, or remove the prompt |<!--/forge-only-->
