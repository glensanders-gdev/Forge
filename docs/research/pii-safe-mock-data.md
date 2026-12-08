# Research: PII-Safe Mock Data Generation

**Date:** 2026-12-08
**Status:** Complete — primary sources checked 2026-12-08 (Ofcom outstanding; see Verification)

## Question

Should Forge have a skill that generates mock data (UI prototypes, seed data, test fixtures,
demos) which cannot point at a real person, business or account? If so, what values may it use,
and what does it add over faker libraries and existing tools?

## Current State in Forge

| Artefact | What it does | Gap |
|----------|--------------|-----|
| `rules/common/mock-contact-data.md` | ACMA reserved AU phone numbers (v4.34.0) | Phone numbers only |
| `/check-pii` | Detects PII after the fact; suggests `example.com`, "Test User" | Detects, never generates |
| `/prototype` (`ui-prototype.md`) | Reuse the page's existing data | Silent when no data exists |
| `/tdd` (`mocking.md`) | Mocking external service boundaries | Silent on fixture contents |

No Forge skill generates mock data.

## Findings

### 1. Values with a formal reservation

These are reserved by a standards body, regulator or vendor and are safe by construction.

| Data type | Reserved value | Source | Confidence |
|-----------|----------------|--------|------------|
| Email / domain | `example.com`, `.net`, `.org`; TLDs `.test`, `.example`, `.invalid`, `.localhost` | RFC 2606, RFC 6761 | Standard, well established |
| IPv4 | `192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24` | RFC 5737 | Standard, well established |
| IPv6 | `2001:db8::/32`; `3fff::/20` | RFC 3849; RFC 9637 | Established; RFC 9637 verified |
| AU phone | `(0X) 5550 xxxx`, `(0X) 7010 xxxx`, 30 `0491` mobiles, 1800/1300 set | ACMA | Verified 2026-12-08 (page read directly) |
| UK phone | `01632 960xxx`, `020 7946 0xxx`, `07700 900xxx` | Ofcom "numbers for drama" | **Unverified** — Ofcom page behind a bot check; values secondhand |
| US/CA phone | `NXX-555-0100` to `0199` (555 is the exchange: `202-555-0123`) | NANPA 555 line numbers page | Verified |
| Payment card | Visa `4242 4242 4242 4242`, MC `5555 5555 5555 4444`, Amex `3782 822463 10005` | Stripe testing docs | Verified |

Not reserved: `example.com.au`. No NZ fictional phone range was found.

### 2. Data types with no reservation

| Data type | Finding | Collision risk |
|-----------|---------|----------------|
| Person names | No registry | Any realistic name likely belongs to someone |
| Company names | None; ASIC/ABR names are public | Realistic names may collide |
| AU street addresses | No Australia Post fictional-address policy. Its addressing guide uses `Citizen` / `Example Street` / `Sample … Co` placeholders for layout | Real street + real number = real household |
| TFN | ATO supplies the algorithm to developers on request only; weights 1,4,3,7,5,8,6,9,10 (mod 11) are third-party; no public test TFNs | Check-valid fakes can be real |
| ABN | Public algorithm (mod 89, ABR). ABR's worked example **51 824 753 556 is the ATO's live ABN**; ABR "test cases" are live entities | Check-valid fakes can be real |
| ACN, Medicare, licence, passport | No public test values. Medicare test data is gated to registered developers (not redistributable). ASIC's illustrative ACN `123 456 789` fails the check digit | Check-valid fakes can be real |
| BSB / account | No universal test BSB; sandbox-specific values only (Westpac, Volt, Azupay) | Random BSB may be a real branch |
| DOB, rego plate, IBAN | No reservation | Low alone; identifying in combination |

Safe practice where nothing is reserved: values that are obviously synthetic (patterned, or failing
the check digit), or the integration vendor's own sandbox values.

### 3. Faker libraries

