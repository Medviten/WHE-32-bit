# mod-worgoblin-high-elf
## F-010_patch-open-azeroth

### Features
- Flyable Eastern Kingdoms and Kalimdor
- Moves coordinates for Azuremyst and Quel'Thalas NPCs, spawns, quests, graveyards, etc.
- Music and sounds in new zones
- `.tele` targets for the new zones: TolBarad, Surwich, Gilneas (replaces stock's), CavernsOfConsumption, Vashjir (or Vashj'ir), LostIsles, Maelstrom, Kezan, Crestfall, Havenswood, Deepholm. Deepholm, the Maelstrom and Pandaria are set to expansion 2 (`dbc/[F-010]_map.sql`), since the core keeps players off maps above the server's expansion
- EasternPlaguelands moved to Light's Hope Chapel (stock's spot lies over a gap in Open Azeroth's terrain), and Kezan to
  the goblin start at KTC headquarters (the old spot was under the ground)
- `.tele` targets for 295 of Open Azeroth's areas on Kalimdor and the Eastern Kingdoms, named after them in CamelCase
  (KeelHarbor; `.tele` also finds a part of a name, so `.tele keelharb` works). Each is the dry, whole, flat map chunk
  nearest the middle of the area; where no chunk is dry (35 areas, nearly all Vashj'ir's), a whole one under water, 3
  yards above the sea floor. GilneasCity is an alias of Gilneas. Made by `tools/races/oa_area_tele.py`, which lists
  the areas it leaves out: names stock already has, names two areas share, and areas no terrain chunk carries (most of
  Gilneas's and Kezan's, about half of Vashj'ir's)
- 95 `.tele` targets from TrinityCore's Cataclysm world database (TDB 4.3.4, whose terrain Open Azeroth's is
  converted from): 70 stock doesn't have (TwilightHighlands, MountHyjal, NorthernBarrens, RuinsOfGilneas,
  KelptharForest, ThroneOfTheTides...), and 25 hand-placed spots that replace generated ones (HallsOfOrigination,
  Highbank...). Made by `tools/races/tdb_tele_import.py`

### Spawn fixes
- `sql/db-world/base/[I-392]_valley_of_the_watchers_lotus.sql` moves Purple Lotus node 216186 (Valley of the Watchers, Tanaris) out of a closed pocket in Open Azeroth's Uldum entrance building, to open ground east of it
- `sql/db-world/base/[AUTO,I-170]_mesh_fix_gameobject_un_goro_crater.sql` lifts 113 Un'Goro Crater spawns out of Open Azeroth's terrain. Its revert file (stock positions) used to sit beside it and ran after it, undoing every move; it's gone
- `sql/db-world/base/[I-393]_un_goro_underground_nodes.sql` lifts 7 more Un'Goro nodes 1.8-2.7 yd under the terrain onto it (power crystals, a Bloodpetal Sprout and the mithril/gold/truesilver spot at -7001 -2451)
- `sql/db-world/base/[I-394]_oa_node_fixes.sql` fixes 130 herb, ore and other lootable spawns on Kalimdor and the Eastern Kingdoms that Open Azeroth's edits left under raised ground (the Redridge - Swamp of Sorrows path, the Greymane Wall), floating over lowered ground (Deadwood Village in Felwood) or inside doodads it added (Zul'Aman trees, Winterspring). Made by `tools/races/oa_node_check.py`, which compares each spawn with OA's tile and the stock tile it replaced; spawns in mines and caves OA added, or under its buildings, are listed for review, not moved. F-130's own spawns get the same fix in its `zz_[I-394]_oa_node_fixes.sql`
- `sql/db-world/base/[I-396]_node_report_fixes.sql` fixes stock nodes players reported with `.node` (a Zangarmarsh Glowcap inside a mushroom, a Blade's Edge Nightmare Vine inside a Legion Flak Cannon); F-146 has its own `zz_[I-396]_node_report_fixes.sql`

### Known Issues
- Minimaps not visible in some places

### Boats
- Elune's Blessing (Auberdine - Valaar's Berth): Open Azeroth's path doubled back 400 yards before Auberdine and zig-zagged off Darkshore. `dbc/[I-389]_azuremyst_boat_path.sql` smooths it (docks unchanged)
- Open Azeroth's Keel Harbor (Gilneas) - Havenswood route (taxi path 2044) gets a ship, the night elf ship's model (display 7087; `sql/db-world/base/[I-390]_gilneas_havenswood_boat.sql`, gameobject 1390001, transport guid 13901); `dbc/[I-390]_gilneas_havenswood_boat_path.sql` drops the path's repeated end points, which made the boat dock twice and back up
- Both made by `tools/races/transport_paths.py` (command line at the top of each file), which also checks the new paths stay on water deep enough for a hull

### Flight paths
- `dbc/[I-391]_flight_path_fixes.sql` drops points from Open Azeroth's flight paths (`tools/races/flight_path_fixes.py`): the node points its new paths repeat at takeoff and landing (2000-2009: Hyjal, Astranaar, Rut'theran and Auberdine to the Exodar, Light's Hope Chapel to Tranquillien), a kink at Astranaar, a hook around Light's Hope Chapel, and two Vashj'ir paths that ran past their end and back (2010, 2016)
- Open Azeroth's TaxiPathNode ids start at 50000 (paths 2000-2025 and 503). New points elsewhere (F-006, F-076, F-139, the boat fixes here) take ids after the highest one when their SQL runs, so they don't land on these

### Ocean filler tiles
`dbc/[F-010]_ocean_minimaps.sql` gives the squished client's ocean patch (filler tiles around the continents, byte-copies of OA's open-sea tiles) minimap images: each points at the sea image of the tile it copies. Without them the minimap over those tiles keeps showing the last coast it drew. They only reach the client when the build server's `build-dbc.conf` sets `ORIGINAL_TRS` to the stock `md5translate.trs` (the squished client's `patch-3.mpq` has it); `deploy-dbc.sh` then copies the built file into the realm's patch, over OA's. Made by `tools/models/ocean_minimaps.py`.
