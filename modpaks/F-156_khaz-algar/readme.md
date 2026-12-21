# mod-worgoblin-high-elf
## F-156_khaz-algar

### Features
- Khaz Algar (The War Within) as two visitable maps: the surface, map 2552 (`KhazAlgar`: the Isle of Dorn), and the
  underground, map 2601 (`KhazAlgarUnderground`: the Ringing Deeps, Hallowfall, Azj-Kahet): retail 12.1.5.70961's
  1023 and 855 tiles, converted to 3.3.5a
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them): zone text, exploration and
  flying (F-006's flags)
- Retail's loading screen, one for both maps (`[F-156]_loadingscreens.sql`; `LoadScreenKhazAlgar.blp` and
  `LoadScreenKhazAlgarWide.blp` in `patch-KhazAlgar.MPQ`, made by `tools/models/retail_loading_screens.py`, which
  composites retail's picture and logo)
- `.tele` targets from TrinityCore's retail TDB (41), e.g. `.tele Dornogal`, `.tele IsleOfDorn`, `.tele TheRingingDeeps`,
  `.tele Hallowfall`, `.tele AzjKahet`, `.tele CinderbrewMeadery`
- Terrain, its textures, the WMOs (buildings) and doodads (trees, rocks, props) in the tiles; no quests, flight paths, music, world map or minimap. The two maps are joined in Dornogal's Coreway, with no loading screen, when F-164 is on (its `STACKED` rows in `seamless_ocean_boundary`, mod-seamless-ocean with `dz`, a client from 2026-12-17); otherwise use `.tele`
- Creatures and objects from TrinityCore's retail TDB 1210 (`tools/races/legion_world_port.py <TDB pickle>
  <retail CSVs> modpaks/F-156_khaz-algar --map 2552 --tdb ""`, both maps in one run): 2,821 creature spawns of 457
  creatures and 946 props, chairs and mailboxes, all TDB has: the Isle of Dorn and Dornogal (2,778), and 43 creatures
  underground (the Ringing Deeps, Hallowfall, Azj-Kahet). Quest phases (the Tranquil Strand's nerubian battle, the
  story's visitors) are left out. Retail's Hallow's End decorations (395 pumpkins, witch hats, candles) appear only during Hallow's End: `zz_[AUTO,F-156]_world_43_game_event.sql`, from `tools/races/retail_event_spawns.py <TDB world .sql> <TDB pickle> modpaks/F-156_khaz-algar F-156`
  - levels: the Isle of Dorn 68-72, the Ringing Deeps 71-75, Hallowfall 74-77, Azj-Kahet 76-78, Dornogal and the City
    of Threads 80 (bosses three above). TDB's creatures scale (no levels of their own), so
    `sql/db-world/extra/[F-156]_retail_levels.sql` only sets them to 80 / 83
  - No scripts, quests, gossip, trainers, vendor wares,
  flight masters, equipment or creature loot; NPCs in retail's dressed (HD) looks show as a stock NPC of their race;
  no gathering nodes (TDB has none). TDB is incomplete: better than nothing until a fuller source turns up
- Mage teleport and portal to Dornogal: retail's spells, icons and ids, at Northrend Dalaran's levels (teleport 71, portal 74) from the portal trainers (Stormwind's for Alliance cities, Orgrimmar's for Horde ones, Dalaran's for neutral ones). Made by `tools/races/retail_mage_portals.py` (`dbc/[F-156]_mage_*.sql`, `[F-156]_mage_portals.sql`); the portal has stock Portal to Dalaran's look
- Lights: retail's (`dbc/[F-156]_light*.sql` for the surface, `dbc/[F-156,UG]_light*.sql` for the underground), from
  `tools/races/retail_map_port.py <csv> <stock dbc> <tiles> modpaks modpaks/F-156_khaz-algar --map 2552 --tag F-156
  --directory KhazAlgar --name "Khaz Algar" --lights-only` and the same with `--map 2601 --tag F-156,UG --directory
  KhazAlgarUnderground --name "Khaz Algar underground"`, `<csv>` holding wago.tools' Light, LightParams, LightData,
  ZoneLight and ZoneLightPoint of 12.1.5.70961. Retail lights most of Khaz Algar by zone-light polygons, which 3.3.5a
  lacks: each becomes a sphere around its polygon and height band (Hallowfall's ocean and fog wall, too big for one,
  are left out), and the underground, which has no global light, gets the Ringing Deeps' lowest band as one (light
  10013437), so its caves no longer show light 1's open night sky
- Graveyards: retail's (TrinityCore's TDB `world_safe_locs`, field graveyards only) with retail's zone links and factions, every graveyard for a zone retail links none to (`[F-156]_graveyard.sql`, made by `tools/races/retail_graveyards.py <TDB world .sql> modpaks`)

### Setup
- Client: WHE-common's `patch-KhazAlgar.MPQ` (tiles in `World/Maps/KhazAlgar` and `World/Maps/KhazAlgarUnderground`, terrain
  textures, WMOs and doodads, the creatures' and objects' models). Copy it into the client's Data folder as `patch-KhazAlgar.MPQ`; don't link it (see F-134:
  reading art through a link from a USB disk hangs loads)
- Server: maps 2552's and 2601's `.map` files and empty `2552.vmtree` and `2601.vmtree` in the worldserver's DataDir,
  built from those tiles:
  `python tools/models/swap_server_maps.py 2552 <WHE-common>/patch-KhazAlgar.MPQ/World/Maps/KhazAlgar <DATA_DIR> --new-map`
  and `python tools/models/swap_server_maps.py 2601 <WHE-common>/patch-KhazAlgar.MPQ/World/Maps/KhazAlgarUnderground <DATA_DIR> --new-map`
  (`<DATA_DIR>/dbc` holds `LiquidType.dbc`). Copy `maps/2552*.map`, `maps/2601*.map` and the two vmtrees to the
  server. No mmaps
- Keep it after F-010 in the manifest, as F-145..F-148

### Considerations
- Tiles: downloaded from wago.tools (`tools/models/wago_folder.py world/maps/2552/ <dir> --version 12.1.5.70961`, and
  2601, without the `_obj1`/`_lod` ADTs) and converted with `tools/models/cata_adt_to_wotlk.py` as F-155's
  (`--name KhazAlgar` / `--name KhazAlgarUnderground`). `D:\WoW\Continent Maps`' Patch-T has only 288 of the surface's
  1023 tiles, and its underground differs from retail's in places, so retail's were converted here
- Art: as F-155's (`tools/models/mop_assets.py modpaks/F-156_khaz-algar <stage> --common-out <WHE-common>/patch-KhazAlgar.MPQ
  --version 12.1.5.70961 --tiles ...`, once for each map's tiles into the same stage, then the fix-ups and `--install`)
- Areas: `tools/races/retail_zones_port.py ... --map 2552 --tag F-156 --name "Khaz Algar" --also 2601=<underground tiles>`,
  from wago.tools' AreaTable of 12.1.5.70961. The underground's tiles name area 14748 "Khaz Algar", which retail puts
  on map 2584; here it is on 2601. Area bits above 4095 need a core from 2026-11-23 on to count as explored
- The vmtrees are empty, so nothing blocks line of sight and the server doesn't know the buildings' floors: a `.tele` target on a floor
  stands on it only client-side
- Not ported to the 32-bit flavour
