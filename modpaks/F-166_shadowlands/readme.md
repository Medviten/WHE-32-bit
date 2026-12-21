# mod-worgoblin-high-elf
## F-166_shadowlands

### Features
- The Shadowlands (Shadowlands' map 2222, retail directory "2222", here `Shadowlands`) as a visitable map: retail
  12.1.5.70961's 1,155 tiles, converted to 3.3.5a. Oribos, Bastion, Maldraxxus, Ardenweald, Revendreth, the Maw and
  Korthia (Zereth Mortis is map 2374, not included)
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them: `[F-166]_areatable.sql`,
  239 areas): zone text, exploration and flying (F-006's flags). Ten ids (Bastion, Oribos, the Maw, Maldraxxus,
  Ardenweald, Korthia...) stray chunks of F-146..F-148's tiles name too: those rows stay theirs
- Retail's loading screen (`[F-166]_loadingscreens.sql`; `LoadScreenShadowlands.blp` and `LoadScreenShadowlandsWide.blp`
  in `patch-Shadowlands.MPQ`, made by `tools/models/retail_loading_screens.py`)
- Retail's minimap, and its zone maps: UiMaps 1533 Bastion, 1536 Maldraxxus, 1565 Ardenweald, 1525 Revendreth, 1543
  The Maw, 1961 Korthia (WorldMapArea = the UiMap id, art scaled from 3840 x 2560 with its explored-area overlays) and
  1670 Oribos (its lower floor, no overlays; retail assigns it no area, so its row gets Oribos's 10565 with
  `--area`: area 0 would make it the map's continent). Retail's Shadowlands map (UiMap 1550) is F-149's: the
  continent map, on the Cosmic map as Draenor
- `.tele` targets from TrinityCore's retail TDB (102): `.tele Oribos`, `.tele Bastion`, `.tele Maldraxxus`,
  `.tele Ardenweald`, `.tele Revendreth`, `.tele TheMaw`, `.tele Korthia`...
- Creatures, objects and gathering nodes from Shadowlands Dekk-Core's world database (devovh/Shadowlands_Dekk-Core's
  `sql/full_DB/DekkCore_DB_20220829`, 9.2), made by `tools/races/legion_world_port.py --map 2222`
  (`zz_[AUTO,F-166]_world_*.sql`, `dbc/[F-166]_world_*.sql`): the ~50,800 creature spawns retail shows everyone
  (retail's names, from TrinityCore's TDB) (no quest phases), with props, chairs, mailboxes and anvils/forges. No
  scripts, quests, gossip, trainers, vendor wares, flight masters, equipment or creature loot yet; NPCs in retail's
  dressed (HD) looks show as a stock NPC of the same calling where their names share words (Death Knight
  Vanguard as a Death Knight Initiate), else of their race; retail's flying and hovering creatures fly (Flight 1); the Shadowlands' own factions are hostile (14) or friendly to
  all (35)
  - levels squashed to Northrend's: Bastion 68-72, Maldraxxus 71-75, Ardenweald 74-77, Revendreth 76-78, the Maw
    78-80, Korthia, Oribos and Tazavesh 80 (elites and bosses up to 83). `sql/db-world/extra/[F-166]_retail_levels.sql`
    puts Dekk-Core's (50-60) levels back
  - herbs and ore (Death Blossom, Rising Glory, Marrowroot, Vigil's Torch, Widowbloom, Nightshade; Laestrite,
    Solenium, Oxxein, Phaedrum, Sinvyr, Elethium) drop the Shadowlands' materials at Northrend's skill levels, 350
    (Death Blossom, Rising Glory, Laestrite) to 450 (Rich Sinvyr, Elethium), with Nightshade (herbs) or Elethium Ore
    (ores) at 4%, retail's own rare extras. `sql/db-world/extra/[F-166]_retail_skills.sql` puts retail's (any skill)
    back. Nothing crafts from them yet
- Mage teleport and portal to Oribos: retail's spells, icons and ids, at Northrend Dalaran's levels (teleport 71,
  portal 74) from Dalaran's portal trainer. Made by `tools/races/retail_mage_portals.py` (`dbc/[F-166]_mage_*.sql`,
  `[F-166]_mage_portals.sql`); the portal has stock Portal to Dalaran's look. TDB has no destination for them, so
  they land on `.tele Oribos`
