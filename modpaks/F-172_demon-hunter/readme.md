# mod-worgoblin-high-elf
## F-172_demon-hunter

Work in progress, untested in game. Ported from a Korean Demon Hunter package
(`References/DemonHunter-koKR`) by `tools/races/dh_class_port.py`.

### Features
- The Demon Hunter as a playable class with retail's class id, 12
- A hero class like the Death Knight: it starts at a higher level (`StartDemonHunterPlayerLevel`, 55 for now) and follows
  the Death Knight's character creation rules
- Night Elves, Blood Elves and the other elf races can be Demon Hunters; with F-002_mod-arac, every race

- Starts at level 55 on Shattrath's Terrace of Light, whatever the race (`variables.sql` holds the spot)
- Three talent trees (Path of the Gaze, Path of the Blade, Path of the Hunter) of 61 talents, and 19 abilities with ranks
  up to level 80 from Demon Hunter trainers: at the start, and next to the rogue trainers of Darnassus and Silvermoon
- Energy as its resource, the Rogue's spell family, leather and one-handed weapons, dual wield

### Data
`tools/races/dh_class_port.py` writes the `[F-172]_` files of `dbc/` other than charbaseinfo, charstartoutfit and
game_tables, `sql/db-world/base/[F-172]_demon_hunter_spells.sql` and `spell-ids.txt` (package spell to spell here).
Regenerate them with it rather than editing them. English text is in `tools/races/dh_class_port_text.tsv`.
- Abilities recreating a retail one take its retail spell id at their first rank (Demon's Bite 162243, Fel Rush 195072,
  Eye Beam 198013, ...). Later ranks, talents and triggered spells take WHE ids 14999100-14999499
- Class skill line: retail's 1848. Talent tree skill lines 9001-9003, SkillLineAbility 52001+, SkillRaceClassInfo 1300+,
  talents and tabs keep the package's ids (2300-2360, 412-414); icons are retail FileDataIDs
- The game tables get class 12 rows copied from the Rogue's
- Left out: the package's replacement Night Elf models and its AnimationData renames (342-372, poses for
  Metamorphosis, glide and double jump), the Illidari Visage morph, the level 80 warglaives and its character-database
  triggers (replaced by `playercreateinfo_skills`)
- `[F-172]_class_masks.sql` (not generated) opens the shared skills to the class: languages, racials, professions, Defense,
  Unarmed, Cloth and its own weapons and armor. Stock rows for "every class" only list the stock ones. It follows the Rogue
- The baseline abilities are on the talent tree skill lines, so the spellbook has a tab per tree (`ABILITY_TREES` in the
  tool). Demon's Bite, Fel Rush, Double Jump and Glide are learned with their line, at the start

### Core patch
`patches/core/demon-hunter.patch` needs F-171_custom-class-support's patch before it. build-patch.sh includes it in
combined-core.patch while F-172 is in the manifest.
- `CLASS_DEMON_HUNTER = 12` in F-171's custom class block, playable, a hero class, with the Rogue's dodge, parry and miss
  values
- A worldserver.conf setting `StartDemonHunterPlayerLevel`, default 55. The other hero class settings are shared with the
  Death Knight: `HeroicCharactersPerRealm` (counted per class), `CharacterCreating.MinLevelForHeroicCharacter`,
  `StartHeroicPlayerMoney`
- Retail's class colour (A330C9) in GM name tags, and the class name in `.pinfo`

### Playerbots patch
`patches/playerbots/demon-hunter.patch`: random bots are never created as Demon Hunters, since the bot AI has no
strategies for the class yet. Applies with or without F-100_hero_class's playerbots patch before it.

### Client files
- The icons, spell effects, sounds and the Metamorphosis model are in WHE-common's `modpaks/F-172_demon-hunter/`, which
  deploy-dbc.sh copies into the realm patch while F-172 is in the manifest
- `interface/Interface`: copy it into your patch folder, or client root for the addon, then add this line to
  `Interface/GlueXML/GlueXML.toc`, above the `GlueLocalizationPost.xml` line (after F-100's line if you have it):

```text
DemonHunter_CharacterCreate.lua
```

  - `Interface/GlueXML/DemonHunter_CharacterCreate.lua`: the class's button and texts in Character Creation. It goes above
    the top row's right end, as F-100's Hero goes above its left end
  - `Interface/AddOns/DemonHunterClass`: the class colour and icon cell the stock frames look up

### Known Issues
- Untested in game
- No key binding for Double Jump and Glide: the package rebinds Space in FrameXML's Bindings.xml, left out here. Put them
  on the action bar
- The trainers in Darnassus and Silvermoon stand a few yards from the rogue trainer, unchecked for walls

### Considerations
- Keep it after F-171_custom-class-support, the race modpaks and F-002_mod-arac in the manifest