- `@faker-js/faker` has `en_AU` (and `en_AU_ocker`). `internet.email()` uses real free-mail
  providers; `internet.exampleEmail()` uses `example.*`. A 2022 docs change (PR #959) states output
  may be real data; maintainers chose a warning over blocking real values.
- Python Faker has an `en_AU` locale. Its phone formats and `safe_email` behaviour were not verified.
- Both support seeding for deterministic output; faker-js output can change across major versions.
- **Net:** faker generates plausible data, not reserved data. Safety requires overriding generators.

### 4. Tools

| Tool | Purpose | Fit |
|------|---------|-----|
| Mockaroo | Schema-driven generator | Generates from scratch; no reservation guarantees |
| SDV | Statistical synthesis from real data | Needs real data — wrong direction |
| Tonic.ai | Mask or synthesise from real databases | Anonymisation, commercial |
| NeMo Data Designer (ex-Gretel) | LLM-driven synthetic data | Generation; no AU safe-value set |
| Microsoft Presidio | PII detection / anonymisation | Useful as a post-generation check |
| mostlyai-mock | LLM prompts for tables | No stated PII guarantee |

### 5. Existing agent skills

- Tessl `testland/synthetic-pii-generator` is the closest match: a safe-constants lookup table
  (IRS 900-series SSNs, issuer test cards, fictional phone ranges), `_synthetic: true` row tagging.
  US-centric; AU coverage unverified.
- Others found (`testland/faker-synthetic-data`, `test-data-governance-reference`, a Smithery
  test-data-management skill) are general. No AU-specific PII-safe skill was found.

### 6. Guidance

- **ISO/IEC 27001:2022 A.8.33** — test information must be appropriately selected, protected and
  managed (secondary summaries; standard text not read).
- **OAIC** — de-identification guidance and the OAIC/Data61 Decision-Making Framework exist; APP 11
  covers destroying or de-identifying unneeded information. No test-environment-specific guidance found.
- **AEPD (Spain)** — avoid real personal data in testing. **UK MoJ** — live data in test not permitted
  by default; DPIA required.
- Masked or pseudonymised data can still be personal data under GDPR.
- **LLM risk** — OWASP LLM02 lists memorisation and extraction of training data; research shows larger
  models emit PII more readily. No guidance specific to an LLM *inventing* a real person's details was
  found. Free-form invention of identity data by an LLM is therefore the unmanaged risk.

## Options

**A — Extend the rule only.** Grow `mock-contact-data.md` into a full safe-values reference.
**B — New skill `/mock-data` plus an on-demand safe-values standard.** The skill generates data for a
stated schema from constrained sources only; the table lives in `standards/`.
**C — Adopt the Tessl skill.** Assimilate `testland/synthetic-pii-generator` and add AU values.

## Trade-offs

| | A — Rule only | B — Skill + standard | C — Adopt Tessl |
|---|---|---|---|
| Generates data | No — guidance only | Yes | Yes |
| AU coverage | Yes | Yes | Needs adding |
| Session token cost | Grows every session (always loaded) | Near zero until invoked | Near zero until invoked |
| Post-generation check | No | Can call `/check-pii` or a Presidio-style scan | Partial |
| Effort | Low | Medium | Medium (licence + adaptation) |

## Recommendation

**Option B**, borrowing the shape of the Tessl skill (C) through `/assimilate` if its licence allows.

1. **`standards/mock-data/safe-values.md`** — the tables in Findings 1–2, by type and country, each
   value with its source. Move the ACMA table here; shrink the always-loaded rule to the "never"
   rules and a pointer.
2. **`/mock-data` skill** — takes a schema or UI description, a count, a locale and a seed:
   - draws identity fields only from the safe-values standard, never free-form LLM invention;
   - uses patterned or check-digit-failing values for unreserved identifiers, unless the user names
     a sandbox whose test values apply;
   - names from a synthetic pattern (e.g. "Test User 001") or a curated list of non-famous names;
   - tags output as synthetic (`_synthetic: true` or a file header);
   - emits a faker override snippet for the project's language when code-level generation is wanted;
   - runs `/check-pii`-style detection over the output before handing it back. `[AFK]` generation,
     `[HITL]` when a field type has no safe source.
3. Wire it from `/prototype`, `/tdd` and `/check-pii` remediation.

## Verification — 2026-12-08

| Item | Result | Source |
|------|--------|--------|
| ATO — TFN | No public test TFNs; algorithm supplied to developers on request (Digital Partnership Office). Test scenario doc contains no TFN values | softwaredevelopers.ato.gov.au (scenario docx read) |
| Services Australia — Medicare | No public test numbers; test data issued inside the Health Systems Developer Portal to registered vendors. Treat as not redistributable | servicesaustralia.gov.au HI Service developer page (read) |
| Australia Post — addresses | No fictional-address policy. Addressing guide placeholders: `A Citizen`, `3 Example Street`, `Sample Games Co`. PAF/AMAS data is licensed and real — never use | auspost.com.au correct-addressing.pdf (read) |
| ABR — ABN | Worked example `51 824 753 556` confirmed by ABN Lookup as the **Australian Taxation Office** (active). ABR web-service "test cases" are live entities. Neither is mock-safe | abr.business.gov.au AbnFormat, WebServiceResponse, ABN Lookup (read) |
| ASIC — ACN | No test values or published algorithm; illustrative `123 456 789` fails the third-party check (weights 8…1) | asic.gov.au ACN digit check page (read) |
| Licence, passport, DVS | No public test values found | — |
| NANPA | `555-0100`–`0199` reserved as fictitious, non-working | nanpa.com/numbering/555-line-numbers (read) |
| Ofcom | **Not verified.** Page sits behind a Cloudflare bot check; not bypassed. Needs a human read | ofcom.org.uk numbers-for-drama |
| Tessl `synthetic-pii-generator` | MIT (repo `testland/qa`); no Australian coverage. Approach: RFC 2606 emails, reserved phone ranges, processor test cards verbatim, no Luhn generation, `_synthetic: true`, verification step | github.com/testland/qa (read via API) |
| Python Faker `en_AU` | Phones fully random: `0[2378] #### ####`, `04## ### ###` — can be live. `email()` / `safe_email()` use `example.*`; `free_email()` uses real providers | joke2k/faker source (read) |
| faker-js `en_AU` | Phones fully random: `(02\|03\|07\|08) #### ####`, `04## ### ###` — can be live | faker-js/faker `next` source (read) |

### Consequences for the standard

- **Assumption A4 resolved:** agencies publish no reusable test values for TFN, Medicare, licence or
  passport. Every unreserved AU identifier must be an obviously synthetic pattern that **fails** its
  check digit (e.g. ACN `123 456 789`; TFN `123 456 789`, which fails the mod-11 check), unless the
  user names a sandbox whose own test values apply.
- **Never use "documented examples" as mock data** — the ABR's own example ABN is a live government
  entity. A value appearing in official documentation is not evidence that it is fictional.
- **Faker overrides are mandatory for AU phones** in both libraries; Python Faker's default email is
  already safe, faker-js's is not.
- **Assumption A6 resolved:** Tessl skill is MIT — can be adapted via `/assimilate` with the
  copyright notice retained. It contributes the approach, not AU values.

### Still open

- Ofcom drama ranges (UK) — human read of the Ofcom page.
- Whether `GPO Box 123, SYDNEY NSW 2000` (Australia Post example) is a live box — avoid until known.

## References

- ACMA — https://www.acma.gov.au/phone-numbers-use-tv-shows-films-and-creative-works
- RFC 2606 — https://www.rfc-editor.org/rfc/rfc2606 · RFC 6761 — https://www.rfc-editor.org/rfc/rfc6761
- RFC 5737 — https://www.rfc-editor.org/rfc/rfc5737 · RFC 3849 — https://www.rfc-editor.org/rfc/rfc3849 · RFC 9637 — https://www.rfc-editor.org/rfc/rfc9637.html
- Ofcom drama numbers — https://www.ofcom.org.uk/phones-and-broadband/phone-numbers/numbers-for-drama
- Stripe testing — https://docs.stripe.com/testing
- ABN format — https://abr.business.gov.au/Help/AbnFormat
- TFN algorithm (python-stdnum) — https://arthurdejong.org/python-stdnum/doc/1.5/stdnum.au.tfn.html
- Medicare format (HL7 AU) — https://hl7.org.au/fhir/5.0.0/StructureDefinition-au-medicarecardnumber.html
- Westpac test data — https://paymentsplus.westpac.com.au/docs/user-guides/test-data/
- faker-js localisation — https://fakerjs.dev/guide/localization · internet API — https://fakerjs.dev/api/internet · PR #959 — https://github.com/faker-js/faker/pull/959
- Python Faker en_AU — https://faker.readthedocs.io/en/latest/locales/en_AU.html
- OAIC de-identification — https://www.oaic.gov.au/privacy/privacy-guidance-for-organisations-and-government-agencies/handling-personal-information/de-identification-and-the-privacy-act
- ISO 27001 A.8.33 summary — https://www.isms.online/iso-27001/annex-a-2022/8-33-test-information-2022/
- AEPD — https://aepd.es/en/prensa-y-comunicacion/blog/data-breaches-development-and-pre-production-enviroments
- UK MoJ — https://security-guidance.service.justice.gov.uk/using-live-data-for-testing-purposes
- OWASP LLM02 — https://genai.owasp.org/llm2026/llm022026-sensitive-information-disclosure/
- Tessl synthetic-pii-generator — https://tessl.io/registry/testland/synthetic-pii-generator (source: https://github.com/testland/qa, MIT)
- NANPA 555 line numbers — https://nanpa.com/numbering/555-line-numbers
- ABR web service test cases — https://abr.business.gov.au/Documentation/WebServiceResponse
- ATO TFN declaration test scenario — https://softwaredevelopers.ato.gov.au/sites/default/files/resource-attachments/TFN_declaration_reporting_test_scenario_v4.0.0_0.docx
- Services Australia HI Service for developers — https://www.servicesaustralia.gov.au/healthcare-identifier-hi-service-for-software-developers
- Australia Post correct addressing — https://auspost.com.au/content/dam/auspost_corp/media/documents/correct-addressing.pdf
- ASIC ACN digit check — https://asic.gov.au/for-business/registering-a-company/steps-to-register-a-company/australian-company-numbers/australian-company-number-digit-check
- Python Faker en_AU phones — https://github.com/joke2k/faker/blob/master/faker/providers/phone_number/en_AU/__init__.py
- faker-js en_AU phones — https://github.com/faker-js/faker/tree/next/src/locales/en_AU/phone_number/format