- Terrain, its textures, the WMOs (buildings) and doodads in the tiles; no quests, flight paths, graveyards, lights
  or music
- `[F-166]_map.sql` replaces F-010's Map row with expansion 2 (F-010's says 8: the core refuses expansion 5+ to a
  3.3.5 account), the directory `Shadowlands` and retail's loading screen

### Setup
- Client: WHE-common's `patch-Shadowlands.MPQ` (the creatures' and objects' models, tiles in
  `World/Maps/Shadowlands`, art, loading screen). Copy it into the client's Data folder as `patch-Shadowlands.MPQ`;
  don't link it (see F-134: reading art through a link from a USB disk hangs loads)
- Server: map 2222's `.map` files and an empty `2222.vmtree` in the worldserver's DataDir, built from those tiles:
  `python tools/models/swap_server_maps.py 2222 <WHE-common>/patch-Shadowlands.MPQ/World/Maps/Shadowlands <DATA_DIR> --new-map`
  (`<DATA_DIR>/dbc` holds `LiquidType.dbc`). Copy `maps/2222*.map` and `vmaps/2222.vmtree` to the server. No mmaps
- Keep it after F-010 in the manifest (its Map row replaces F-010's)

### Considerations
- Tiles: downloaded from wago.tools (`tools/models/wago_folder.py world/maps/2222/ <dir> --version 12.1.5.70961`,
  without the `_obj1`/`_lod` ADTs) and converted with
  `python -I tools/models/cata_adt_to_wotlk.py <dir>/world/maps/2222 <WHE-common>/patch-Shadowlands.MPQ/World/Maps/Shadowlands
  --name Shadowlands --wdt --cata-dbc <MoP DBCs> --stock-dbc <stock DBCs> --effects <stock GroundEffectTexture.dbc>
  --listfile <community listfile>`. Every texture and model id resolved; retail's ground effect ids, which 3.3.5a
  lacks, are cleared
- Art: retail 12.1.5.70961's terrain textures, WMOs and doodads, as F-155's (`tools/models/mop_assets.py
  modpaks/F-166_shadowlands <stage> --common-out <WHE-common>/patch-Shadowlands.MPQ --version 12.1.5.70961 --tiles ...
  --fetch --convert`, `wmo_mop_fixups.py`, `wmo_collide_detail.py`, `--install`, `mop_m2_env.py`, `mop_m2_nobatch.py`)
- Areas: `tools/races/retail_zones_port.py` (its docstring has the command), from wago.tools' AreaTable of
  12.1.5.70961, then `retail_wmoarea_port.py`. Area bits above 4095 need a core from 2026-11-23 on (16384
  explored-zone bits) to count as explored
- Spawns: Dragonflight Dekk-Core has the same 52,000 creatures on map 2222; Shadowlands Dekk-Core's dump keeps
  their 9.2 levels (10.x scales them) and is in TDB's format
- The `2222.vmtree` is empty, so nothing blocks line of sight and the server doesn't know the buildings' floors (Oribos
  is one): a creature or `.tele` target on a floor stands on it only client-side
- Areas: `python -I -X utf8 tools/races/retail_zones_port.py <AreaTable-12.1.5.70961.csv> ../References/original-client-dbc
  <WHE-common>/patch-Shadowlands.MPQ/World/Maps/Shadowlands modpaks modpaks/F-166_shadowlands --map 2222 --tag F-166
  --name "The Shadowlands"`
- Zone maps: `tools/models/retail_map_art.py <csv dir> <UiMap> <name> <WHE-common>/patch-Shadowlands.MPQ`, then
  `tools/models/retail_map_overlays.py` (its docstring lists the tables), as F-160's. Revendreth's 18 overlays retail
  gives no pieces are left out. Minimap: `tools/models/mop_minimaps.py <WHE-common>/patch-Shadowlands.MPQ/World/Maps/Shadowlands
  Shadowlands <WHE-common>/patch-Shadowlands.MPQ --source 2222 --version 12.1.5.70961`
- Not ported to the 32-bit flavour
