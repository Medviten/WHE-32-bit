// The mirrors Narkk sells in Booty Bay: using one turns its world's phase aura on or off.
// Magic Mirror (modpak F-161, item 1619000, spell 14999018): Turtle World, aura 14999017.
// Cataclysm Mirror (modpak F-153, item 1539000, spell 14999019): Cataclysm World, aura 153001.
// Forever Mirror (modpak F-173, item 1739000, spell 14999021): Forever World, aura 14999020.
// Without the modpak in the manifest its item and spell do not exist and nothing happens.
// The worlds exclude each other: both swap the same continents, so together they would make a patchwork of tiles.

#include "Player.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include <utility>

namespace
{
    // Mirror spell -> the world aura it turns on or off
    std::pair<uint32, uint32> const Mirrors[] = { { 14999018, 14999017 }, { 14999019, 153001 }, { 14999021, 14999020 } };

    uint32 MirrorAura(uint32 spellId)
    {
        for (auto const& [spell, aura] : Mirrors)
            if (spell == spellId)
                return aura;
        return 0;
    }

    class spell_whe_magic_mirror : public SpellScript
    {
        PrepareSpellScript(spell_whe_magic_mirror);

        void HandleDummy(SpellEffIndex /*effIndex*/)
        {
            Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
            uint32 aura = MirrorAura(GetSpellInfo()->Id);
            if (!player || !aura)
                return;

            if (player->HasAura(aura))
                player->RemoveAurasDueToSpell(aura);
            else
            {
                for (auto const& [spell, other] : Mirrors)
                    player->RemoveAurasDueToSpell(other);
                player->CastSpell(player, aura, true);
            }
        }

        void Register() override
        {
            OnEffectHit += SpellEffectFn(spell_whe_magic_mirror::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
        }
    };
}

void AddSC_magic_mirror()
{
    RegisterSpellScript(spell_whe_magic_mirror);
}
