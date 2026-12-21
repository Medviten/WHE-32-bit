# mod-worgoblin-high-elf
## F-171_custom-class-support

### Features
- Room for classes past the stock ones: class ids up to 31 (stock 11)
- Hero classes besides the Death Knight: a class modpak can make its class start at a higher level and follow the Death
  Knight's character creation rules
- No DBC changes and nothing applied by build-dbc.sh, only a core patch. On its own it changes nothing for the stock
  classes

### Core patch
`patches/core/custom-class-support.patch` applies to AzerothCore on the `whe-patch-base` tag. build-patch.sh includes it
in combined-core.patch while F-171 is in the manifest.
- `MAX_CLASSES` goes from 12 to 32. Every class mask is 32 bits, and bit 31 is the sign of the int32 ones (where -1 means
  all classes), so 31 is the highest class id that needs no change to any mask, DBC or table. Going past it would need
  wider masks, as the 256-bit race masks did
- A block after `MAX_CLASSES` in `SharedDefines.h` is where a class modpak adds its class. Its patch declares the class id
  there (outside the `Classes` enum) and extends three hooks, so class patches don't depend on each other's edits:
    - `CLASSMASK_CUSTOM_PLAYABLE`: the playable classes past the stock ones, part of `CLASSMASK_ALL_PLAYABLE`
    - `IsHeroClass()`: the Death Knight in stock
    - `GetStatTemplateClass()`: the stock class whose dodge, parry and miss values the class uses, as those tables only
      hold the stock classes. A class without one uses the Warrior's
- The Death Knight checks that are really hero-class rules use `IsHeroClass()`: the start level
  (`Player::GetClassStartLevel`, also used by `.reset level` and the startup check of the level stats), the heroic
  starting money and food, `HeroicCharactersPerRealm`, `CharacterCreating.MinLevelForHeroicCharacter` and the intro
  cinematic. Death Knight mechanics stay its own: Ebon Hold, runes, sigils and relics, its taxi nodes and talent points
- `HeroicCharactersPerRealm` counts the characters of the class being created, so a Death Knight doesn't use up the slot
  of another hero class

### Considerations
- Keep it before the class modpaks that use its block in the manifest (F-172). F-100's Hero class (id 10, a slot stock
  leaves free) doesn't need it
- A new class still needs its ChrClasses row and the 100 rows per class of the `gt*` stat tables, which a class modpak
  brings
