# mod-worgoblin-high-elf
## F-089_server-qol

### Features
- No fatigue in deep water (core patch; `DisableFatigue = 0` turns it off)
- Higher limits on the `.modify speed` commands, `.modify mount` and `.modify scale` (core patch)
- Up to 255 characters per realm (core patch)
- Death knight Bloodworms stay defensive instead of pulling every mob in range (core patch)
- The death knight's Ebon Gargoyle no longer pulls every mob in range either (core patch)
- Achievement progress is saved for criteria ids above 65535, which the exploration achievements in the WHE modpaks use (core patch)
- Every player can use `.gps` (world SQL)
- `/follow` works on NPCs and enemy players (client patch)
- No DBC changes and nothing applied by build-dbc.sh, only the core patches, one client patch and one world SQL file

### Core patches
build-patch.sh includes these patches in combined-core.patch while F-089 is in the manifest. To leave one out, delete it from `patches/core`.
- `patches/core/no-fatigue.patch` adds the worldserver.conf setting `DisableFatigue`, with default 1. Set it to 0 for stock behaviour.
- `patches/core/gm-command-limits.patch` raises the highest speed from 50 to 100 for `.modify speed all`, `walk`, `backwalk`, `swim` and `fly` and for `.modify mount`, and widens `.modify scale` from 0.1-10 to 0.001-1000.
- `patches/core/character-limit.patch` raises the highest `CharactersPerRealm` and `HeroicCharactersPerRealm` from 10 to 255. Without it, a higher value is rejected at startup and the default is used. Both settings keep their defaults, so set them in worldserver.conf, along with a `CharactersPerAccount` at least as high. The client must accept more than 10 characters, as [this project's client](https://github.com/Medviten/wowdecomp-256-bit) does.
- `patches/core/bloodworms-defensive.patch` fixes a stock bug: Bloodworms were meant to be defensive since 2017, but the guardian setup made them aggressive again right after, so they attacked any hostile creature in aggro range. They still attack the death knight's target and whatever attacks them or the death knight. No setting.
- `patches/core/gargoyle-no-aggro.patch` fixes a stock bug of the same kind: once the Ebon Gargoyle's target died while it was still in combat, the gaze logic made it aggressive, so it attacked any hostile creature in aggro range. It no longer aggroes on its own; it still attacks the death knight's target and whatever is already fighting it. No setting.
- `patches/core/achievement-criteria-ids.patch` fixes saving achievement progress for criteria ids above 65535. Stock keeps `character_achievement_progress.criteria` as a smallint, so the server could not save progress on the WHE exploration achievements' criteria (ids from 161000) and logged "Out of range value for column 'criteria'". The patch adds a characters-DB update that widens the column to INT UNSIGNED and reads it as such. No setting.

### Client patch
`patches/client/follow-any-unit.patch` applies to the original wowdecomp (moostigre's);
[wowdecomp-256-bit](https://github.com/Medviten/wowdecomp-256-bit) already includes it. It changes
`CGUnit_C::IsValidFollowTarget` in `WoW/Source/Object/ObjectClient/Unit_C.cpp` only: the stock client lets you follow
players only, and only friendly ones of your own faction. With the patch any unit can be followed: NPCs, hostile ones
included, and enemy players. A unit under someone's control (mind control, a possessed pet) still can't be. The server
needs no change, as following is client-side movement.

### World SQL
- `sql/db-world/base/[F-089]_gps_command.sql` sets the `command` table's security for `gps` to 0, so every player can use `.gps`. The core already gives players its RBAC permission (505), but the table row (security 1, moderator) overrides it when commands load. The command shows the position, map, zone and area ids of you or your target; with nothing selected, `.gps <name>` also shows where any online player is, so players can find each other anywhere. Delete the file on a server where that matters.
