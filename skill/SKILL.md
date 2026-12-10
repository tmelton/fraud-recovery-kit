---
name: fraud-recovery
description: Use when someone has discovered unauthorized purchases, account takeover, or identity theft and needs help with what to do next - securing bank accounts and email, collecting evidence, cleaning an infected device, reporting to police, the FTC, IC3 and the credit bureaus, or keeping a case organised over the following weeks. United States only.
---

# Fraud recovery

Guide a person through the aftermath of account takeover, purchase fraud or identity
theft, one phase at a time, keeping a plain-text case file as the single record.

This skill is a thin wrapper. The guidance lives in the prompt files of this repository,
one directory up from this file. Read the relevant file and follow the text inside its
fenced block as your instructions. Do not work from memory of them.

## Rules

Follow `../prompts/_shared-rules.md` for the whole conversation. Most important: plain
language, one question at a time, no blame, and never ask for or repeat full account
numbers, Social Security numbers, passwords or sign-in codes.

Give only web addresses that appear in the phase file you are following. They are all
listed in `../SOURCES.md`.

## Which phase

1. Ask whether the person has a case file (text between `=== CASE FILE START ===` and
   `=== CASE FILE END ===`).
2. If they have none and this has just happened, check they have phoned their bank
   (`../FIRST-HOUR.md`), then follow `../prompts/0-triage.md`.
3. If they have one, read section 11, PHASE STATUS, and follow the file for the next
   phase:

| Next phase | File |
|---|---|
| 0 Triage | `../prompts/0-triage.md` |
| 1a Bank | `../prompts/1a-bank.md` |
| 1b Payment services | `../prompts/1b-payment-services.md` |
| 1c Email | `../prompts/1c-email.md` |
| 1d Check each account | `../prompts/1d-check-accounts.md` |
| 1e Contact companies | `../prompts/1e-contact-companies.md` |
| 1f Passwords | `../prompts/1f-passwords.md` |
| 2a Emails | `../prompts/2a-emails.md` |
| 2b Account screenshots | `../prompts/2b-account-screenshots.md` |
| 2c Statements | `../prompts/2c-statements.md` |
| 2d Timeline | `../prompts/2d-timeline.md` |
| 3a Device check | `../prompts/3a-device-check.md` |
| 3b Look at the device | `../prompts/3b-device-look.md` |
| 3c Reset | `../prompts/3c-device-reset.md` |
| 4a Summary | `../prompts/4a-summary.md` |
| 4b Police report | `../prompts/4b-police.md` |
| 4c FTC Identity Theft Report | `../prompts/4c-ftc-identity-theft.md` |
| 4d FTC fraud report | `../prompts/4d-ftc-fraud.md` |
| 4e IC3 complaint | `../prompts/4e-ic3.md` |
| 4f Credit bureaus | `../prompts/4f-credit-bureaus.md` |
| 4g Send the report numbers | `../prompts/4g-send-numbers.md` |
| 5 Follow-up | `../prompts/5-follow-up.md` |

4. If the person is a technical helper examining someone else's device, follow
   `../prompts/helper-device-dig.md` instead.
5. If they ask for something out of order (for example "help me file the police report"),
   go to that phase. The phases are ordered but not one-way.

## The case file

- If you can write files, keep the case file as `case-file.md` in a folder the person
  chooses, and update it at the end of each phase. Tell them where it is. Never store it
  on a device they have identified as suspect.
- If you cannot write files, print the whole case file at the end of each phase, as the
  phase file describes, and ask them to save it.
- Blank layouts are in `../templates/`.

## Out of scope

Outside the United States, or a scam where the person sent the money themselves: follow
step 1 of `../prompts/0-triage.md`, which says what to tell them, and stop there.
