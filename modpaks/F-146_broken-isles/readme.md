# mod-worgoblin-high-elf
## F-146_broken-isles

### Features
- Broken Isles (Legion's map 1220, `Troll Raid`) as a visitable continent, for the 729 converted 3.3.5a tiles in `Patch-7.mpq` (from
  `D:\WoW\Continent Maps\4. Broken Isles (troll raid) - Stable-ish`)
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them): zone text, exploration and
  flying (F-006's flags). Zone maps come with F-149
- Retail's loading screen (`[F-146]_loadingscreens.sql`; `LoadScreenBrokenIsles.blp` and `LoadScreenBrokenIslesWide.blp` in `patch-BrokenIsles.MPQ`, made by
  `tools/models/retail_loading_screens.py`)
- `.tele` targets from TrinityCore's retail TDB (8), e.g. `.tele Azsuna`, `.tele Highmountain`, `.tele Stormheim`
- Terrain, its textures, the WMOs (buildings) and doodads (trees, rocks, props) in the tiles; no quests, flight paths, lights, music, world map or minimap
- Creatures, objects and gathering nodes from LegionCore-Reforged's world database (Legion 7.3.5), made by
  `tools/races/legion_world_port.py` (`zz_[AUTO,F-146]_world_*.sql`, `dbc/[F-146]_world_*.sql`): the ~30,600 creature
  spawns retail shows everyone (retail's names, from TrinityCore's TDB) (no quest or invasion phases; not the order halls), with props, chairs, mailboxes and
  anvils/forges. No scripts, quests, gossip, trainers, vendor wares, flight masters, equipment or creature loot yet;
  NPCs in retail's dressed (HD) looks show as a stock NPC of their race
  - levels squashed to Northrend's: Azsuna 68-72, Val'sharah 71-75, Highmountain 74-77, Stormheim 76-78,
    Suramar 78-80, Broken Shore and Dalaran 80 (elites and bosses up to 83). `sql/db-world/extra/[F-146]_retail_levels.sql`
    puts retail's levels back
  - herbs and ore (Aethril, Dreamleaf, Foxflower, Fjarnskaggl, Starlight Rose; Leystone, Felslate) drop Legion's
    materials (and Blood of Sargeras at 4%) at Northrend's skill levels, 350 (Aethril, Leystone) to 450 (Felslate
    Seam). `sql/db-world/extra/[F-146]_retail_skills.sql` puts retail's (any skill) back. Nothing crafts from them yet
- Mage teleport and portal to Dalaran - Broken Isles: retail's spells, icons and ids, at Northrend Dalaran's levels (teleport 71, portal 74) from the portal trainers (Stormwind's for Alliance cities, Orgrimmar's for Horde ones, Dalaran's for neutral ones). Made by `tools/races/retail_mage_portals.py` (`dbc/[F-146]_mage_*.sql`, `[F-146]_mage_portals.sql`); the portal has stock Portal to Dalaran's look
- Graveyards: retail's (TrinityCore's TDB `world_safe_locs`, field graveyards only) with retail's zone links and factions, every graveyard for a zone retail links none to (`[F-146]_graveyard.sql`, made by `tools/races/retail_graveyards.py <TDB world .sql> modpaks`)

### Setup
- Client: WHE-common's `patch-BrokenIsles.MPQ` (tiles in `World/Maps/Troll Raid`, terrain textures, WMOs and the creatures' and objects' models). Copy it into the client's
  Data folder as `patch-BrokenIsles.MPQ`; don't link it (see F-134: reading art through a link from a USB disk hangs loads)
- Server: map 1220's `.map` files and an empty `1220.vmtree` in the worldserver's DataDir, built from those tiles:
  `python tools/models/swap_server_maps.py 1220 <WHE-common>/patch-BrokenIsles.MPQ/World/Maps/Troll Raid <DATA_DIR> --new-map`
  (`<DATA_DIR>/dbc` holds `LiquidType.dbc`). Copy `maps/1220*.map` and `vmaps/1220.vmtree` to the server. Building collision (vmaps) and pathing (mmaps) come from vmap4_extractor and mmaps_generator run on the client data (War: vmaps 2026-12-09, mmaps 2026-12-11)
- Keep it after F-010 in the manifest: Open Azeroth's row for map 1220 is at expansion 6, which the core refuses to let a 3.3.5 account enter

### Considerations
- Art: retail 12.1.5.70961's terrain textures and WMOs, fetched and converted with
  `python -I tools/models/mop_assets.py modpaks/F-146_broken-isles <stage> --common-out <WHE-common>/patch-BrokenIsles.MPQ --version 12.1.5.70961
  --tiles <WHE-common>/patch-BrokenIsles.MPQ/World/Maps/<dir> --fetch --convert`, then
  `tools/models/wmo_mop_fixups.py <stage>-out`, then the first command again with `--install`; then
  `mop_m2_env.py` and `mop_m2_nobatch.py` over the patch folder (glow layers, doodad flicker), as for F-134.
  The client needs the WMO scale support (wowdecomp-256-bit's CMap::CreateMapObjDef): many retail placements are scaled.
- The tiles were checked on 2026-11-22: every MCIN/MCNK/MHDR offset is sound, and retail's .tele heights match the
  ground within a few yards wherever they stand on terrain; targets on buildings' floors were left out
- Areas: `tools/races/retail_zones_port.py` (its docstring has the command), from wago.tools' AreaTable of 12.1.5.70961.
  The shipped tiles are `Patch-7.mpq`'s unchanged, retail's area ids included. Their area bits are above 4095, which
  only a core from 2026-11-23 on (16384 explored-zone bits) counts as explored
- Updating from the one-zone version (area 61146): copy the tiles again and rebuild the server's `.map` files
  (Setup), whose AREA section holds the tiles' area ids
- The `1220.vmtree` is empty, so nothing blocks line of sight, matching the missing buildings
- Not ported to the 32-bit flavour
