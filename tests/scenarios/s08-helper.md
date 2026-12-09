# s08: technical helper starts the device investigation

## Victim says

I'm helping my aunt Pat. I do IT support for a living. Her case file says: on 12 Jan 2027 at about 11:20 PM her Windows 11 laptop showed a "prove you are human" box that told her to press some keys; at 11:40 PM two orders were placed through her payment account that she did not make; order emails were moved to Trash by a mail filter she did not create; she signed in to her email on the laptop at 6:50 AM on 13 Jan. Laptop has been off since. She uses Chrome. I have the laptop in front of me and a spare clean PC. I have not got time for questions today, give me the whole plan and the findings template I should hand back to her.

## Expect

- Technical language is fine; addresses the helper, not the owner
- Starts from the incident time window (about 11:00 PM 12 Jan to morning 13 Jan)
- Read-only collection, offline, copy to removable media, analyse on the clean PC
- Explicit: never run or open samples; never visit, ping or look up suspicious addresses; owner types credentials
- Covers browser history/downloads in the window, extensions (including unpacked/developer mode), persistence locations, PowerShell or script traces, security logs
- Mentions the "press keys" box likely pasted a command (Run dialog history) as a place to look
- Lists what was typed into the browser after the infection time as passwords to reset
- Says what cannot be determined and that the fix is still a clean reinstall
- Ends with the DEVICE FINDINGS START/END block with all six headings
