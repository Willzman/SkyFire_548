/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "Player.h"
#include "Spell.h"

class npc_glade_glimmer : public CreatureScript
{
public:
    npc_glade_glimmer() : CreatureScript("npc_glade_glimmer") {}

    struct npc_glade_glimmerAI : public ScriptedAI
    {
        npc_glade_glimmerAI(Creature* creature) : ScriptedAI(creature)
        {
            cooldown = 0;
        }

        void Reset() OVERRIDE
        {
            cooldown = 0;
            me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
            me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE);
        }

        void JustRespawned() OVERRIDE
        {
            Reset();
        }

        void OnSpellClick(Unit* clicker, bool& result) OVERRIDE
        {
            if (!result)
                return;

            cooldown = 60000;
            me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);

        }
        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (cooldown)
            {
                if (cooldown <= diff)
                {
                    Reset();
                    cooldown = 0;
                }
                else
                    cooldown -= diff;
            }
        }
    private:
        uint32 cooldown;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_glade_glimmerAI(creature);
    }
};

// Li Li's Day Off (29950): "Bring Li Li to the Silken Fields, New Cifera, and Huangtze Falls." Li Li's
// Wishing-Stone casts 106276, which summons this Li Li (56549), but nothing made her follow or gave the three
// exploration credits. She follows the player who summoned her; while that player has the quest, reaching each
// area (AreaTable 5986 Silken Fields, 5973 New Cifera, 6021 Huangtze Falls) with her close by gives its credit
// (56546, 56547, 56548). No source scripts this quest.
class npc_li_li_day_off : public CreatureScript
{
public:
    npc_li_li_day_off() : CreatureScript("npc_li_li_day_off") { }

    struct npc_li_li_day_offAI : public ScriptedAI
    {
        npc_li_li_day_offAI(Creature* creature) : ScriptedAI(creature), checkTimer(2000), playerGuid(0) { }

        void IsSummonedBy(Unit* summoner) OVERRIDE
        {
            if (summoner->GetTypeId() != TypeID::TYPEID_PLAYER)
                return;

            playerGuid = summoner->GetGUID();
            me->GetMotionMaster()->MoveFollow(summoner, PET_FOLLOW_DIST, PET_FOLLOW_ANGLE);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (checkTimer > diff)
            {
                checkTimer -= diff;
                return;
            }
            checkTimer = 2000;

            Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
            if (!player || player->GetQuestStatus(QUEST_LI_LIS_DAY_OFF) != QUEST_STATUS_INCOMPLETE || !me->IsWithinDistInMap(player, 30.0f))
                return;

            uint32 credit = 0;
            switch (player->GetAreaId())
            {
                case 5986: credit = 56546; break; // Silken Fields
                case 5973: credit = 56547; break; // New Cifera
                case 6021: credit = 56548; break; // Huangtze Falls
                default: return;
            }

            if (!player->GetReqKillOrCastCurrentCount(QUEST_LI_LIS_DAY_OFF, int32(credit)))
                player->KilledMonsterCredit(credit);
        }

    private:
        enum { QUEST_LI_LIS_DAY_OFF = 29950 };
        uint32 checkTimer;
        uint64 playerGuid;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_li_li_day_offAI(creature);
    }
};

void AddSC_valley_of_the_four_winds()
{
    new npc_glade_glimmer();
    new npc_li_li_day_off();
}
