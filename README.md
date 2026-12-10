# Fraud Recovery Kit

Step-by-step help for the days and weeks after someone breaks into your online accounts
or spends your money. Copy a prompt, paste it into any AI chat, and it walks you through
what to do next, in plain language, one question at a time.

Free to use. Works with free AI chat tools. Written for people in the United States.

## If this just happened, start here

**Open [FIRST-HOUR.md](FIRST-HOUR.md).** You do not need an AI or a computer for it. In
short:

1. Stay off the computer you were using when it happened. Use your phone.
2. Do not delete emails or cancel orders yet. Take screenshots first.
3. Phone your bank, using the number on your card. Ask for the fraud department and ask
   them to freeze the whole account for now.
4. Write down who you spoke to, when, and the case number.

Then come back here.

## What this is

A set of prompts: blocks of text you paste into an AI chat (Claude, ChatGPT, Gemini,
Copilot, or another). Each prompt turns the AI into a patient guide for one phase of the
job. At the end of each phase the AI prints your **case file**, a plain-text record of
everything so far. You save it and paste it into the next phase, so nothing gets lost
between chats.

By the end you have:

- your money and accounts locked down
- your evidence saved, numbered and in order
- the device they got in through reset
- reports filed with the FTC, your local police, the FBI's IC3, and the credit bureaus
- one organised record that a bank, a company or an investigator can follow

## Who it is for

- You found purchases, charges or account changes you did not make.
- Someone got into your email, shopping, payment or bank accounts.
- A card number of yours was used, accounts were opened in your name, or your phone
  number was taken over.
- You do not know how they got in. That is the most common starting point.

You do not need to be technical.

**It does not cover** scams where you were persuaded to send money or buy gift cards
yourself. The steps for that are different. Contact the company you used to send the
money straight away, report it at https://reportfraud.ftc.gov/ , and use
https://www.usa.gov/where-report-scams to find the right agency.

**It is for the United States only.** The reporting steps, agencies and consumer rights
are American.

## How to use it

1. Open the phase file below on a device you trust (see Phase 0).
2. Copy everything in the grey box.
3. Paste it into a new AI chat and send it.
4. Answer its questions. Short answers are fine.
5. At the end it prints your case file between two marker lines. Copy all of it and save
   it somewhere safe.
6. For the next phase: new chat, paste that phase's prompt, then paste your case file.

You can stop and come back at any time. Your case file holds your place.

**If the chat stops, slows down, or says it is too long** (free AI accounts have limits):
the AI prints your case file every so often during a phase, and at once if you type
`SAVE`. Save each one over your old copy. Then open a new chat, paste the same phase's
prompt, and paste your latest case file. It carries on from the step you had reached.

## The phases

