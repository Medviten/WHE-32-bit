# mod-worgoblin-high-elf
## F-153_cata-world-phase

### Features
- The "Cataclysm World" aura (spell 153001) shows the Eastern Kingdoms and Kalimdor as the Cataclysm left them, where
  Open Azeroth keeps WotLK's terrain: 682 tiles (250 in the Eastern Kingdoms, 432 in Kalimdor), among them flooded
  Thousand Needles, Azshara, Darkshore, Tanaris, Feralas, Ashenvale, the Barrens, Desolace, Wetlands and Stranglethorn
- Only the terrain changes: NPCs, quests and everything else stay where they are, and players with the aura still see
  everyone. Minimaps change with it
- Cataclysm's areas where the tiles have them: 214 AreaTable rows from 4.3 (Calston Estate, Forsaken High Command, the
  Southern Barrens, ...), flyable as F-006 makes every area. Their subzone names show, and flying mounts stay up.
  With Cataclysm's ambience and music (and intro music) where Cataclysm has them
- The world map changes with the phase: Cataclysm's maps of the Eastern Kingdoms and Kalimdor and of the 50 zones the
  tiles touch (flooded Thousand Needles, the split Barrens, ...), with their explored-area overlays and subzone names.
  The Southern Barrens, the Ruins of Gilneas, Stranglethorn Vale and the Cape of Stranglethorn are zones of their own
  meanwhile
- The aura lasts until cancelled (right-click) and is kept over logout. The Cataclysm Mirror (item 1539000, 1 gold
  from Narkk, the goblin pirate-supplies vendor in Booty Bay; not bound) turns it on or off: a 2 s cast, not in
  combat, scripted in WHE's `src/magic_mirror.cpp`. GMs can still use `.aura 153001`
- Turtle World and Cataclysm World exclude each other: a mirror that turns its world on removes the other's aura
  (together, Cataclysm's tiles would win where both have one, a patchwork with Turtle's)

### Requirements
- F-010_patch-open-azeroth (the tiles replace its Eastern Kingdoms and Kalimdor tiles)
- F-152_terrain-phasing (its core patch, table and a client that draws swaps), with `TerrainPhasing.Enable = 1`
- The client files: [WHE-common](https://github.com/Medviten/WHE-common)'s `patch-CataWorld.MPQ` (put it in the
  client's `Data`, as a folder or packed): the swap maps `World/Maps/AzerothCata` and `World/Maps/KalimdorCata` (tiles
  and WDTs), their minimaps in `Textures/Minimap/AzerothCata` and `.../KalimdorCata`, and the models, buildings and
  textures they place that the client lacks (3594 files, 1.2 GB unpacked)
- For the world maps, a client from 2026-11-30 on (wowdecomp-256-bit: phase versions of WorldMapArea rows); older
  clients keep showing the base maps
- The server's swap terrain in its `maps/`: `31530000`-style files for 3153 and 3154 (see below)

### Which tiles
`tools/models/cata_phase_inventory.py` compares each tile of stock WotLK, Open Azeroth and Cataclysm 4.3.4: heights,
textures, placed models and water. A tile is swapped where Cataclysm's differs from Open Azeroth's (8+ chunks moved
2 yards, texture or model overlap under 0.7, or 16+ chunks' water changed) and WotLK had the tile. Left out: zones
WotLK didn't have (Vashj'ir, the Lost Isles, Tol Barad, Twilight Highlands: Open Azeroth's versions are deliberate
edits, and the Lost Isles have F-102's phases), open sea and GM Island.

### Building it
```
python tools/models/cata_phase_inventory.py D:/wow-scratch/cata-phase                     # tiles.csv, zones.txt
# selected.csv: candidate tiles with a stock tile, minus open sea, GM Island and area 0
python tools/models/cata_phase_extract.py selected.csv src                                 # Cataclysm split ADTs
python tools/models/cata_adt_to_wotlk.py src/Kalimdor out/KalimdorCata --cata-dbc <4.0.6a dbc> \
  --stock-dbc <stock dbc> --effects <client GroundEffectTexture.dbc> --name KalimdorCata    # same for Azeroth
python tools/models/swap_wdt.py out/KalimdorCata <Open Azeroth's Kalimdor.wdt>             # same for Azeroth
python tools/models/cata_phase_minimaps.py out client --sql modpaks/F-153_cata-world-phase/dbc/[F-153]_md5translate.sql
python tools/models/swap_tile_models.py out/AzerothCata out/KalimdorCata --copy models      # models, textures the client lacks
python -I -X utf8 tools/races/cata_phase_areas.py <4.3 AreaTable dir> ../References/original-client-dbc modpaks \
  out/AzerothCata out/KalimdorCata --sound-out <WHE-common>/patch-CataWorld.MPQ           # areas, ambience, music
python -I -X utf8 tools/races/cata_phase_worldmap.py <4.3 dbc dir> ../References/original-client-dbc modpaks   <WHE-common>/patch-CataWorld.MPQ out/AzerothCata out/KalimdorCata                       # world maps and their art
# server, in the worldserver's DataDir (reads the base map's .map files and dbc/LiquidType.dbc):
python3 swap_server_maps.py 3153 AzerothCata <DataDir> --base-map 0
python3 swap_server_maps.py 3154 KalimdorCata <DataDir> --base-map 1
```

### Ids
- Maps 3153 `AzerothCata` and 3154 `KalimdorCata` (swap maps only, never entered)
- WorldMapArea 31000 + Cataclysm's id (phase versions on maps 3153/3154), WorldMapOverlay 40000 + Cataclysm's id
- Spell 153001 "Cataclysm World"; phase bit 0x40000000 (the aura's misc value 0x40000001 keeps phase 1)
- Cataclysm Mirror: item, Item.dbc display and SpellIcon 1539000, spell 14999019 (`rom_fat_medusa_weapon_mirror01` icon)

### Known Issues
- Not tried in game yet
- Creatures path on the base navmesh (no swap navmesh built yet): where the ground differs a lot, as in Thousand
  Needles' flood, NPCs walk on what players with the aura see as water or air
- The tiles place 5162 models and buildings; the 315 the client lacked (and 857 textures they use) ship in
  patch-CataWorld.MPQ, already in 3.3.5 format: 310 from the Cataclysm downports patch
  (`D:\WoW\Cataclysm_Assets`, Patch-9), 5 from Open Azeroth's Patch-N (`swap_tile_models.py --copy`). Models the
  buildings themselves place (their doodad sets) weren't checked
- Exploring the new areas needs F-135's extended explored-zones field (their area bits are above 4095)
- The server sets the swap of the continent the player is on, so only that continent's world map shows Cataclysm's
  maps (Kalimdor's map seen from the Eastern Kingdoms is the base one)
- Ground effects (grass) Cataclysm added are cleared where GroundEffectTexture.dbc lacks them
