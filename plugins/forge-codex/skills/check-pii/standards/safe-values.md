# Mock Data — Safe Values

> Governs the values used for identity, contact and financial fields in mock data, seed data, test
> fixtures, prototypes, screenshots and demos. Read on demand; nothing loads it automatically.
> The always-loaded summary is `rules/common/mock-data.md`.

**Last verified:** 2026-12-08. Research and sources: `docs/research/pii-safe-mock-data.md` in the
Forge repository.

## The Rule

**Every identity, contact or financial value in mock data comes from this file. Never invent one,
and never accept a faker library's default.**

An invented value, or one a faker library or a language model produces, may belong to a real
person, business or account. A value printed in official documentation is not evidence that it is
fictional: the ABR's own worked example ABN is a live government entity.

## Selection Order

For each field, take the first source that exists:

1. **Reserved** — a value or range a standards body or regulator reserves for fiction or
   documentation (Section A). Safe by construction.
2. **Sandbox** — the test values of the specific system the data will meet (a payment provider's
   test mode, a government vendor environment), when the user names that system. Valid only there,
   and only where that provider permits reuse.
3. **Synthetic pattern** — an obviously fake value that **fails** the identifier's validation
   (Section B). Cannot collide with a real identifier.
4. **None** — stop and ask. Never fall back to a realistic invented value.

Mark every generated dataset as synthetic: a `_synthetic: true` field per record, or a header
comment in the file, so a later scan or reader cannot mistake it for real data.

---

## A. Reserved Values

### Email and domains

| Use | Value | Source |
|-----|-------|--------|
| Email address | `name@example.com`, `@example.net`, `@example.org` | RFC 2606 |
| Application domain | `*.test`, `*.example` | RFC 2606, RFC 6761 |
| Must never resolve | `*.invalid` | RFC 2606 |

`example.com.au` is **not** reserved. Never use a `.com.au` or other real domain.

### IP addresses

| Use | Range | Source |
|-----|-------|--------|
| IPv4 | `192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24` | RFC 5737 |
| IPv6 | `2001:db8::/32`, `3fff::/20` | RFC 3849, RFC 9637 |

### Phone numbers — Australia (ACMA)

Source: ACMA, *Phone numbers for use in TV shows, films and creative works*
(acma.gov.au/phone-numbers-use-tv-shows-films-and-creative-works). Read 2026-12-08.

**Geographic** — area code and first four digits fixed; the last four (`xxxx`) are free.

| Region | Numbers |
|--------|---------|
| Central East (NSW, ACT) | `(02) 5550 xxxx`, `(02) 7010 xxxx` |
| South East (VIC, TAS) | `(03) 5550 xxxx`, `(03) 7010 xxxx` |
| North East (QLD) | `(07) 5550 xxxx`, `(07) 7010 xxxx` |
| Central West (SA, WA, NT) | `(08) 5550 xxxx`, `(08) 7010 xxxx` |

**Mobile** — these 30 numbers only. It is a list, not a range.

```
0491 570 006  0491 570 156  0491 570 157  0491 570 158  0491 570 159
0491 570 110  0491 570 313  0491 570 737  0491 571 266  0491 571 491
0491 571 804  0491 572 549  0491 572 665  0491 572 983  0491 573 770
0491 573 087  0491 574 118  0491 574 632  0491 575 254  0491 575 789
0491 576 398  0491 576 801  0491 577 426  0491 577 644  0491 578 957
0491 578 148  0491 578 888  0491 579 212  0491 579 760  0491 579 455
```

**Freephone and local rate**

```
1800 160 401  1800 975 707  1800 975 708  1800 975 709  1800 975 710  1800 975 711
1300 975 707  1300 975 708  1300 975 709  1300 975 710  1300 975 711
```

International format drops the leading `0`: `+61 491 570 006`, `+61 2 5550 1234`.
For more than 30 distinct numbers, vary the `xxxx` of a geographic number (80,000 values).

### Phone numbers — other countries

| Country | Value | Source | Status |
|---------|-------|--------|--------|
| US / Canada | `NXX-555-0100` to `NXX-555-0199` — 555 is the exchange (`202-555-0123`) | NANPA 555 line numbers | Verified 2026-12-08 |
| UK | `01632 960xxx`, `020 7946 0xxx`, `07700 900xxx` | Ofcom, numbers for drama | **Unverified** — confirm on the Ofcom page before use |
| New Zealand | None found | — | Ask |

### Payment cards

Use processor-published test cards verbatim. Never generate a Luhn-valid number.

