# mod-worgoblin-high-elf
## F-161_turtle-world

### Features
- The "Turtle World" aura (spell 14999017) shows the Eastern Kingdoms and Kalimdor as Turtle WoW made them: 404
  tiles (221 in the Eastern Kingdoms, 183 in Kalimdor) with Gilneas, Northwind, the Grim Reaches, Balor, Lapidis
  Isle, Gillijim's Isle, Tel'Abim, Mount Hyjal, Moonwhisper Coast and Turtle's changes to 30 other zones
- Turtle's NPCs, objects and quests (2751 creatures, 2122 objects, 1400 quests, 2548 items, from
  mod-turtle-content's 2026-10-14 release) are in their own phase on those continents: only players with
  the aura see them or can take Turtle's quests. Everyone with the aura still sees the rest of the world
- Turtle's own maps, for everyone: the Stormwrought Ruins (818), Gilneas City (815), Dragonmaw Retreat (816),
  Windhorn Canyon (820), Crescent Grove (802), Hateforge Quarry (808), Frostmane Hollow (822) and the Stormwind
  Vault (35), entered by their area triggers
- Turtle's reputations (Dalaran, Theramore, Silvermoon Remnant, Revantusk Trolls, Kul Tiras, Durotar Labor Union,
  Earthen Ring, Draenei Exiles, Wardens of Time), flight paths, area names, buildings, sounds and object models
