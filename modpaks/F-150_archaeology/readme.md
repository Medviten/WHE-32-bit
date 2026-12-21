# mod-worgoblin-high-elf
## F-150_archaeology

### Features
- Cataclysm's Archaeology, ported from the 4.0.6a client DBCs by `tools/races/cata_archaeology_port.py` (regenerate
  the files with it rather than editing them), with the server side in azerothcore-wotlk-256-bit (see Core patch)
- The research tables 3.3.5a doesn't have, in Cataclysm's layout: 9 races (ResearchBranch), 133 artifacts
  (ResearchProject, 32 rare) and 184 dig sites (ResearchSite) with their outlines (QuestPOIBlob / QuestPOIPoint)
- Skill 794 Archaeology, a secondary skill every race and class can learn, ranks 75 to 525; the seven Archaeology rank
  spells, Survey and the 133 solve spells
- The nine fragment currencies (category 82, Archaeology). 3.3.5a currencies are items, so each has one: items
  190384-190401 (190000 + the currency id), known-currency bits 30-38
- The artifacts and keystones: 141 Cataclysm items (item_template and Item.dbc), with their displays
- Dig sites as in Cataclysm (the 4.3.4 TrinityCore's rules and TDB data): four per continent, by skill and level
  (Outland from 300, Northrend from 375, Hyjal and Uldum from 475). Survey inside one shows a red, yellow or green
  survey tool pointing at the next find (over 100, 30 and 10 yards away); within 10 yards the find turns up, a chest
  only its surveyor can open: 4-9 fragments, a keystone 4% of the time. Three finds use up a site and another takes
  its place. Finds raise the skill below 50; solving does the rest
- One active artifact per race, from the race's first find on; a rare one is solved once. Solving spends the
  fragments (keystones stand in for 12 each, up to the artifact's sockets) and casts the artifact's spell
- The find chests and survey tools (gameobject_template, loot, GameObjectDisplayInfo 10101-10103 and 10487-10495;
  models from the Open Azeroth dump in WHE-common) and the core's `archaeology_*` world tables. The finds have the
  stock Open lock 1691 instead of Cataclysm's Archaeology lock (a lock type 3.3.5 lacks): AzerothCore opens a chest
  only through its lock, so a lockless find can't be clicked open
- Cataclysm's archaeology trainers (trainer 373 and its seven learn spells, 4.3.4 TDB), one per capital: Doktor
  Professor Ironpants (Ironforge), Harrison Jones (Stormwind's Royal Library), Hammon the Jaded (Darnassus), Stephanie
  Krutsick (Auberdine; Lor'danel is Cataclysm's), Belloc Brightblade (Orgrimmar, by Makaru in the Drag), Otoh Greyhide
  (Thunder Bluff), Adam Hossack (Undercity), Elynara (Silvermoon), Boduro the Seeker (Shattrath), Dariness the Learned
  (Dalaran). Their looks are Cataclysm's displays on stock models, the baked skins in WHE-common
  (`modpaks/F-150_archaeology/Textures/BakedNpcTextures`); Faena Woolybush is left out (a display newer than 4.0.6a)
- City guards point the way, as in Cataclysm: "Archaeology" is the last option of their profession menu (stock's and
  F-029's, which this modpak must load after), with a map point on the trainer and Cataclysm's follow-up text
  (our own where Cataclysm's names another spot or trainer: Darnassus, Orgrimmar, Silvermoon, Shattrath). Not in
  the Exodar (no trainer there). Our npc_text, gossip menu and map point ids are 15000001 and up
- With Open Azeroth (F-010, loaded before this) Quel'Thalas is on Eastern Kingdoms: Elynara and her map point
  follow its move (F-010's shift, when its Silvermoon teleport is on map 0)
- Cataclysm's ids throughout, except spell icons: other modpaks use Cataclysm's SpellIcon ids for other icons, so the
  new ones are 15000001 and up

### Requirements
- DBCTool with the research tables' metas (`meta/research*.meta.json`, `meta/questpoi*.meta.json`) and a
  `build-dbc.sh` that exports tables 3.3.5a lacks (2026-11-27 on)
- F-016_mod-dark-iron-dwarf from 2026-11-27 on: its racial skill moved from 794 to 2597. Dark Iron characters made
  before get their racials back at login and keep 794 as Archaeology (it can be unlearnt)
- WHE-common's icons (`patch-A.MPQ/Interface/Icons`, from the Cataclysm client)

### Core patch
`patches/core/archaeology.patch`: the server side (`src/server/game/Skills/Archaeology.*`, after the 4.3.4
TrinityCore's): the `archaeology_*` world tables this modpak fills, the characters' sites, projects and solved artifacts
(`character_archaeology_*`), Survey's script (`spell_archaeology_survey`) and five messages for the
wowdecomp-256-bit client (0x527-0x52B: state, solve, complete, history). It does nothing while the world tables are
empty, so it has no setting.

`patches/core/item-required-skill.patch`: AzerothCore takes an item's `RequiredSkill` only below `MAX_SKILL_TYPE`
(789), so it dropped Archaeology (794) from the MoP and Cataclysm items that need it, with an error each. The patch
checks that SkillLine.dbc has the skill instead. No setting; build-patch.sh includes it while F-150 is in the manifest.

### Known Issues
- The UI (the Archaeology frame, `/archaeology`, and dig sites on the world map) needs wowdecomp-256-bit's client
  and WHE-common's FrameXML. Untested in game
- Survey's effect is a dummy (Cataclysm's effect 105, survey, summons a gameobject in 3.3.5a); the core's script does
  the survey
- The four dig sites Cataclysm never used (Quel'Dormir Gardens, Nar'shola, Biel'aran Ridge, Grim Batol: not in the
  4.3.4 TDB) have no server data, so they never come up
- The rewards' mount, pet and toy spells aren't ported (nor their creatures), so those items don't do anything yet
- The 7 dig sites in Southern Barrens and the Cape of Stranglethorn are on the Barrens and Stranglethorn maps (no
  modpak has those Cataclysm zones)
- Terrain (checked 2026-11-28 against the test client's Eastern Kingdoms and Kalimdor tiles, a 15-yard grid inside
  each outline; Outland and Northrend are stock, as in Cataclysm): all 126 sites there have ground, mostly in their
  zone. Partly under water: lake, swamp and shore sites (Sunken Temple, Misty Reed, Nazj'vel, Ruins of Stardust, Ruins of
  Arkkoran, Ethel Rethor, Oneiros, River Delta and others), and Slitherblade Shore entirely (stock's Desolace coast
  there is sea too). The three Vashj'ir sites are on the sea floor, as in Cataclysm. Grim Batol's ground has Wetlands'
  area ids, not Twilight Highlands'. The server picks each find's spot on dry ground when it can
- 256-bit only so far
