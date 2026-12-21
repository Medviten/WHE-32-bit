# mod-worgoblin-high-elf
## F-160_nazjatar

### Features
- Nazjatar (Battle for Azeroth's map 1718, `Nazjatar`) as a visitable map: retail 12.1.5.70961's 220 tiles, converted to 3.3.5a
- Retail's zones and subzones (retail's AreaTable rows and ids, as the tiles name them): zone text, exploration and
  flying (F-006's flags)
- Retail's loading screen (`[F-160]_loadingscreens.sql`; `LoadScreenNazjatar.blp` and `LoadScreenNazjatarWide.blp` in
  `patch-Nazjatar.MPQ`, made by `tools/models/retail_loading_screens.py`)
- Retail's minimap, and its zone map (UiMap 1355: WorldMapArea 1355, the art and its 18 explored-area overlays. Retail draws it at 3840 x 2560 (art style 5); it was scaled to 3.3.5a's 1002 x 668 with its overlays)
- `.tele` targets from TrinityCore's retail TDB: `.tele Nazjatar`, `.tele NewHome`, `.tele Mezzamere`, `.tele ZinAzshari`... (19)
- Creatures, objects and gathering nodes from Dekk-Core's world database (devovh/Dragonflight_Dekk-Core, 10.1; twice
  BfaCore's spawns here), made by `tools/races/legion_world_port.py --map 1718` (`zz_[AUTO,F-160]_world_*.sql`,
  `dbc/[F-160]_world_*.sql`): the ~6,400
  creature spawns retail shows everyone (retail's names, from TrinityCore's TDB) (no quest phases), with props, chairs,
  mailboxes and anvils/forges. NPCs in retail's dressed (HD) looks show as a stock NPC of their race; the expansion's own
  factions are hostile (14) or friendly to all (35). No scripts (SmartAI, ScriptName)
- From the same database (`tools/races/world_extras.py`, the port's extras for maps with `extras` in MAPS):
  - 78 quests that work without scripts: Dekk-Core's quests whose objectives are kills of spawned, unscripted NPCs,
    items they or chests drop, spawned objects or retail-placed area triggers, given and taken by spawned NPCs/objects.
    Titles and texts from TrinityCore's TDB; level 80 (min 78), stock money by XP difficulty; each quest is for the
    faction retail's race mask names (conditions); quest chains relinked over the quests left out; quest POIs on
    WorldMapArea 1355. Reward texts only where Dekk-Core has them (10); no request-items texts in either source.
    Rewards keep only stock or portable items (no retail gear). World quests, rescues, talk-to and scripted quests are
    left out (the port lists them)
  - Gossip menus and texts (retail's BroadcastText) under menu ids 1600000+, with the options 3.3.5a has (inn,
    vendor, flight, trainer, spirit healer)
  - Vendor wares: retail's where they're stock or portable items, otherwise stock lists by role (innkeeper, food,
    general goods, trade goods, smith). Vendors of retail currency gear get no wares
  - Profession trainers (trainer ids 16000+): Dalaran's Grand Master lists of their profession
  - Flight masters: retail's 7 taxi nodes under free ids (the core's masks end at 2048) with stock gryphon / wyvern
    mounts, and retail's paths between them (`dbc/[F-160]_world_taxi*.sql`)
  - Creature loot: retail's quest and material drops plus a stock Northrend table (Ymirheim's) for the rest;
    chest loot
  - NPC equipment: stock "Monster -" weapons of the same kind instead of retail's (SD look)
  - Their item icons and models in `patch-Nazjatar.MPQ`
  - all level 80 (bosses 83), Northrend's top like Argus: Nazjatar comes after Kul Tiras and Zandalar. Dekk-Core's
    creatures scale (no levels of their own), so `sql/db-world/extra/[F-160]_retail_levels.sql` only sets them to 70 / 73
  - Osmenite (450) and Zin'anthid (435) drop their materials, with Anchor Weed (herbs) or Platinum Ore (ores) at 4%.
    `sql/db-world/extra/[F-160]_retail_skills.sql` puts retail's (any skill) back. Nothing crafts from them yet
- Terrain, its textures, the WMOs (buildings) and doodads in the tiles; no lights or music
- `[F-160]_map.sql` replaces F-010's Map row with expansion 2 (F-010's says 7: the core refuses expansion 5+ to a 3.3.5
  account) and retail's loading screen
- Graveyards: retail's (TrinityCore's TDB `world_safe_locs`, field graveyards only) with retail's zone links and factions, every graveyard for a zone retail links none to (`[F-160]_graveyard.sql`, made by `tools/races/retail_graveyards.py <TDB world .sql> modpaks`)

### Setup
- Client: WHE-common's `patch-Nazjatar.MPQ` (the creatures' and objects' models, tiles in `World/Maps/Nazjatar`, minimap in `Textures/Minimap/Nazjatar`, art,
  loading screen, world map). Copy it into the client's Data folder as `patch-Nazjatar.MPQ`; don't link it (see F-134:
  reading art through a link from a USB disk hangs loads)
- Server: map 1718's `.map` files and an empty `1718.vmtree` in the worldserver's DataDir, built from those tiles:
  `python tools/models/swap_server_maps.py 1718 <WHE-common>/patch-Nazjatar.MPQ/World/Maps/Nazjatar <DATA_DIR> --new-map`
  (`<DATA_DIR>/dbc` holds `LiquidType.dbc`). Copy `maps/1718*.map` and `vmaps/1718.vmtree` to the server. No mmaps
- Keep it after F-010 in the manifest (its Map row replaces F-010's)

### Considerations
- Tiles: downloaded from wago.tools (`tools/models/wago_folder.py "world/maps/nazjatar/" <dir> --version 12.1.5.70961`,
  without the `_obj1`/`_lod` ADTs) and converted with `tools/models/cata_adt_to_wotlk.py ... --name Nazjatar --wdt` as
  F-155's. Minimap: `tools/models/mop_minimaps.py <tiles> Nazjatar <WHE-common>/patch-Nazjatar.MPQ --source "nazjatar"
  --version 12.1.5.70961`
- Art: as F-155's (`tools/models/mop_assets.py modpaks/F-160_nazjatar <stage> --common-out <WHE-common>/patch-Nazjatar.MPQ
  --version 12.1.5.70961 --tiles ... --fetch --convert`, `wmo_mop_fixups.py`, `wmo_collide_detail.py`, `--install`,
  `mop_m2_env.py`, `mop_m2_nobatch.py`)
- Areas: `tools/races/retail_zones_port.py` (its docstring has the command), from wago.tools' AreaTable of
  12.1.5.70961. Area bits above 4095 need a core from 2026-11-23 on to count as explored
- World map: `tools/models/retail_map_art.py <csv dir> <UiMap> <name> <WHE-common>/patch-Nazjatar.MPQ`, then
  `tools/models/retail_map_overlays.py` (its docstring lists the tables) for UiMap 1355 Nazjatar
- 10 file ids the tiles name (doodads) aren't in the listfile or downloadable at 12.1.5.70961; they're written as `unknown\<id>` and not drawn
- Most of the zone is under water: 3.3.5a swims there, there's no breathing aura
- The `1718.vmtree` is empty, so nothing blocks line of sight and the server doesn't know the buildings' floors: a
  creature or `.tele` target on a floor stands on it only client-side
- Not ported to the 32-bit flavour
