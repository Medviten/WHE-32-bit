# mod-worgoblin-high-elf
## F-165_client-performance

### Features
- Fewer stutters when a crowd or a new zone streams in: in play, a frame spends at most 3 ms finishing files that
  were read in the background (models, textures, terrain tiles); the rest wait, in order, for the next frame. A stock
  client finishes everything at once, up to 100 ms, which gave single frames of 10+ ms
- Faster arrival after a teleport, boat or zeppelin: every missing terrain tile in view is requested at once, nearest
  first, instead of one tile at a time with a wait after each
- Files are read by 3 threads instead of 1, and those threads and the game wake as soon as a file is queued or read,
  instead of checking once per timer tick (up to ~16 ms on Windows)
- With the mouse still over the world, the object under it is looked up 60 times a second instead of every frame (it
  traces models triangle by triangle, 0.2-0.5 ms a frame in a crowd). A mouse move or aiming a spell looks again at
  once, and a click always does its own lookup
- Loading screens and anything the game must wait for keep the stock behaviour
- Client patch only: no server change, nothing goes through build-dbc.sh, and it works on any server

### Settings
| CVar | Default | Stock value | What it does |
| --- | --- | --- | --- |
| `asyncFrameBudget` | `3` | `0` | Most milliseconds a frame in play spends finishing loaded files |
| `asyncReaders` | `3` | `1` | Threads reading files from disk, 1 to 8 (restart to apply) |
| `worldPickRate` | `60` | `0` | Times a second the world under a still mouse is looked up again |

For example `/console asyncFrameBudget 0` turns the limit off for comparison.

### Credits
Ported from SLADJANDROO's [WraithEngine x64](https://github.com/SLADJANDROO/WraithEngine-x64) (load budget, tile
requests, world pick reuse, extra readers). Their reports measured the worst loading frame dropping from 11.3 to
3.6 ms, on their Vulkan client. Their other changes (hidden-creature occlusion, instanced model pieces, render and
present threads) need their Vulkan renderer and aren't included.

### Client patch
`patches/client/client-performance.patch` applies to the original wowdecomp (moostigre's);
[wowdecomp-256-bit](https://github.com/Medviten/wowdecomp-256-bit) already includes it. It changes
`Engine/Source/Services/AsyncFile.cpp/.h`, `WoW/Source/Client.cpp`, `WoW/Source/Client_CVar.cpp`,
`WoW/Source/LoadingScreen.cpp`, `WoW/Source/Ui/WorldFrame.cpp` and `WoW/Source/WorldClient/Map.cpp`.
