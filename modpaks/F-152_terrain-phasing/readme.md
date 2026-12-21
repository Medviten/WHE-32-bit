# mod-worgoblin-high-elf
## F-152_terrain-phasing

### Features
- Cataclysm-style terrain swaps: for players (and creatures) in a phase, another map's tiles replace a map's own, on
  the client (terrain and minimap) and the server (heights, water and lava, and pathing on a swap navmesh if there is
  one). Nothing changes for anyone else
- Swaps by zone phase: F-013's `phase_definitions.terrainswapmap` (used by F-102, the Lost Isles)
- Swaps by phase aura, map-wide: the `terrain_swap_phase` table names a map, phase bits and the swap map. Give a spell
  the phase aura (261) with the misc value 1 plus those bits, and its target sees and walks the swap map's tiles
  everywhere on that map, while still seeing everyone in phase 1 (used by F-153, the Cataclysm world)
- Several swaps at once: the zone's first, then the map-wide ones by `priority`; where two have a tile, the first wins.
  The client takes up to 8
- No new terrain of its own: other modpaks ship the swap maps

### Requirements
- F-013_zep-goblin-start's core patch, which adds PhaseMgr, compiled in (its `GoblinStartZone.Enable` can stay off for
  aura swaps)
- `patches/core/terrain-phasing.patch` and a recompile. It applies after F-013's patch, and F-102's and F-134's rely
  on it. Turn it on with `TerrainPhasing.Enable = 1` in worldserver.conf (the patch's default)
- `sql/db-world/base/[F-152]_terrain_swap_phase.sql` (the table; other modpaks fill it)
- A client that draws the swaps: this project's client, or `patches/client/terrain-swap.patch` for
  [Saty's wowdecomp](https://github.com/moostigre/wowdecomp). Other clients keep the normal terrain

### Making a swap map
- A `Map.dbc` row for it (never entered: no instance type), its tiles in `World/Maps/<Swap>/<Swap>_<x>_<y>.adt` with
  `<Swap>.wdt` listing them (`tools/models/swap_wdt.py` writes it from the tiles and the base map's WDT), and its
  minimaps as `Textures/Minimap/<Swap>/map<x>_<yy>.blp` (with md5translate rows for Saty's client)
- Cataclysm's split tiles convert with `tools/models/cata_adt_to_wotlk.py`
- The server's terrain: `tools/models/swap_server_maps.py <swap id> <tile dir> <DataDir> --base-map <map>` writes
  `maps/<swap><y><x>.map`; `--stage-navmesh` prepares a swap navmesh build
- `tools/models/swap_tile_models.py` lists the models and buildings the tiles place that the client lacks

### How it works
The server sends the swaps after the phase in `SMSG_SET_PHASE_SHIFT`, as (swap map, base map) pairs. Stock clients
read only the phase, and F-102's older client only the first pair. The client reads every tile a swap map's WDT has
from the swap map's folder while on the base map, reloads the tiles it already had, and clears the swaps when a map
loads (the server sends them again). On the server, a swap map's `.map` files overlay the base map's grids for
anything whose phase mask resolves to that swap, and its navmesh is used where it covers the path.

### Known Issues
- Line of sight and collision with buildings use the base map's vmaps in every phase
- The minimap keeps the tiles it has already drawn until the player moves on to another tile
- GMs (`.gm on`) see every phase, on the base terrain
