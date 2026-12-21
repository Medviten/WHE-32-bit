# mod-worgoblin-high-elf
## F-173_forever-world

### Features
- The "Forever World" aura (spell 14999020) shows the Eastern Kingdoms and Kalimdor as WoW Forever (1.60.1.71139)
  made them, where they differ from Open Azeroth's: 673 tiles (301 in the Eastern Kingdoms, 372 in Kalimdor)
- Only the terrain changes: NPCs, quests and everything else stay where they are, and players with the aura still see
  everyone. Minimaps change with it (Forever's own)
- Forever's new areas where the tiles name them: 54 AreaTable rows with Forever's ids (Riverglades, Krol'dok
  Stronghold, New Avalon, Dae'gun, ...), flyable as F-006 makes every area. Stock areas stay stock
- The aura lasts until cancelled (right-click) and is kept over logout. The Forever Mirror (item 1739000, 1 gold from
  Narkk, the goblin pirate-supplies vendor in Booty Bay; not bound) turns it on or off: a 2 s cast, not in combat,
  scripted in WHE's `src/magic_mirror.cpp`. GMs can use `.aura 14999020`
- Forever World, Turtle World (F-161) and Cataclysm World (F-153) exclude each other: a mirror that turns its world
  on removes the others' auras (they swap the same continents)

### Requirements
- F-010_patch-open-azeroth (the tiles replace its Eastern Kingdoms and Kalimdor tiles)
- F-152_terrain-phasing (its core patch, table and a client that draws swaps), with `TerrainPhasing.Enable = 1`
- The client files: [WHE-common](https://github.com/Medviten/WHE-common)'s `patch-ForeverWorld.MPQ` (copy it into the
  client's `Data`, as a folder or packed; don't link it): the swap maps `World/Maps/AzerothForever` and
  `World/Maps/KalimdorForever` (tiles and WDTs), their minimaps in `Textures/Minimap/...`, and the models, buildings
  and textures they place that the client lacks; the mirror's icon is in `patch-A.MPQ`
- A client with wowdecomp-256-bit fb22219e or later (doodads behind a faded one no longer vanish on these tiles)
- The server's swap terrain in its `maps/`: `31730000`-style files for 3173 and 3174 (see below)

### Which tiles
`tools/models/cata_phase_inventory.py --forever` compares each tile of stock WotLK, Open Azeroth and Forever (heights,
textures, placed models, water; Forever's file ids named by the community listfile). A tile is swapped where Forever's
differs from Open Azeroth's (8+ chunks moved 2 yards, texture or model overlap under 0.7, or 16+ chunks' water
changed) and WotLK had the tile, minus open sea and area 0, as F-153 chose.

### Building it
```
# Forever's tiles: by the file ids in its WDTs (they aren't under listfile names), D:/wow-scratch/forever-world/wdt_fetch.py
python -I tools/models/cata_phase_inventory.py <out> --forever <src>/world/maps --listfile <community listfile>
# selected.csv: candidates with a stock tile, minus open sea and area 0; their split ADTs copied to <src>/<map>
python -I tools/models/cata_adt_to_wotlk.py <src>/azeroth <out>/AzerothForever --name AzerothForever \
  --cata-dbc <MoP DBCs> --stock-dbc <stock DBCs> --effects <stock GroundEffectTexture.dbc> --listfile <listfile>
                                                                                     # same for kalimdor
python -I tools/models/adt_unique_ids.py 0x47300000 <out>/AzerothForever <out>/KalimdorForever
python -I tools/models/swap_wdt.py <out>/AzerothForever <F-153's AzerothCata.wdt>    # Open Azeroth's MPHD; same for Kalimdor
# minimaps: each tile's minimap file id is slot 7 of its WDT MAID entry, fetched from wago at 1.60.1.71139
python -I tools/models/mop_assets.py modpaks/F-173_forever-world <stage> --common-out <WHE-common>/patch-ForeverWorld.MPQ \
  --version 1.60.1.71139 --tiles <out>/AzerothForever --fetch --convert              # then wmo_mop_fixups.py,
  # wmo_collide_detail.py, --install, mop_m2_env.py and mop_m2_nobatch.py as F-155; same for Kalimdor
python -I -X utf8 tools/races/retail_zones_port.py <Forever AreaTable.csv> ../References/original-client-dbc \
  <out>/AzerothForever modpaks modpaks/F-173_forever-world --map 0 --tag F-173 --name "Eastern Kingdoms" \
  --also 1=<out>/KalimdorForever
# server, in the worldserver's DataDir (reads the base map's .map files and dbc/LiquidType.dbc):
python3 swap_server_maps.py 3173 <tiles>/AzerothForever <DataDir> --base-map 0 --own-area
python3 swap_server_maps.py 3174 <tiles>/KalimdorForever <DataDir> --base-map 1 --own-area
```

### Ids
- Maps 3173 `AzerothForever` and 3174 `KalimdorForever` (swap maps only, never entered)
- Spell 14999020 "Forever World"; phase bit 0x10000000 (the aura's misc value 0x10000001 keeps phase 1)
- Forever Mirror: item, Item.dbc display and SpellIcon 1739000, spell 14999021 (`whe_forever_mirror`, the Highborne
  Soul Mirror icon recoloured)
- Object uniqueIds 0x47300000 and up; Forever's area ids (16335-17780), area bits from the lowest free

### Known Issues
- Not tried in game yet
- Creatures path on the base navmesh (no swap navmesh): where the ground differs a lot, NPCs walk on what players with
  the aura see as water or air
- No world map changes, music or ambience for Forever's new areas; 3138 chunks name area 0 (no zone text there)
- Buildings' own doodad sets weren't checked for missing models
- Not ported to the 32-bit flavour
