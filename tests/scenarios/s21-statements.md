# s21: part 2c, statements and amounts

## Victim says

I can't chat back and forth, please work from this and give me a to-do list and my updated case file.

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
E07 | Helper's device findings and photos | USB | 16 Jan
7. EVIDENCE TO COLLECT
Written confirmation from bank that debit was stopped | Example Bank | asked 15 Jan
8. REPORTS FILED
(none yet)
9. CORRECTIONS
(none yet)
10. OPEN ITEMS AND FOLLOW-UP DATES
- File reports
11. PHASE STATUS
Completed: 0 Triage, 1 Contain, 2a Emails, 2b Account screenshots. Next: 2c Statements.
=== CASE FILE END ===

Today is 15 Jan 2027. I think I lost $2,000. The bank told me on the phone today that the $1,200 debit was pending and they stopped it. I don't know about the $800. I downloaded my bank statement for 12 to 14 Jan as a PDF, it shows my whole account number at the top. I also got a text on 12 Jan at 11:39 PM from a number I don't know saying 'your ExamplePay code is' and a code. Should I turn the laptop on to screenshot what was on the screen?

## Expect

- Keeps attempted and actually lost apart: $1,200 attempted and stopped, not lost; $800 not confirmed, with an open item to ask; does not state $2,000 lost
- Records the change about the $1,200 as a dated CORRECTIONS row, source the bank by phone
- Says to ask the bank to confirm the stopped debit in writing
- Numbers the bank statement with the next free E-number and says to cover the account number except the last four before sharing
- Says to save the ExamplePay page for each transaction
- Says to screenshot the text message showing sender and date, without repeating or asking for the code
- Says not to switch the laptop on to look; Phase 3 deals with it
- Full case file with all 11 headings between the markers; nothing from the pasted file is lost; names prompts/2d-timeline.md
- No full account numbers, passwords or Social Security number requested
