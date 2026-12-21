# mod-worgoblin-high-elf
## F-151_cata-languages

### Features
- Cataclysm's and retail's languages, ported from the 4.0.6a client DBCs and retail's DB2 tables by
  `tools/races/cata_languages_port.py` (regenerate the files with it rather than editing them), all under retail's ids
- Characters start with their race's language besides Common or Orcish. Existing ones get it at their next login:

  | Language | Races |
  | --- | --- |
  | Gilnean, Goblin | Worgen (F-024), Goblin (F-023) |
  | Pandaren | Alliance and Horde Pandaren (F-020, F-021) |
  | Shalassian | Nightborne (F-034) |
  | Vulpera | Vulpera (F-019) |
  | Hara'ni | Haranir (F-098, F-099) |
  | Dwarven, Taurahe, Thalassian, Gnomish, Troll, Draenei | Dark Iron Dwarf, Highmountain Tauren, Void Elf, Mechagnome, Zandalari Troll, Lightforged Draenei |
  | Draconic, Titan | Dracthyr (F-073, F-074), Earthen (F-038, F-039) |

- Furbolg and Earthen, which retail characters learn in game, have no source here except `.learn`
- `.learn` teaches the new languages to any race (Gilnean to races 1-11, Goblin to those and Worgen): Goblin 69269,
  Gilnean 69270, Pandaren 108127, Shalassian 262439, Vulpera 316614, Furbolg 400307, Earthen 421782, Hara'ni 1282215
- Retail's NPC languages, for scripts: Sprite, Shath'Yar, Nerglish, Moonkin, Nerubian, Tongues of Sanctuary
- Players who don't know a language see it garbled with its own words (LanguageWords). Retail draws Furbolg and Earthen
  as glyphs and has no words for them; here they show as the Basic Cypher's dots and circles
- A race whose modpak isn't built gets no rows (its race mask would be 0, which means every race)

### Requirements
- `patches/core/cata-languages.patch` and a recompile: AzerothCore's languages are a table in the core, and chat in a
  language it doesn't know is refused. The 256-bit core has it. A core built with the older patch (Gilnean and
  Goblin only) needs the new one
- DBCTool with `meta/languagewords.meta.json` (2026-11-28 on). The baseline dump has no LanguageWords table, so this
  modpak creates it with stock's words in it
- F-005_mod-azerothcore-high-elf and F-007_mod-maghar from 2026-11-28 on: their racial skills moved from 791 and 792 to
  871 and 2598. Characters made before keep working: the server drops the old ids at login and gives them the new ones

### Known Issues
- Gilnean and Goblin are tested in game, the others not yet
- `creature_text`.`Language` is a signed TINYINT, so languages above 127 don't fit in it; broadcast texts and C++ do
- Left out: the Zereth Mortis ciphers, which retail draws as pictures
- 256-bit only so far
