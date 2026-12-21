# mod-worgoblin-high-elf
## F-174_talent-specs

### Features
- Up to 8 talent specializations instead of 2. The worldserver.conf setting `TalentSpecs.Max` (2-8) sets how many a character can have
- Past dual spec, a class trainer's "Purchase a Dual Talent Specialization" option sells one more spec at a time, at the same price and level (`MinDualSpecLevel`). It then reads "Purchase a Talent Specialization (3 of 8)"
- Each spec has its own talents, glyphs and action bars, like the stock two. A new spec starts with the current action bars and no glyphs
- The talent frame has a tab for every spec, with spec 3-8's "Activate" button and `/usetalents 3`-`8` working like the stock two
- Needs the core patch, a recompile, a client with the client patch, the interface patch, and this modpak's DBC rows

### How it works
Switching specs is a spell cast: stock 63645 "Activate Primary Spec" and 63644 "Activate Secondary Spec" carry `SPELL_EFFECT_TALENT_SPEC_SELECT` with the spec number as its value. `dbc/` adds six clones of 63644 for specs 3-8, **14999418-14999423** "Activate Third Spec" ... "Activate Eighth Spec", plus their spellbook (SkillLineAbility) rows. The core teaches a spec's spell when the character gets the spec, and the client casts it from the talent frame. The ids are fixed in both, so don't move them.

The server already sends every spec in `SMSG_TALENTS_INFO`, one byte for the count. Which specs a spell or talent belongs to is an 8-bit mask, so 8 is the most this works for without changing how characters are saved. No database change is needed: `character_action`, `character_glyphs` and `character_talent` already key on the spec.

### Core patch
`patches/core/talent-specs.patch` raises `MAX_TALENT_SPECS` from 2 to 8 and adds `TalentSpecs.Max`, which defaults to 8 in the patch. Set it to 2 for stock dual spec. The setting is reloadable. Lowering it doesn't take specs away from characters that have them; it only stops sales. It also:
- Lets the dual spec gossip option sell specs 3-8 (`PlayerGossip.cpp`)
- Copies the action bars into every new spec, not only spec 2, and teaches or removes the spec 3-8 spells (`Player::UpdateSpecCount`)
- Fixes `Player::ActivateSpec` letting a spec one past the last through

The default branch of [azerothcore-wotlk-256-bit](https://github.com/Medviten/azerothcore-wotlk-256-bit) already includes this patch, with `TalentSpecs.Max = 2`.

Playerbots need no patch: bots only ever use specs 1 and 2.

### Client patch
`patches/client/talent-specs.patch` applies to the original wowdecomp (moostigre's); [wowdecomp-256-bit](https://github.com/Medviten/wowdecomp-256-bit) already includes it. The stock client keeps 2 talent groups and trusts the server's count, so **a stock client crashes or misbehaves once a character on it has a third spec**, or when it inspects someone who has one. With `TalentSpecs.Max` above 2, every player needs the patched client. The patch:
- Keeps 8 talent groups (and 8 for inspected players), and never more than that, whatever the server sends
- Lets `SetActiveTalentGroup(3)` to `(8)` cast the spec 3-8 spells

### Interface patch
`patches/interface/talent-specs.patch` changes the talent frame (`Interface/AddOns/Blizzard_TalentUI`): tabs for specs 3-8 ("Third Talents" ... "Eighth Talents", English only), placed between spec 2 and the pet tab, closer together once there are more than 3 specs. It also sets `MAX_TALENT_GROUPS` to 8 and adds spec 3-8 to `TALENT_SORT_ORDER` and `TALENT_ACTIVATION_SPELLS` for other add-ons. With 2 specs the frame looks and works as stock.

To install it, extract the stock `Interface/AddOns/Blizzard_TalentUI/Blizzard_TalentUI.lua` and `.xml` from your client (`Data/enUS/patch-enUS-3.MPQ` on a patched client), put them in the same paths in your patch folder, and apply the patch from that folder's root:

```text
git apply --ignore-space-change --ignore-whitespace talent-specs.patch
```

WHE-common's `patch-A.MPQ` already has the patched files.

### Limitations
- The gossip option and spec names past 2 are English only
- Add-ons that assume 2 specs (talent or gear-set switchers) only see the first two
- A 32-bit flavour (WHE-32-bit) doesn't exist yet
