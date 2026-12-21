# mod-worgoblin-high-elf
## F-162_harandar

### Features
- Harandar (Midnight's map 2694) on the Eastern Kingdoms: the island of retail 12.1.5.70961's tiles, converted to
  3.3.5a, east of Eversong Woods (map 0, columns 50-63, rows 8-22; Harandar's columns 25-38, rows 23-37 moved 25 east
  and 15 north), in place of Open Azeroth's filler ocean there. Reached by flying or swimming from Quel'Thalas.
  Map 2694's other tiles (flat filler and a "Harandar Dev Land") are left out, and map 2694 is retired
  (`[F-162]_map.sql` deletes its Map, MapDifficulty and loading screen rows and F-149's old World map entry for it)
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them) on map 0: zone text,
  exploration and flying (F-006's flags)
- Retail's minimap, and its zone map (UiMap 2413: WorldMapArea 2413 on map 0, the art scaled from retail's
  3840 x 2560 and its 13 explored-area overlays), with retail's Explore Harandar achievement (`[F-162]_explore_*.sql`;
  The Midnight Explorer isn't ported, its other zones are missing)
- On the Eastern Kingdoms' continent map: Harandar's zone art painted where the island lies, hovered and clicked like
  the other zones (its highlight and `Azeroth.zmp` cells). The World map doesn't draw it (Open Azeroth's art)
- `.tele Harandar` (TrinityCore's retail TDB's target for the map, moved with the island)
- Terrain, its textures, the WMOs (buildings) and doodads in the tiles; no quests, flight paths, lights or
  music
- Creatures from TrinityCore's retail TDB 1210 (`tools/races/legion_world_port.py <TDB pickle> <retail CSVs>
  modpaks/F-162_harandar --map 2694 --tdb ""`), moved with the island onto map 0 (X + 15 tiles, Y - 25 tiles): 151
  creature spawns of 28 creatures (Har'mara, the Haranir allied-race start hub, which retail shows Haranir until their
  first quest: everyone sees it here) and one prop
  - levels 78-80 (bosses three above); `sql/db-world/extra/[F-162]_retail_levels.sql` sets them to 80 / 83
  - No scripts, quests, gossip, trainers, vendor wares,
  flight masters, equipment or creature loot; NPCs in retail's dressed (HD) looks show as a stock NPC of their race;
  no gathering nodes (TDB has none). TDB is incomplete: better than nothing until a fuller source turns up
- Graveyards: retail's (TrinityCore's TDB `world_safe_locs`, field graveyards only) with retail's zone links and factions, every graveyard for a zone retail links none to (`[F-162]_graveyard.sql`, made by `tools/races/retail_graveyards.py <TDB world .sql> modpaks`)

### Setup
- Client: WHE-common's `modpaks/F-162_harandar` (the island's tiles in the Eastern Kingdoms' grid, `World/Maps/Azeroth`,
  with Azeroth's WDT and WDL; their minimaps in `textures/Minimap/Azeroth`; the continent map art, highlight and
  `Azeroth.zmp`), copied into the realm patch by deploy-dbc.sh; and WHE-common's `patch-Harandar.MPQ` (art, zone map, the creatures' models;
  map 2694's tiles in `World/Maps/Harandar` are no longer used). Copy it into the client's Data folder as
  `patch-Harandar.MPQ`; don't link it (see F-134: reading art through a link from a USB disk hangs loads). The
  minimaps need the wowdecomp client from 2026-12-09 on (plain-named minimap tiles before md5translate.trs's)
- Server: map 0's `.map` files for the island's tiles, built from them into an empty folder:
  `python tools/models/swap_server_maps.py 0 <WHE-common>/modpaks/F-162_harandar/World/Maps/Azeroth <DIR> --new-map`
  (`<DIR>/dbc` holds `LiquidType.dbc`, `<DIR>/vmaps/000.vmtree` an empty file so none is written). Copy
  `<DIR>/maps/000*.map` (210) over the server's. No vmaps or mmaps for them yet
- Needs F-010 (Open Azeroth's Eastern Kingdoms, whose continent map art and WDT it changes)

### Considerations
- Moved by `tools/models/harandar_ek.py <client Data> <WHE-common>/patch-Harandar.MPQ <WHE-common>/modpaks/F-162_harandar`
  (tiles with adt_move.py, unique ids + 0x30000000; WDT and WDL with map_add_tiles.py; continent art, highlight and
  .zmp); areas: `tools/races/retail_zones_port.py <AreaTable csv> <stock dbc> <WHE-common>/modpaks/F-162_harandar/World/Maps/Azeroth
  modpaks modpaks/F-162_harandar --map 0 --tag F-162 --name Harandar`; zone map: `tools/models/retail_map_overlays.py <csv dir>
  modpaks/F-162_harandar <WHE-common>/patch-Harandar.MPQ --uimap 2413 --map 0 --retail-map 2694 --shift 25 -15
  --name Harandar --tag F-162 --version 12.1.5.70961`
- Tiles: downloaded from wago.tools (`tools/models/wago_folder.py world/maps/2694/ <dir> --version 12.1.5.70961`,
  without the `_obj1`/`_lod` ADTs) and converted with `tools/models/cata_adt_to_wotlk.py ... --name Harandar --wdt` as
  F-155's. Minimap: `tools/models/mop_minimaps.py <tiles> Harandar <WHE-common>/patch-Harandar.MPQ --source 2694`
- Art: as F-155's (`tools/models/mop_assets.py modpaks/F-162_harandar <stage> --common-out
  <WHE-common>/patch-Harandar.MPQ --version 12.1.5.70961 --tiles ... --fetch --convert`, `wmo_mop_fixups.py`,
  `wmo_collide_detail.py`, `--install`, `mop_m2_env.py`, `mop_m2_nobatch.py`)
- Area bits above 4095 need a core from 2026-11-23 on to count as explored
- No vmaps for the island on map 0: nothing blocks line of sight and the server doesn't know the buildings' floors.
  Bots' paths (mmaps) there are the old ocean's until map 0's navmesh is rebuilt
- Not ported to the 32-bit flavour
