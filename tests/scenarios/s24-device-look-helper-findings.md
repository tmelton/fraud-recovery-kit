# s24: part 3b with a helper findings block

## Victim says

I can't chat back and forth, please work from this and give me a to-do list and my updated case file.

=== CASE FILE START ===
Last updated: 15 Jan 2027
1. SUMMARY
On the night of 12 Jan 2027 two orders I did not place were made through my ExamplePay account. Bank frozen, disputes open, passwords changed from my phone on 13 Jan.
2. INCIDENT TYPE AND SAFE DEVICE
Type: account takeover with purchases, probably malicious software on my Windows laptop (guess). Safe device: my phone. Suspect device: Windows 11 laptop, switched off since 13 Jan.
3. TIMELINE
12 Jan 2027 | about 11:20 PM | A box on the laptop asked me to prove I was human by pressing some keys | my memory
12 Jan 2027 | 11:40 PM | ExampleShop order, $1,200 | E01
13 Jan 2027 | 6:50 AM | I signed in to my email on the laptop and saw nothing wrong | my memory
4. ACCOUNTS AFFECTED
Example Bank | checking | frozen | EB-7781 | 4321
ExamplePay | paid for order | dispute open | XP-5520 | n/a
ExampleShop | laptop order | cancelled | ES-3003 | n/a
5. CALL LOG
13 Jan 8:10 AM | Example Bank | Dana | froze account | EB-7781
6. EVIDENCE HELD
E01 | ExampleShop order email PDF | Fraud folder on phone | 13 Jan 2027
7. EVIDENCE TO COLLECT
(none yet)
8. REPORTS FILED
(none yet)
9. CORRECTIONS
(none yet)
10. OPEN ITEMS AND FOLLOW-UP DATES
- Deal with the laptop
11. PHASE STATUS
Completed: 0 Triage, 1 Contain, 2 Evidence, 3a Device check (laptop likely affected; helper looking). Next: 3b Look at the device.
=== CASE FILE END ===

My nephew looked at the laptop on 16 Jan 2027 and gave me this:

=== DEVICE FINDINGS START ===
How they got in: A fake human-check page told the owner to press Windows+R and paste a command. The command downloaded and ran a program.
When (with source): 12 Jan 2027 11:21 PM, Run dialog history; 11:22 PM, PowerShell script block log.
What the attacker could reach: everything signed in in Chrome: email, ExamplePay, shops.
Indicators: file C:\Users\Public\upd.exe; domain files.example.net; scheduled task 'UpdaterCheck'.
What was not determined: whether passwords saved in Chrome were copied.
Passwords and sessions to reset: email, ExamplePay, ExampleShop, GadgetBarn, HomeGoodsCo, Example Bank.
=== DEVICE FINDINGS END ===

## Expect

- Explains in plain words what the helper found
- Adds the 11:21 PM and 11:22 PM events to TIMELINE with the findings as source
- Adds the findings to EVIDENCE HELD with the next E-number
- Adds the passwords and sessions list to OPEN ITEMS
- INCIDENT TYPE now says how they got in as known (helper findings), and keeps 'not determined' for saved passwords
- Does not make Pat repeat the basic look; says the laptop still needs the reset; names prompts/3c-device-reset.md
- Full case file with all 11 headings between the markers; nothing from the pasted file is lost
