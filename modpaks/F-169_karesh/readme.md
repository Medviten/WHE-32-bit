# mod-worgoblin-high-elf
## F-169_karesh

### Features
- K'aresh (The War Within's map 2738) as its own map, directory `Karesh` (`dbc/[F-169]_map.sql`: expansion 2, no
  loading screen yet), `.tele Karesh`
- Creatures from TrinityCore's retail TDB (1210), which has only a handful there, made by
  `tools/races/legion_world_port.py <tdb pickle> <retail CSVs> modpaks/F-169_karesh --map 2738 --tdb ""`
  (`zz_[AUTO,F-169]_world_*.sql`, `dbc/[F-169]_world_*.sql`): 15 creature spawns (the Tazavesh town services, Om,
  Zo, Warpweaver Lo, Slateback Alpha, Thorntail Matriarch, ...)
  - levels: 80
  - No scripts, quests, gossip or vendor wares. NPCs in retail's dressed (HD) looks show as a stock NPC of their race

### Setup
- Client: WHE-common's `patch-Karesh.MPQ` (tiles, models). Copy it into the client's Data folder as
  `patch-Karesh.MPQ`; don't link it (see F-134)
- Server: map 2738's `.map` files (from the tiles, `swap_server_maps.py 2738 ... --new-map`) in the worldserver's
  `maps/`
- K'aresh is not in F-164's seamless ocean: it is another world
