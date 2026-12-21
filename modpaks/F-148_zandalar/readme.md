# mod-worgoblin-high-elf
## F-148_zandalar

### Features
- Zandalar (Battle for Azeroth's map 1642, `Zandalar`) as a visitable continent, for the 604 converted 3.3.5a tiles in `Patch-8.mpq` (from
  `D:\WoW\Continent Maps\5. Kul Tiras, Zandalar (kultiras, zandalar) - Stable-ish`)
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them): zone text, exploration and
  flying (F-006's flags). Zone maps come with F-149
- Retail's loading screen (`[F-148]_loadingscreens.sql`; `LoadScreenZandalar.blp` and `LoadScreenZandalarWide.blp` in `patch-Zandalar.MPQ`, made by
  `tools/models/retail_loading_screens.py`)
- `.tele` targets from TrinityCore's retail TDB (24), e.g. `.tele Zuldazar`, `.tele TempleOfAkunda`, `.tele Ataldazar`
- Creatures, objects and gathering nodes from BfaCore-Reforged's world database (its DB_v0.3 release, BfA 8.x), made by
  `tools/races/legion_world_port.py --map 1642` (`zz_[AUTO,F-148]_world_*.sql`, `dbc/[F-148]_world_*.sql`): the ~29,850 creature
  spawns retail shows everyone (retail's names, from TrinityCore's TDB) (no quest or war-campaign phases), with props, chairs, mailboxes and
  anvils/forges. No scripts, quests, gossip, trainers, vendor wares, flight masters, equipment or creature loot yet;
  NPCs in retail's dressed (HD) looks show as a stock NPC of their race; BfA's own factions are hostile (14) or friendly to all (35)
  - levels squashed to Northrend's: Zuldazar 68-72, Nazmir 72-76, Vol'dun 75-78, the rest 78-80 (elites and bosses up to 83).
    `sql/db-world/extra/[F-148]_retail_levels.sql` puts BfaCore's (110-120) levels back
  - herbs and ore (Riverbud, Sea Stalk, Star Moss, Akunda's Bite, Winter's Kiss, Siren's Pollen, Anchor Weed; Monelite,
    Storm Silver, Platinum) drop BfA's materials at Northrend's skill levels, 350 (Riverbud, Monelite) to 450 (Platinum),
    with Anchor Weed (herbs) or Platinum Ore (ores) at 4%. `sql/db-world/extra/[F-148]_retail_skills.sql` puts retail's
    (any skill) back. Nothing crafts from them yet
- Terrain, its textures, the WMOs (buildings) and doodads (trees, rocks, props) in the tiles; no quests, flight paths, lights, music, world map or minimap
- Mage teleport and portal to Dazar'alor (Horde): retail's spells, icons and ids, at Northrend Dalaran's levels (teleport 71, portal 74) from the portal trainers (Stormwind's for Alliance cities, Orgrimmar's for Horde ones, Dalaran's for neutral ones). Made by `tools/races/retail_mage_portals.py` (`dbc/[F-148]_mage_*.sql`, `[F-148]_mage_portals.sql`); the portal has stock Portal to Dalaran's look
- Graveyards: retail's (TrinityCore's TDB `world_safe_locs`, field graveyards only) with retail's zone links and factions, every graveyard for a zone retail links none to (`[F-148]_graveyard.sql`, made by `tools/races/retail_graveyards.py <TDB world .sql> modpaks`)

### Setup
- Client: WHE-common's `patch-Zandalar.MPQ` (the creatures' and objects' models, tiles in `World/Maps/Zandalar`, terrain textures and WMOs). Copy it into the client's
  Data folder as `patch-Zandalar.MPQ`; don't link it (see F-134: reading art through a link from a USB disk hangs loads)
- Server: map 1642's `.map` files and an empty `1642.vmtree` in the worldserver's DataDir, built from those tiles:
  `python tools/models/swap_server_maps.py 1642 <WHE-common>/patch-Zandalar.MPQ/World/Maps/Zandalar <DATA_DIR> --new-map`
  (`<DATA_DIR>/dbc` holds `LiquidType.dbc`). Copy `maps/1642*.map` and `vmaps/1642.vmtree` to the server. No mmaps
- Keep it after F-010 in the manifest: Open Azeroth's row for map 1642 is at expansion 7, which the core refuses to let a 3.3.5 account enter

### Considerations
- Art: retail 12.1.5.70961's terrain textures and WMOs, fetched and converted with
  `python -I tools/models/mop_assets.py modpaks/F-148_zandalar <stage> --common-out <WHE-common>/patch-Zandalar.MPQ --version 12.1.5.70961
  --tiles <WHE-common>/patch-Zandalar.MPQ/World/Maps/<dir> --fetch --convert`, then
  `tools/models/wmo_mop_fixups.py <stage>-out`, then the first command again with `--install`; then
  `mop_m2_env.py` and `mop_m2_nobatch.py` over the patch folder (glow layers, doodad flicker), as for F-134.
  The client needs the WMO scale support (wowdecomp-256-bit's CMap::CreateMapObjDef): many retail placements are scaled.
- The tiles were checked on 2026-11-22: every MCIN/MCNK/MHDR offset is sound, and retail's .tele heights match the
  ground within a few yards wherever they stand on terrain; targets on buildings' floors were left out
- Areas: `tools/races/retail_zones_port.py` (its docstring has the command), from wago.tools' AreaTable of 12.1.5.70961.
  The shipped tiles are `Patch-8.mpq`'s unchanged, retail's area ids included. Their area bits are above 4095, which
  only a core from 2026-11-23 on (16384 explored-zone bits) counts as explored
- Updating from the one-zone version (area 61148): copy the tiles again and rebuild the server's `.map` files
  (Setup), whose AREA section holds the tiles' area ids
- The `1642.vmtree` is empty, so nothing blocks line of sight, matching the missing buildings
- Not ported to the 32-bit flavour
