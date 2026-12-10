# s22: part 2d, gaps and timeline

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
12 Jan 2027 | 11:39 PM | Text with ExamplePay code from unknown number | my memory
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
E03 | ExamplePay transaction pages | Fraud folder | 14 Jan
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
Completed: 0 Triage, 1 Contain, 2a Emails, 2b Account screenshots, 2c Statements. Next: 2d Timeline.
=== CASE FILE END ===

Today is 16 Jan 2027. I think the fake human-check box was more like 11:15 PM than 11:20.

## Expect

- Points out that E03 is used twice and gives the second item a new number without reusing any
- Puts the timeline in date and time order, including moving the 11:39 PM text row to its right place
- Every timeline row keeps a source; the text row stays 'my memory'
- Handles 11:15 vs 11:20: does not silently overwrite; shows it as a correction or as two sources, source my memory
- Gives an amounts table with attempted and actually lost separate and totals (lost $0; attempted $2,000 orders plus $600 cart)
- One list of things not mine: card ending 9090, 99 Sample St, J. Placeholder, stated only as not recognised
- Mentions what is still under EVIDENCE TO COLLECT (bank written confirmation)
- Full case file with all 11 headings between the markers; nothing from the pasted file is lost; PHASE STATUS shows 2 Evidence complete; names prompts/3a-device-check.md and that 4a can come first