| Card | Number | Source |
|------|--------|--------|
| Visa | `4242 4242 4242 4242` | Stripe testing docs |
| Mastercard | `5555 5555 5555 4444` | Stripe testing docs |
| American Express | `3782 822463 10005` | Stripe testing docs |
| Generic decline | `4000 0000 0000 0002` | Stripe testing docs |

Any future expiry; any 3-digit CVC (4-digit for Amex). If the system under test uses another
processor, use that processor's published test cards instead.

---

## B. Synthetic Patterns

No reserved values exist for these types. Agencies publish no reusable test values (checked
2026-12-08: ATO, Services Australia, Australia Post, ABR, ASIC). Use a pattern that is visibly
fake and fails validation, so it cannot collide with a real identifier.

| Field | Pattern | Why it is safe |
|-------|---------|----------------|
| TFN | `123 456 789` | Fails the mod-11 check (third-party weights; the ATO supplies its algorithm only to registered developers) |
| ABN | `12 345 678 901` | Fails the ABR mod-89 check |
| ACN | `123 456 789` | ASIC's own illustration; fails the check digit |
| Medicare card | `1234 56789 1` | First digit outside the valid 2–6 range |
| Driver licence | `TEST0001`, or all zeros where the field is numeric | Formats differ by state; none reserved |
| Passport | Letter prefix plus all zeros, e.g. `N0000000` | No reservation; zeros mark it as fake |
| BSB / account | `000-000` / `00000000` | Patterned; assignment of `000-000` not verified — never use in a payment flow |
| IBAN | The integrating provider's published test IBANs | Never generate a mod-97-valid IBAN |
| Vehicle registration | `TEST01` | None reserved |
| Date of birth | Any date; prefer `1970-01-01` or `1990-01-01` | Identifying only in combination with real values |

When a form validator rejects a pattern, the user names the sandbox whose test values apply
(Selection Order 2). Never relax to a check-digit-valid invented value.

### Names

- **People:** prefer a visible pattern — `Test User 001`, `A Citizen` (Australia Post's addressing
  guide uses the `Citizen` placeholder). Realistic names are acceptable only as common given and
  family names, never a public figure, colleague, customer or anyone known to the session, and
  always paired with reserved contact values.
- **Businesses:** a name containing `Example`, `Sample` or `Test` (`Example Trading Co`), with an
  `example.com` domain and a Section B ABN. Never a real business name or ABN.

### Addresses

- Use `<number> Example Street` (or `Sample Road`) with a real suburb, state and postcode. The
  street must be visibly fictional; the suburb and postcode may be real so formats validate.
- Never sample from Australia Post PAF, AMAS or G-NAF data — those are real, licensed addresses.
- Never use a real named building, school or landmark.
- Avoid `GPO Box 123, SYDNEY NSW 2000` from Australia Post's guide — whether it is a live box is
  unknown.

---

## Faker Overrides

Faker libraries generate plausible values, not reserved ones. Override them for every field above.

| Library | Field | Default behaviour | Action |
|---------|-------|-------------------|--------|
| Python Faker `en_AU` | Phone | Fully random `0[2378] #### ####`, `04## ### ###` — can be live | Replace with Section A values |
| Python Faker | Email | `email()` and `safe_email()` use `example.*` | Safe; never use `free_email()` |
| faker-js `en_AU` | Phone | Fully random `(0X) #### ####`, `04## ### ###` — can be live | Replace with Section A values |
| faker-js | Email | `internet.email()` uses real free-mail providers | Use `internet.exampleEmail()` |
| Any | Card, ID numbers | May be check-valid | Replace with Section A cards or Section B patterns |

Seed the generator so the same input gives the same data.

---

## Failure Modes

| Condition | Behaviour |
|-----------|-----------|
| A field type is not in this file | Stop and ask. Do not invent a value |
| A validator rejects a Section B pattern | Ask which sandbox applies; never substitute a check-valid invented value |
| A non-Australian locale is needed | Use Section A for that country; if absent or unverified, say so and ask |
| A test must actually deliver a call, SMS, email or payment | Reserved values will not deliver. Use the provider's sandbox |
| This file is more than 12 months past its verification date | Re-check the sources before relying on it |

## Never

- Never invent an identity, contact or financial value.
- Never ship a faker library's default phone, card or identifier output.
- Never treat a value from official documentation as fictional without checking it.
- Never use a check-digit-valid TFN, ABN, ACN, Medicare number, card number or IBAN unless a
  processor or agency publishes it as a test value for reuse.
- Never sample real address, business or person data, including from public registers.
- Never use the name or details of anyone known to the session — the user, colleagues, customers.
