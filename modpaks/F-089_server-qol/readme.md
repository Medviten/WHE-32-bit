# mod-worgoblin-high-elf
## F-089_server-qol

### Features
- No fatigue in deep water (core patch; `DisableFatigue = 0` turns it off)
- New pet spells that need a target (Firebolt, Bite, Claw, ...) start on autocast, as on retail, so a new imp attacks when told to (core patch; `PetAutocastNewSpells = 0` turns it off)
- Higher limits on the `.modify speed` commands, `.modify mount` and `.modify scale` (core patch)
- Death knight Bloodworms stay defensive instead of pulling every mob in range (core patch)
- The death knight's Ebon Gargoyle no longer pulls every mob in range either (core patch)
- Achievement progress is saved for criteria ids above 65535, which the exploration achievements in the WHE modpaks use (core patch)
- Creature and gameobject spawn ids may pass 16777215, which modpak guid blocks from F-168 on need (core patch)
- The minimum auction deposit is 1 copper instead of 1 silver (core patch; `AuctionHouse.MinimumDeposit = 100` restores stock)
- Every player can use `.gps` (world SQL)
- Mounts are allowed in dungeons and raids, wherever the area counts as outdoors (world SQL)
- A worldserver.conf setting `DBCDir` for the DBC folder, so realms with different DBCs can share one DataDir (core patch; blank keeps `DataDir/dbc`)
- `/follow` works on NPCs and enemy players (client patch)
- No DBC changes and nothing applied by build-dbc.sh, only the core patches, one client patch and two world SQL files

### Core patches
build-patch.sh includes the patches in combined-core.patch while F-089 is in the manifest. To leave one out, delete it from `patches/core`.
- `patches/core/no-fatigue.patch` adds the worldserver.conf setting `DisableFatigue`, with default 1. Set it to 0 for stock behaviour.
- `patches/core/gm-command-limits.patch` raises the highest speed from 50 to 100 for `.modify speed all`, `walk`, `backwalk`, `swim` and `fly` and for `.modify mount`, and widens `.modify scale` from 0.1-10 to 0.001-1000.
- `patches/core/pet-autocast.patch` adds the worldserver.conf setting `PetAutocastNewSpells`, with default 1. AzerothCore's imp never melees: it attacks only by autocasting Firebolt, and stock learns every pet spell with autocast off, so a new imp ignores Attack. Spells a pet already knows keep their saved setting (right-click to change it). Set it to 0 for stock behaviour.
- `patches/core/auction-min-deposit.patch` adds the worldserver.conf setting `AuctionHouse.MinimumDeposit`, in copper, with default 1. Stock raises every auction deposit below 1 silver to 1 silver, so a stack of cheap items costs more to list than it sells for. The setting is scaled by `Rate.Auction.Deposit` like the deposit itself. The client's auction window shows its own 1 silver minimum: a client with the matching change (wowdecomp-256-bit from 2026-11-30 on) shows the real deposit, an older one shows 1 silver for deposits below that. Set it to 100 for stock behaviour.
- `patches/core/dbc-dir.patch` adds the worldserver.conf setting `DBCDir`, with default "" (blank). The server reads its DBCs from there instead of `DataDir/dbc`; everything else in DataDir (maps, vmaps, mmaps, Cameras) stays shared. Realms whose only difference is their DBCs can then use one DataDir: give each realm its own `DBCDir`, and point build-dbc.sh's `SERVER_DBC` for that realm at the same folder. Blank keeps stock behaviour.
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
- `sql/db-world/base/[F-089]_dungeon_mounts.sql` sets `allowMount` to 1 for every `instance_template` row, so mount spells no longer fail with "You can't mount here" in dungeons and raids. Indoor areas (WMO interiors) still refuse mounts, as in the open world, through the client's and the core's indoors checks. Keep F-089 after every modpak that adds `instance_template` rows (F-137, F-161, ...) so the update covers them. Delete the file for stock behaviour; the worldserver reads `instance_template` at startup only, so a restart is needed either way.