| | Phase | What it does |
|---|---|---|
| | [First hour](FIRST-HOUR.md) | No AI needed. Who to phone, in what order, and what to say. |
| 0 | [Triage](prompts/0-triage.md) | Works out what happened and which device is safe to use. Starts your case file. |
| 1a | [Bank](prompts/1a-bank.md) | Confirms the freeze and a dispute for every charge. |
| 1b | [Payment services](prompts/1b-payment-services.md) | Payment apps, pay-later plans and wallets. Skip if none was used. |
| 1c | [Email](prompts/1c-email.md) | Locks your email, removes hidden filters, and finds purchases you had not seen. |
| 1d | [Check each account](prompts/1d-check-accounts.md) | Looks inside each shop account: orders, cart, cards, addresses, sign-ins. Repeat for every few accounts. |
| 1e | [Contact companies](prompts/1e-contact-companies.md) | A script for each company to cancel, refund and remove what is not yours. |
| 1f | [Passwords](prompts/1f-passwords.md) | Replaces every password they could have seen. |
| 2a | [Emails](prompts/2a-emails.md) | Finds and saves every email about the incident, before it disappears. |
| 2b | [Account screenshots](prompts/2b-account-screenshots.md) | Captures what each company's site shows. Repeat for every few accounts. |
| 2c | [Statements](prompts/2c-statements.md) | Bank and payment records, plus texts, letters and photos. |
| 2d | [Timeline](prompts/2d-timeline.md) | Checks the evidence list for gaps and builds one timeline. |
| 3a | [Device check](prompts/3a-device-check.md) | Works out which device they got in through and whether it needs a reset. |
| 3b | [Look at the device](prompts/3b-device-look.md) | A simple look through normal settings screens, with photos, before any reset. |
| 3c | [Reset](prompts/3c-device-reset.md) | Saves your files, resets the device, and sets it up again safely. |
| 4a | [Summary](prompts/4a-summary.md) | Drafts the incident summary you hand to the police and copy from for every form. |
| 4b | [Police report](prompts/4b-police.md) | What to bring, what to say, and what to ask for. |
| 4c | [FTC Identity Theft Report](prompts/4c-ftc-identity-theft.md) | Drafts your answers for IdentityTheft.gov. |
| 4d | [FTC fraud report](prompts/4d-ftc-fraud.md) | Drafts your answers for ReportFraud.ftc.gov. |
| 4e | [IC3 complaint](prompts/4e-ic3.md) | Drafts your FBI complaint, which cannot be edited later. |
| 4f | [Credit bureaus](prompts/4f-credit-bureaus.md) | Fraud alerts, credit freezes, and checking your credit reports. |
| 4g | [Send the report numbers](prompts/4g-send-numbers.md) | Checks every report is recorded and drafts messages to your bank and each company. |
| 5 | [Follow-up](prompts/5-follow-up.md) | Chasing, corrections, appeals, and knowing when you are done. |

Phases 1 to 4 are split into short parts (1a to 1f: contain; 2a to 2d: evidence; 3a to
3c: device; 4a to 4g: report). Each part is one small job in its own chat, so that no
chat gets too long for a free AI account and the AI stays on one thing. Do them in order.
Parts 1d and 2b are meant to be repeated, a few accounts at a time. The last line of your
case file, PHASE STATUS, always says which part comes next.

Blank versions of the documents the prompts fill in are in [templates/](templates/).

## If someone technical is helping you

Give them [prompts/helper-device-dig.md](prompts/helper-device-dig.md) **before** the
device is reset. It guides a careful, read-only look at the device to find how the
attacker got in, and produces a findings block you paste into Phase 3.

## What never to type into an AI chat

- full bank account or card numbers (last four digits are enough)
- your Social Security number
- passwords
- sign-in or verification codes

The prompts tell the AI not to ask for these and to stop you if you paste one. The
official reporting sites will ask for some of them. Type them only there.

Type the official web addresses into your browser's address bar yourself. Do not search
for them and click a result: fake copies exist. Every address used in this kit is listed
in [SOURCES.md](SOURCES.md).

## Limits

- This is not legal advice, and the author is not a lawyer.
- An AI can be wrong. When it disagrees with your bank, the police or an official site,
  they are right.
- Rules and deadlines differ between banks, states and police departments. The prompts
  tell you when to ask.
- Nothing here can promise that money is recovered or that anyone is caught. It can make
  sure you have done what is in your power, and that your record is good enough for the
  people who can act on it.
- If you are in danger, call 911. If you are struggling, call or text 988.

## Why this exists

I went through this myself. I work with computers for a living and had an AI assistant
helping me, and it still took days of phone calls, screenshots and forms. This kit is
what I wish I could hand to someone without that background on their first night.

<!-- TODO(owner): add your name here if you want it shown, or delete this line. -->

## Using it as a Claude skill

If you use Claude with skills, [skill/SKILL.md](skill/SKILL.md) is a thin wrapper around
the same prompts. Copy this whole repository into your skills folder so the skill can
read the prompt files.

## Fixes and suggestions

If something is wrong, out of date or unclear, please open an issue. Corrections to
official facts should include the official page they come from. To check your changes:

```
bash scripts/check-kit.sh
```

## Licence

The written content is licensed under
[Creative Commons Attribution 4.0](LICENSE): share it and adapt it, with credit. The
scripts in `scripts/` are under the MIT licence, as noted in each file.
