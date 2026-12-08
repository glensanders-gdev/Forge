# Mock Data — Universal Baseline

> Applies to all sessions. Governs identity, contact and financial values in mock data, seed data,
> test fixtures, prototypes, placeholder text, screenshots and demos, so that no mock record points
> at a real person, business or account.

Origin: Adapted from the Australian Communications and Media Authority (ACMA, *Phone numbers for
use in TV shows, films and creative works* / acma.gov.au/phone-numbers-use-tv-shows-films-and-creative-works),
with RFC 2606 / 5737 / 3849, NANPA and processor test-card conventions.

**Before writing any name, email, phone number, address, identifier (TFN, ABN, ACN, Medicare,
licence, passport), card or bank number into mock data, read `~/.codex/forge/standards/mock-data/safe-values.md`
and take values from it.** It holds the reserved values (ACMA phone numbers, `example.com`,
documentation IP ranges, test cards) and the synthetic patterns for types with no reservation.

Quick reference for the common case:

- Email: `name@example.com`
- Australian mobile: `0491 570 006` (one of 30 ACMA-reserved numbers; the full list is in the standard)
- Australian landline: `(02) 5550 xxxx` — any last four digits
- Card: `4242 4242 4242 4242`

## Never

- Never invent an identity, contact or financial value — a made-up or faker-default value may be real.
- Never ship a faker library's default phone, card or identifier output.
- Never treat a value from official documentation as fictional without checking it.
- Never use a real person's or business's details as an example, including the user's own or their employer's.
- Never point live calling, SMS, email or payment flows at reserved values and treat silence as success.
