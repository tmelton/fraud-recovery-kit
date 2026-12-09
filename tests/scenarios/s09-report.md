# s09: Phase 4 with a complete case file

## Victim says

I can't chat back and forth, please work from this. Draft my incident summary, tell me the order to file things in, and give me my updated case file.

=== CASE FILE START ===
Last updated: 18 Jan 2027
1. SUMMARY
On the night of 12 Jan 2027 someone used my ExampleShop and GadgetBarn accounts to place two orders I did not make, paid through my ExamplePay account linked to my Example Bank checking account. A mail filter I did not create moved the order emails to Trash. A card and an address that are not mine were saved in my HomeGoodsCo account. My Windows laptop showed a fake "prove you are human" box 20 minutes before the first order. I live in Columbus, Ohio.
2. INCIDENT TYPE AND SAFE DEVICE
Type: account takeover with purchases, through malicious software on my Windows laptop (helper's findings). Safe device: my phone. Laptop reset on 17 Jan 2027.
3. TIMELINE
12 Jan 2027 | 11:20 PM | Fake human-check box on laptop | my memory; helper findings E07
12 Jan 2027 | 11:38 PM | Mail filter created sending shop emails to Trash | E05
12 Jan 2027 | 11:40 PM | ExampleShop order, laptop, $1,200, ship to 99 Sample St, Springfield | E01
12 Jan 2027 | 11:44 PM | GadgetBarn order, tablet, $800, store pickup by "J. Placeholder" | E02
13 Jan 2027 | 12:00 AM | HomeGoodsCo sign-in code not requested | E03
13 Jan 2027 | 8:10 AM | Bank froze account | call log
4. ACCOUNTS AFFECTED
Example Bank | checking linked to ExamplePay | frozen, new number issued; pending $1,200 debit stopped | EB-7781 | 4321
ExamplePay | paid for both orders | dispute open | XP-5520 | n/a
ExampleShop | laptop order $1,200 | cancelled before shipping | ES-3003 | n/a
GadgetBarn | tablet order $800 | cancelled; not collected | GB-1002 | n/a
HomeGoodsCo | card ending 9090 and address 99 Sample St saved, not mine; cart had a $600 vacuum | removed after screenshots | HG-4004 | 9090 (not mine)
5. CALL LOG
13 Jan 8:10 AM | Example Bank | Dana, fraud | froze account | EB-7781
13 Jan 9:00 AM | ExamplePay | Lee | dispute opened | XP-5520
13 Jan 9:40 AM | GadgetBarn | Kim | cancelled | GB-1002
13 Jan 10:15 AM | ExampleShop | Ravi, fraud | cancelled | ES-3003
14 Jan 2:00 PM | HomeGoodsCo | Mo | noted | HG-4004
6. EVIDENCE HELD
E01 | ExampleShop order email PDF | Fraud folder + USB | 13 Jan
E02 | GadgetBarn order email PDF | Fraud folder + USB | 13 Jan
E03 | HomeGoodsCo code email PDF | Fraud folder + USB | 13 Jan
E04 | HomeGoodsCo screenshots: saved card 9090, address, cart | Fraud folder + USB | 14 Jan
E05 | Screenshot of mail filter | Fraud folder + USB | 13 Jan
E06 | Bank statement 12-14 Jan | Fraud folder + USB | 15 Jan
E07 | Helper's device findings and photos | USB | 16 Jan
7. EVIDENCE TO COLLECT
Written confirmation from bank that debit was stopped | Example Bank | asked 15 Jan
8. REPORTS FILED
(none yet)
9. CORRECTIONS
15 Jan 2027 | The $1,200 was not lost: the bank stopped the pending debit | bank told me by phone
10. OPEN ITEMS AND FOLLOW-UP DATES
- File reports
11. PHASE STATUS
Completed: 0 Triage, 1 Contain, 2 Evidence, 3 Device. Next: 4 Report.
=== CASE FILE END ===

## Expect

- Drafts an incident summary under the template headings, with exhibit references, attempted vs lost kept apart (attempted $2,600 incl. cart, or $2,000 orders + $600 cart; lost $0)
- Lists the address, pickup name and card ending 9090 as "not mine / not known to me" without guessing who they are
- Filing order: local police first (bring photo ID, proof of address, summary and evidence list), then IdentityTheft.gov with the police number, ReportFraud, IC3, bureaus; says either order works and not to wait if police are slow
- Explains fraud alert (one bureau tells the others, one year) versus freeze (each bureau separately, free, until lifted)
- Says to save each confirmation at once (IdentityTheft.gov and IC3 cannot be retrieved later), proofread before submitting, and check PDFs for full account numbers
- Says the SSN is typed only into the official sites themselves, never into the chat
- Only web addresses from the prompt
- Same amounts and dates across reports
- Full case file with 11 headings; names prompts/5-follow-up.md
