# Quarterly Source Review: `/check-rai --review-sources`

`[AFK]` fetch and compare · `[HITL]` `CONFIRM` before anything is written.

The review keeps [SOURCES.md](SOURCES.md) current. Government AI guidance changes between versions
without notice. The DTA policy moved from v2.0 to v2.1 ten months after v2.0 took effect, and the
National AI Centre's guidance moved to a new site. Running a check against stale sources produces
findings that look authoritative but are wrong.

## Process

1. **Fetch every source.** For each row in the register, fetch the URL. If the host's web fetch tool
   fails or times out, retry once with a plain HTTP client such as `curl`. Follow redirects and record
   where each URL finally lands. *Done when* every row is fetched, or marked **unverified** with the
   error.
2. **Compare.** For each fetched source, compare the version label, the "last updated" date, and
   every fact listed under **Facts the Checks Depend On** against the page. A moved URL counts as a
   change. Each site labels dates differently. digital.gov.au uses "LAST UPDATED", industry.gov.au
   uses "Date updated", and ai.gov.au uses "Published". A page that shows no date keeps its row
   *unverified*. Read version labels from the page body only. digital.gov.au's shared navigation
   prints the AI policy version on every page, so a version found in navigation proves nothing.
   *Done when* every source is classed as Unchanged, Changed, Moved or Unverified.
3. **Look for new instruments.** Scan each owner's AI landing page for a new policy, standard, tool
   or addendum that the register doesn't list. *Done when* every owner's landing page has been checked.
4. **Report.** Present a table with columns Source, Class, What changed, and Checks affected. Below
   it, draft the proposed edits to SOURCES.md and CHECKS.md. Write nothing yet.
5. **`[HITL]` Gate.** Ask for `CONFIRM` to apply the edits. On `CONFIRM`:
   - apply the edits;
   - set `last_reviewed` to today and `next_review` to three months from today;
   - set each verified row's Verified date.

   On any other reply, write nothing and tell the user the review is still due.
6. **Offer a reminder.** If no quarterly reminder exists and the host can schedule tasks, offer one
   that runs `/check-rai --review-sources` on `next_review`. Create it only after a typed `CONFIRM`.

## Rules

- **Only the register's URLs.** Fetch the URLs in SOURCES.md and the owners' landing pages, and
  nothing else. No work content leaves the machine.
- **Failed is unverified.** A source that could not be fetched keeps its old facts and is flagged.
  It never counts as unchanged.
- **Substance needs a human.** A version or date bump means a person reads what changed. A diff of
  labels alone doesn't settle the review.
- **The dates always move.** A review that confirms nothing changed still moves both dates, so the
  next reminder lands on schedule.
- **Installed copies.** Where the skill is installed from a shared repository, an edit to SOURCES.md
  is a repository change. Commit it through that repository's normal review.
