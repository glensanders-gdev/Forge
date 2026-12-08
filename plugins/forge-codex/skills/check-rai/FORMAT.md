# Report Format: `docs/rai-report.md`

This is a living report. On re-runs, update findings that already exist in place, and move resolved
findings down to Resolved. Never delete a finding.

```markdown
# Responsible AI Readiness Report

**Last run:** YYYY-MM-DD · **Profile:** aps | industry [+ agentic] · **Sources reviewed:** [SOURCES.md last_reviewed]
> ⚠️ [Only when overdue] Sources overdue for review since [next_review]. Findings may rest on superseded guidance. Run `$check-rai --review-sources`.

**This is a readiness check, not an approval.** [aps: The deciding instrument is the DTA AI impact assessment tool.]
[If an organisation AI policy applies: Organisation policy: [path]. It takes precedence.]

## Use Cases
| # | Use case | Location | Scope | Indicative tier | Next instrument |
|---|----------|----------|-------|-----------------|-----------------|

## Summary
| Check set | Met | Partial | Gap | Not evidenced |
|-----------|-----|---------|-----|---------------|
[Count these from the Check Results table, never from memory. Each row must total the number of checks in its set.]

## Check Results
| Check | Status | Evidence | Finding |
|-------|--------|----------|---------|
[One row for every check in the spine, the profile and any overlay, in CHECKS.md order. Missing rows mean the run is incomplete. Met rows have no finding; every other row links to a finding.]

## Active Findings
### RAI-N: [Check ID]: [short title]: [Gap | Partial | Not evidenced]
- **Use case:** #
- **Evidence:** [file:line or document section, or "none found in [where looked]"]
- **Source:** [S-ID, section]
- **Why it matters:** [one sentence on the risk to people]
- **Suggested action:** [concrete next step]
- **Decision:** [Unreviewed | Fix | Accept: rationale | Defer: date | Expert review: who]

## Resolved Findings
[The same block, with the decision and the date it was resolved]

## Escalations
[Use cases flagged for legal or subject-matter review, with the reason]
```
