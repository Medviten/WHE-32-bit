#include "worgoblin_loader.h"
#include "Chat.h"
#include "Formulas.h"
#include "Group.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Config.h"

// Module-wide scripts. Scripts that belong to one modpak live in src/modpaks/<modpak>/ (see ModpakScripts.h) and are
// registered from worgoblin_loader.h.
class worgoblin : public PlayerScript {

public:
    worgoblin() : PlayerScript("worgoblin") { }

    void OnPlayerLogin(Player* player) override
    {
        if (sConfigMgr->GetOption<bool>("Announce.enable", true))
            ChatHandler(player->GetSession()).SendSysMessage("This server is running the Worgoblin and High Elf modules.");
    }
};

// Kills of opposing-faction guards and elites reward honor, like a player kill of the same level would (shared over
// the group as kill XP is). Stock only rewards honor for racial leaders, which this leaves to the core.
class player_honor_guards_elites : public PlayerScript
{
public:
    player_honor_guards_elites() : PlayerScript("player_honor_guards_elites") { }

    void OnPlayerCreatureKillCredit(Player* player, Creature* killed) override
    {
        if (!sConfigMgr->GetOption<bool>("Worgoblin.Honor.GuardsAndElites", true))
            return;

        if ((!killed->IsGuard() && !killed->isElite()) || killed->IsRacialLeader() || killed->HasNoPVPCreditAura()
            || killed->GetCharmerOrOwnerGUID().IsPlayer() || killed->GetMap()->IsBattlegroundOrArena())
            return;

        FactionTemplateEntry const* faction = killed->GetFactionTemplateEntry();
        uint32 enemyTeamMask = player->GetTeamId() == TEAM_ALLIANCE ? FACTION_MASK_HORDE : FACTION_MASK_ALLIANCE;
        if (!faction || !(faction->ourMask & enemyTeamMask))
            return;

        std::vector<Player*> rewarded;
        if (Group* group = player->GetGroup())
        {
            for (GroupReference* itr = group->GetFirstMember(); itr; itr = itr->next())
                if (Player* member = itr->GetSource())
                    if (member->IsAlive() && member->IsInMap(killed) && member->IsAtGroupRewardDistance(killed))
                        rewarded.push_back(member);
        }
        else if (player->IsAlive())
            rewarded.push_back(player);

        for (Player* member : rewarded)
        {
            uint8 level = member->GetLevel();
            uint8 grayLevel = Acore::XP::GetGrayLevel(level);
            if (killed->GetLevel() <= grayLevel)
                continue;

            float honor = std::ceil(Acore::Honor::hk_honor_at_level_f(level) * (killed->GetLevel() - grayLevel) / (level - grayLevel));
            member->RewardHonor(killed, rewarded.size(), int32(honor));
        }
    }
};

void Add_Worgoblin()
{
    new worgoblin();
    new player_honor_guards_elites();
}
