# mod-worgoblin-high-elf
## F-176_deeprun-tram-doorways

### Features
- Walk into and out of the Deeprun Tram from Stormwind and Ironforge without a loading screen
- The swirling portals in the entrance corridors are gone, on both sides

### How it works
Blizzard built the same entrance corridor twice at each end: once in the city and once in the tram's map (369), each
with a copy of the room beyond it. The copies match to about a hundredth of a yard, but lie at different angles
(231.5 degrees at Stormwind, 279.25 at Ironforge). Halfway down the corridor mod-seamless-ocean moves the player to the
same spot in the other copy and turns them to match (`seamless_doorway`). Going in switches near the station end of the
corridor and coming out near the city end, so standing still never bounces you.

- The client reads the other map's files ahead when you come within 100 yards, but still builds that map in one go at
  the switch, so expect a short hitch there
- The stock area triggers stay for whoever the doorway doesn't take: ghosts, playerbots walking on their own and
  characters in a vehicle still get the usual teleport. Playerbots in your group within 60 yards come along with you
- The transform was fitted with `Subway.wmo` against Open Azeroth's `Stormwind.wmo` and the stock `Ironforge.wmo`

### Setup
- Server: mod-seamless-ocean with doorways and a core whose `Map::SeamlessTransfer` takes a turn (the module's
  `patches/core/seamless-ocean.patch`); needs a recompile
- Client: **every player needs the matching wowdecomp client before this goes live.** An older one rejects the message
  and stays in the wrong map
- Client files: `World/wmo` in WHE-common's `modpaks/F-176_deeprun-tram-doorways` (`deploy-dbc.sh` copies them). The
  Stormwind file is Open Azeroth's; with stock Stormwind, make one from the stock file with
  `tools/models/wmo_hide_doodad.py ROOT.wmo OUT.wmo instanceportal_white -442.56 376.61 -13.97`, or the city won't load

### Considerations
- Untested in game
- On a realm without this modpak, don't ship the client files: the portal would work but be invisible
- F-164 is not required; the two share only the module
