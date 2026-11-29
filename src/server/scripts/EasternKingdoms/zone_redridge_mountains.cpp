/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

// Ported from TrinityCore cata_classic zone_redridge_mountains.cpp (GPL v2).

#include "ScriptMgr.h"
#include "ScriptedCreature.h"

namespace
{
enum LakeshireInnBrawl
{
    NPC_BIGEARL                    = 43248,

    SPELL_APPLY_QUEST_INVIS_ZONE_3 = 80815, // worn by the brawlers in the Lakeshire Inn
    SPELL_APPLY_QUEST_INVIS_ZONE_4 = 80816
};

// Big Earl - 43248: brawls for ever, another creature never takes him under 82% health
struct npc_big_earl : public ScriptedAI
{
    npc_big_earl(Creature* creature) : ScriptedAI(creature) { }

    void DamageTaken(Unit* who, uint32& damage) OVERRIDE
    {
        if ((!who || who->GetTypeId() == TypeID::TYPEID_UNIT) && me->HealthBelowPctDamaged(82, damage))
            damage = 0;
    }
};

// Dumpy - 43249, John J. Keeshan - 43184: pick a fight with the Big Earl next to them
struct npc_dumpy_and_keeshan : public ScriptedAI
{
    npc_dumpy_and_keeshan(Creature* creature) : ScriptedAI(creature), _searchTimer(1000) { }

    void Reset() OVERRIDE
    {
        _searchTimer = 1000;
    }

    void DamageTaken(Unit* who, uint32& damage) OVERRIDE
    {
        if ((!who || who->GetTypeId() == TypeID::TYPEID_UNIT) && me->HealthBelowPctDamaged(82, damage))
            damage = 0;
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        if (!me->IsInCombat())
        {
            if (_searchTimer > diff)
            {
                _searchTimer -= diff;
                return;
            }
            _searchTimer = 1000;

            std::list<Creature*> bigEarlList;
            me->GetCreatureListWithEntryInGrid(bigEarlList, NPC_BIGEARL, 5.0f);
            for (std::list<Creature*>::const_iterator itr = bigEarlList.begin(); itr != bigEarlList.end(); ++itr)
            {
                Creature* bigEarl = *itr;
                if (!bigEarl->IsAlive())
                    continue;

                if ((bigEarl->HasAura(SPELL_APPLY_QUEST_INVIS_ZONE_3) && me->HasAura(SPELL_APPLY_QUEST_INVIS_ZONE_3))
                    || (bigEarl->HasAura(SPELL_APPLY_QUEST_INVIS_ZONE_4) && me->HasAura(SPELL_APPLY_QUEST_INVIS_ZONE_4)))
                {
                    AttackStart(bigEarl);
                    if (!bigEarl->IsInCombat())
                        bigEarl->AI()->AttackStart(me);
                    break;
                }
            }
            return;
        }

        if (!UpdateVictim())
            return;

        DoMeleeAttackIfReady();
    }

private:
    uint32 _searchTimer;
};
} // namespace

void AddSC_redridge_mountains()
{
    RegisterCreatureAI(npc_big_earl);
    RegisterCreatureAI(npc_dumpy_and_keeshan);
}