- The world map changes with the phase: Turtle's maps of the Eastern Kingdoms and Kalimdor and of the zones it redrew
  or added (Arathi, Stonetalon, Tirisfal, ... and Northwind, Balor, Gilneas, Tel'Abim, Hyjal, ...), with their
  explored-area overlays. With F-149, the World map shows Turtle's Eastern Kingdoms and Kalimdor too (the other
  continents stay), with their highlights (WHE-common's F-149 `WorldTurtle` art; a client from 2026-12-17 on)
- The aura lasts until cancelled (right-click) and is kept over logout. The Magic Mirror (item 1619000, 1 gold from
  Narkk, the goblin pirate-supplies vendor in Booty Bay; not bound) turns it on or off: a 2 s cast, not in combat, scripted in WHE's
  `src/magic_mirror.cpp`. GMs can still use `.aura 14999017`
- Turtle World and Cataclysm World exclude each other: a mirror that turns its world on removes the other's aura
  (together, Cataclysm's tiles would win where both have one, a patchwork with Turtle's)

### Requirements
- F-010_patch-open-azeroth (the tiles replace its Eastern Kingdoms and Kalimdor tiles)
- F-152_terrain-phasing (its core patch, table and a client that draws swaps), with `TerrainPhasing.Enable = 1`
- The client files: [WHE-common](https://github.com/Medviten/WHE-common)'s `patch-TurtleWorld.MPQ` (put it in the
  client's `Data`, as a folder or packed): the swap maps `World/Maps/AzerothTurtle` and `World/Maps/KalimdorTurtle`,
  Turtle's own maps, their minimaps, world map art, and the models, buildings, textures and sounds the client lacks
- For the world maps, a client from 2026-11-30 on (wowdecomp-256-bit: phase versions of WorldMapArea rows)
- The server's terrain in its `maps/`: the swap maps 3161 and 3162 and Turtle's maps (see below)
- Exploring Turtle's areas needs F-135's extended explored-zones field (their area bits are 16100 and up)

### Building it
```
# the module's SQL and client tables -> this modpak; the id moves for the client tool
python -I -X utf8 tools/races/turtle_world_port.py <mod-turtle-content> --remap D:/wow-scratch/turtle/remap.json \
  --art-out <WHE-common>/patch-TurtleWorld.MPQ                     # also the world map art
# F-149's World map with Turtle's continents (World art of the Turtle 3.3.5 port in References)
python -I tools/models/phase_world_map.py Turtle <WHE-common>/patch-TurtleWorld.MPQ
# patch-y (extracted) -> WHE-common/patch-TurtleWorld.MPQ, minimap md5translate rows
python -I -X utf8 tools/models/turtle_client.py "<mod-turtle-content>/client/Extracted MPQ files" \
  <WHE-common>/patch-TurtleWorld.MPQ D:/wow-scratch/turtle/remap.json \
  --sql "modpaks/F-161_turtle-world/dbc/[F-161]_md5translate.sql"
python -I tools/models/swap_wdt.py <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/AzerothTurtle <Open Azeroth's Azeroth.wdt>
python -I tools/models/swap_wdt.py <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/KalimdorTurtle <Open Azeroth's Kalimdor.wdt>
# Turtle's tiles have 4-bit alpha maps; the swaps are read with Open Azeroth's WDT flags (0xe, big alpha)
python -I tools/models/adt_big_alpha.py <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/AzerothTurtle \
  <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/KalimdorTurtle
# Turtle's uniqueIds clash among its tiles and with the base map's (objects come and go as tiles stream): own range
python -I tools/models/adt_unique_ids.py 0x46100000 <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/AzerothTurtle \
  <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/KalimdorTurtle
python -I tools/models/adt_strip_empty_mcsh.py <WHE-common>/patch-TurtleWorld.MPQ/World/Maps/<each map>
# server, in the worldserver's DataDir (reads the base map's .map files and dbc/LiquidType.dbc):
python3 swap_server_maps.py 3161 AzerothTurtle <DataDir> --base-map 0 --own-area
python3 swap_server_maps.py 3162 KalimdorTurtle <DataDir> --base-map 1 --own-area
python3 swap_server_maps.py 818 Balor <DataDir> --new-map        # and 815 Giln, 816 Dragonmaw, 820 MooCanyon,
                                                                  # 802 Grove, 808 Hateforge, 822 FrostmaneCaverns
```

### Ids
- Phase bit 0x20000000 (the aura's misc value 0x20000001 keeps phase 1); spell 14999017 "Turtle World"
- Magic Mirror: item, Item.dbc display and SpellIcon 1619000, spell 14999018 (Highborne Soul Mirror icon)
- Maps 3161 `AzerothTurtle` and 3162 `KalimdorTurtle` (swap maps only, never entered); Turtle's maps keep their ids
- Turtle's ids stay where nothing else uses them. Moved: 474 creature entries F-133/F-134 use (to 1610000 and up),
  89 items (1610000 and up), 50 creature loot ids (1615000 and up), 212 quest ids the retail map ports use (1610000 and up), 174 area ids retail or another modpak uses (30000 and up: retail's ports keep retail's ids; below 32768 for quest_template.QuestSortID),
  11 flight masters (to free ids below 448); renumbered: WMOAreaTable (1610000), taxi paths (16100), path points
  (1610000). Area exploration bits 16100 and up. Reputation indices 189-197
- Turtle's ranges as the module has them: spawn guids 9100001-9999999, quests 39001-80755, objects 12843-6000004,
  area triggers 5900-5932, graveyards 1900-1921

### Known Issues
- Not tried in game yet
- World maps as F-153's (WorldMapArea 16100 + Turtle's id, overlays 161000 + Turtle's id): only the continent the
  player is on shows Turtle's maps; Crescent Grove and Frostmane Hollow have no world map art in Turtle's patch
- No collision for Turtle's maps' buildings yet (`--new-map` writes an empty vmtree) and no swap navmesh: NPCs path
  on the base map's navmesh, and in Turtle's maps through walls. Turtle's own install rebuilds vmaps with the
  extractor from a client that has its patch
- Left out: Turtle's Deadmines, Wailing Caverns and Zul'Farrak changes (it changes their stock WMOs and tiles, which
  would apply to everyone), Turtle's height fixes and removals of stock spawns where its terrain differs (stock NPCs
  stand where Open Azeroth's ground is), its sky lights on the continents, and every client file the client already
  has under the same name (Turtle's changed stock WMOs and re-saved textures)
- Stock NPCs Turtle gives quests to get the quest-giver flag and SmartAI for everyone; the quests themselves are
  phase-only (CONDITION_PHASEMASK)
- Turtle's item and quest race masks are stock 3.3.5a's Alliance and Horde: they become WHE's `@AllianceMask` and
  `@HordeMask`
