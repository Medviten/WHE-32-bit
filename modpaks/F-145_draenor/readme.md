# mod-worgoblin-high-elf
## F-145_draenor

### Features
- Draenor (Warlords of Draenor's map 1116, `Draenor`) as a visitable continent, for the 1221 converted 3.3.5a tiles in `Patch-6.mpq` (from
  `D:\WoW\Continent Maps\3. Draenor (draenor) - Stable-ish`)
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them): zone text, exploration and
  flying (F-006's flags). Zone maps come with F-149
- Retail's loading screen (`[F-145]_loadingscreens.sql`; `LoadScreenDraenor.blp` and `LoadScreenDraenorWide.blp` in `patch-Draenor.MPQ`, made by
  `tools/models/retail_loading_screens.py`)
- `.tele` targets from TrinityCore's retail TDB (30), e.g. `.tele DraenorShadowmoonValley`, `.tele DraenorNagrand`, `.tele Stormshield`
- Creatures, objects and gathering nodes from LegionCore-Reforged's world database (7.3.5; it has the most objects and
  nodes: Dekk-Core and BfaCore lack Fireweed and Arrowbloom, DynastyCore's dump has no objects here), made by
  `tools/races/legion_world_port.py --map 1116` (`zz_[AUTO,F-145]_world_*.sql`, `dbc/[F-145]_world_*.sql`): the ~36,200
  creature spawns retail shows everyone (retail's names, from TrinityCore's TDB) (no quest phases), with props, chairs,
  mailboxes and anvils/forges. No scripts, quests, gossip, trainers, vendor wares, flight masters, equipment or creature
  loot yet; NPCs in retail's dressed (HD) looks show as a stock NPC of their race; the expansion's own factions are
  hostile (14) or friendly to all (35)
  - levels squashed to Northrend's: Frostfire Ridge and Shadowmoon Valley (and the garrisons) 68-72, Gorgrond 71-75,
    Talador 74-77, Spires of Arak 76-78, Nagrand 78-80, Tanaan Jungle and Ashran 80 (elites and bosses up to 83).
    `sql/db-world/extra/[F-145]_retail_levels.sql` puts LegionCore's levels back
  - herbs and ore (Frostweed, Starflower, Gorgrond Flytrap, Talador Orchid, Nagrand Arrowbloom, Fireweed; True Iron,
    Blackrock) drop Draenor's materials at Northrend's skill levels, 350 (Frostweed, Starflower, True Iron) to 435
    (Fireweed), with Sorcerous Air (herbs) or Sorcerous Earth (ores) at 4%. `sql/db-world/extra/[F-145]_retail_skills.sql`
    puts retail's (any skill) back. Nothing crafts from them yet
- Terrain, its textures, the WMOs (buildings) and doodads (trees, rocks, props) in the tiles; no quests, flight paths, lights, music, world map or minimap
- Mage teleport and portal to Stormshield (Alliance) and Warspear (Horde): retail's spells, icons and ids, at Northrend Dalaran's levels (teleport 71, portal 74) from the portal trainers (Stormwind's for Alliance cities, Orgrimmar's for Horde ones, Dalaran's for neutral ones). Made by `tools/races/retail_mage_portals.py` (`dbc/[F-145]_mage_*.sql`, `[F-145]_mage_portals.sql`); the portal has stock Portal to Dalaran's look
- Graveyards: retail's (TrinityCore's TDB `world_safe_locs`, field graveyards only) with retail's zone links and factions, every graveyard for a zone retail links none to (`[F-145]_graveyard.sql`, made by `tools/races/retail_graveyards.py <TDB world .sql> modpaks`)

### Setup
- Client: WHE-common's `patch-Draenor.MPQ` (the creatures' and objects' models, tiles in `World/Maps/Draenor`, terrain textures and WMOs). Copy it into the client's
  Data folder as `patch-Draenor.MPQ`; don't link it (see F-134: reading art through a link from a USB disk hangs loads)
- Server: map 1116's `.map` files and an empty `1116.vmtree` in the worldserver's DataDir, built from those tiles:
  `python tools/models/swap_server_maps.py 1116 <WHE-common>/patch-Draenor.MPQ/World/Maps/Draenor <DATA_DIR> --new-map`
  (`<DATA_DIR>/dbc` holds `LiquidType.dbc`). Copy `maps/1116*.map` and `vmaps/1116.vmtree` to the server. No mmaps
- Keep it after F-010 in the manifest: Open Azeroth's row for map 1116 is at expansion 5, which the core refuses to let a 3.3.5 account enter

### Considerations
- Art: retail 12.1.5.70961's terrain textures and WMOs, fetched and converted with
  `python -I tools/models/mop_assets.py modpaks/F-145_draenor <stage> --common-out <WHE-common>/patch-Draenor.MPQ --version 12.1.5.70961
  --tiles <WHE-common>/patch-Draenor.MPQ/World/Maps/<dir> --fetch --convert`, then
  `tools/models/wmo_mop_fixups.py <stage>-out`, then the first command again with `--install`; then
  `mop_m2_env.py` and `mop_m2_nobatch.py` over the patch folder (glow layers, doodad flicker), as for F-134.
  (Draenor places no WMO scaled, so the client's WMO scale support isn't needed here.)
- The tiles were checked on 2026-11-22: every MCIN/MCNK/MHDR offset is sound, and retail's .tele heights match the
  ground within a few yards wherever they stand on terrain; targets on buildings' floors were left out
- Areas: `tools/races/retail_zones_port.py` (its docstring has the command), from wago.tools' AreaTable of 12.1.5.70961.
  The shipped tiles are `Patch-6.mpq`'s unchanged, retail's area ids included. Their area bits are above 4095, which
  only a core from 2026-11-23 on (16384 explored-zone bits) counts as explored
- Updating from the one-zone version (area 61145): copy the tiles again and rebuild the server's `.map` files
  (Setup), whose AREA section holds the tiles' area ids
- The vmtree is empty, so the buildings don't block line of sight or movement on the server yet
- Not ported to the 32-bit flavour
