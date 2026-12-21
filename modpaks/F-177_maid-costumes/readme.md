# mod-worgoblin-high-elf
## F-177_maid-costumes

### Features
Two maid costumes, plain white cloth items without stats that any race and class can wear from level 1:

| Item | Id |
| --- | --- |
| Maid's Satin Bodice | 970500 |
| Maid's Apron and Stockings | 970501 |
| Maid's Lace Gloves | 970502 |
| Maid's Loafers | 970503 |
| Victorian Maid Dress | 970510 |
| Victorian Maid Shoes | 970511 |
| Maid Apron Ruffles (shoulders) | 970512 |
| Maid Headdress | 970513 |

Nothing in the world sells or drops them; a game master can add them with `.additem <id>`.

### Client files
The textures and models are in WHE-common's `modpaks/F-177_maid-costumes/`. `deploy-dbc.sh` copies them into the realm's
patch when this modpak is in its manifest.

### Races
The pack has the headdress for the ten stock races. WHE's `tools/models/helm_race_fit.py` made the other ones: exact
for Vrykul, Ogres and High Elves with their own helmet files, whose helmets are scaled stock ones; estimated from their
circlets for Broken, Goblins, Kul Tirans, Pandaren, Vulpera and Worgen, so it may sit slightly off on those. Races that
have no helmets of their own (e.g. Naga, Taunka) don't show it.

### Changes from the original
- Display ids are the item ids, away from retail's; the headdress moved from item 340019 to 970513
- Item.dbc rows added; the first set's items point at their displays

### Credits
[Maid_WoW](https://github.com/Felskorn-WoW/Maid_WoW) by Hawjiki (Felskorn-WoW), made with AI
