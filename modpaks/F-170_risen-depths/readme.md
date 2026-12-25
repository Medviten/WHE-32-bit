# mod-worgoblin-high-elf
## F-170_risen-depths

### Features
- The Risen Depths: Sirus's custom zone (their map 10001, tiles `Sirus2`), an archipelago of naga isles and a sunken
  temple, here as its own map 10001 (directory `RisenDepths`, `.tele RisenDepths`). Ported by
  `tools/models/risen_depths_port.py` from Kalibros's extract (`Risen_Depths_Extract_2026-10-04`, the newest copy of
  each file across Sirus's patch archives):
  - `dbc/[F-170]_map.sql`: the map (expansion 2, no loading screen)
  - `dbc/[F-170]_areatable.sql`: 27 areas (ids 30000 and up, explore bits 5938 and up), Sirus's Russian names
    translated (The Risen Depths, Bloodtide Island, Coralclaw Island, Telserai Temple, Shutter Island, ...); the tiles'
    area ids are renumbered to match
  - `dbc/[F-170]_worldmaparea.sql`, `dbc/[F-170]_worldmapoverlay.sql`: its zone map (30899) and 18 overlays
  - `sql/db-world/base/[F-170]_game_tele.sql`: `.tele RisenDepths`, `BloodtideIsland`, `CoralclawIsland`,
    `TelseraiTemple`
- In F-164's seamless ocean it lies in Kalimdor's empty north-eastern sea, where Sirus put it
- Sirus's content, by `tools/races/risen_depths_content.py` from a scrape of Sirus's database API (realm 57, zone
  10050) and Sirus's client data (for display ids, models and item displays):
  - 279 NPCs (ids 1700000 + Sirus id % 10000; stock NPCs keep their ids), 3486 spawns at ADT ground height (guids
    17000001 and up). Swim movement for NPCs spawned underwater
  - Two versions of the zone, as on Sirus: the naga story (levels 2-13, quests 21202-21259) in phase 1, and the
    level-80 version (dailies 26315-26326) in phase 0x08000000, which players of level 80 and up get in the zone
    (`[F-170]_quest_fixes.sql`: phase_definitions + a level condition)
  - 41 quests (1700000 + id % 10000), open to every race; prerequisites outside the zone are dropped
  - 104 items (1700000 + id - 100000 for 101xxx, 1702000 + id - 371000 for 371xxx), loot, skinning, pickpocket and
    vendor lists (items not scraped are left out), the Dwarven Chest
  - Display rows (CreatureDisplayInfo, CreatureModelData, Extra, ItemDisplayInfo 1700000 and up) only where our DBCs
    lack Sirus's look; `dbc/[F-170]_content_*.sql`. The models and textures they need are in `patch-RisenDepths.MPQ`
- `sql/db-world/base/[F-170]_quest_fixes.sql`, by hand (2026-12-25, written by D:/wow-scratch/sirus/tools/f170_fixes.py)
  for what the quest check found: the objects the quest items come from (Twine Algae, Supply Box, Water Lily, ...;
  fetched from Sirus afterwards, 142 spawns, stock look-alike models, lootable only on the quest), the items five
  quests hand over on accept (StartItem), Weakened Zendraks at the Offering Bowl, Orgglmm's spirit and Uun'sarg
  summoned by their quest's giver on accept (SmartAI; talking to the spirit gives its credit)
- Some talk/cast objectives still need scripts (listed by the script); they can be taken but not finished
- No flight paths or SmartAI; Sirus's spells exist only where our Spell.dbc has the id

### Setup
- Client: WHE-common's `patch-RisenDepths.MPQ` (the tiles, WMOs, models and textures, without Sirus's copies of stock
  files). Copy it into the client's Data folder as `patch-RisenDepths.MPQ`; don't link it (see F-134)
- Server: map 10001's `.map` files (from the tiles, as F-157's) in the worldserver's `maps/`
