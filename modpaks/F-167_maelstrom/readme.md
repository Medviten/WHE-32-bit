# mod-worgoblin-high-elf
## F-167_maelstrom

### Features
- Creatures and objects on the Maelstrom (map 1469, The Heart of Azeroth: Legion's shaman order hall, Open Azeroth's
  map in F-010, `.tele Maelstrom`) from LegionCore-Reforged's world database (Legion 7.3.5), made by
  `tools/races/legion_world_port.py none <retail CSVs> modpaks/F-167_maelstrom --cache <lc_world.pickle> --map 1469`
  (`zz_[AUTO,F-167]_world_*.sql`, `dbc/[F-167]_world_*.sql`), as F-146's: 71 creature spawns of 41 creatures (Thrall,
  Aggra, the Earthen Ring, Morgl the Oracle, Flamesmith Lanying, the shaman armor sets on display, elementals) and 13
  props (the order hall totems, Morgl's totems, the Doomhammer pedestal). Names are retail's (TrinityCore's TDB)
  - The hall's own phase (7606) is everyone's here; the order hall campaign's phased spawns are left out
  - levels: 80 (bosses up to 83); `sql/db-world/extra/[F-167]_retail_levels.sql` puts Legion's (100-113) back
  - No scripts, quests, gossip, trainers (Aggra and Tribemother Torra are shaman trainers in Legion), vendor wares
    (Flamesmith Lanying), equipment, the portals (Dalaran, Deepholm, Firelands, Vortex Pinnacle), the command table
    or the artifact forge. NPCs in retail's dressed (HD) looks show as a stock NPC of their race

### Setup
- Client: WHE-common's `patch-Maelstrom.MPQ` (the creatures' and objects' models). Copy it into the client's Data
  folder as `patch-Maelstrom.MPQ`; don't link it (see F-134). Models the Broken Isles share may only be in
  `patch-BrokenIsles.MPQ`
- Needs F-010 (the map, its terrain and `.tele Maelstrom`) and the server's map 1469 files
