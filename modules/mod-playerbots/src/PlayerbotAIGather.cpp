/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - gathering: herbs, ore and skinning.
*
* Node rules from LoA-Pandaria-Playerbots' GatherAction (GPL v2): a real node is a
* chest with a loot template whose first skill lock is herbalism or mining. Unlike
* that action, the bot casts the profession's gathering spell on the node (and
* Skinning on a looted corpse) as a player's client does, so the cast, the skill-up
* and the node's despawn all run through the core.
*/

#include "PlayerbotAI.h"
#include "engine/BotMovement.h"
#include "CellImpl.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GameObject.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "ObjectAccessor.h"
#include "Log.h"
#include "LootMgr.h"
#include "Player.h"
#include "Spell.h"
#include "SpellMgr.h"
#include "Timer.h"
#include "WorldSession.h"

namespace
{
    constexpr float BOT_GATHER_SEEK = 40.0f;
    constexpr float BOT_SKIN_SEEK = 20.0f;
    constexpr uint32 BOT_GATHER_SCAN_MS = 3 * IN_MILLISECONDS;
    // Give up on a node or corpse after this long (no path, contested, failed casts).
    constexpr uint32 BOT_GATHER_GIVE_UP_MS = 25 * IN_MILLISECONDS;

    // Highest gathering spell the bot knows for a skill (any rank opens any node its skill allows).
    uint32 GatherSpellFor(Player* bot, uint32 skill)
    {
        static uint32 const herb[] = { 110413, 74519, 50300, 28695, 11993, 3570, 2368, 2366 };
        static uint32 const mine[] = { 102161, 74517, 50310, 29354, 10248, 3564, 2576, 2575 };
        static uint32 const skin[] = { 102216, 74522, 50305, 32678, 10768, 8618, 8617, 8613 };
        uint32 const* ranks = skill == SKILL_HERBALISM ? herb : skill == SKILL_MINING ? mine
            : skill == SKILL_SKINNING ? skin : nullptr;
        if (!ranks)
            return 0;
        for (uint8 i = 0; i < 8; ++i)
            if (bot->HasSpell(ranks[i]))
                return ranks[i];
        return 0;
    }

    // Skill a node needs, or 0 when it is not a herb or ore node the bot can work.
    uint32 NodeSkill(Player* bot, GameObject* go)
    {
        if (!go || go->GetGoType() != GAMEOBJECT_TYPE_CHEST)
            return 0;
        GameObjectTemplate const* info = go->GetGOInfo();
        if (!info || !info->GetLootId())
            return 0;
        LockEntry const* lock = sLockStore.LookupEntry(info->GetLockId());
        if (!lock)
            return 0;
        // Player::SendLoot takes the gathering skill from the first skill case of the lock.
        uint8 i = 0;
        while (i < MAX_LOCK_CASE && lock->Type[i] != LOCK_KEY_SKILL)
            ++i;
        if (i == MAX_LOCK_CASE)
            return 0;
        uint32 const skill = SkillByLockType(LockType(lock->Index[i]));
        if (skill != SKILL_HERBALISM && skill != SKILL_MINING)
            return 0;
        uint32 const have = bot->GetSkillValue(skill);
        // Pandaria nodes leave the requirement at 0: being trained is enough.
        if (!have || (lock->Skill[i] && have < lock->Skill[i]))
            return 0;
        return GatherSpellFor(bot, skill) ? skill : 0;
    }

    // Skinning, or the herbalism/mining a plant or elemental corpse needs, when the bot can do it.
    uint32 CorpseSkill(Player* bot, Creature* c)
    {
        if (!c || c->IsAlive() || !c->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_SKINNABLE) || !c->loot.isLooted())
            return 0;
        uint32 const skill = c->GetCreatureTemplate()->GetRequiredLootSkill();
        if (!GatherSpellFor(bot, skill))
            return 0;
        // Spell::CheckCast's requirement for SPELL_EFFECT_SKINNING.
        int32 const have = bot->GetSkillValue(skill);
        int32 const level = c->getLevel();
        int32 const need = have < 100 ? (level - 10) * 10 : level * 5;
        return need <= have ? skill : 0;
    }

    struct NodeCheck
    {
        NodeCheck(Player* bot, float range) : _bot(bot), _range(range) { }
        bool operator()(GameObject* go) const
        {
            return go->IsInWorld() && go->getLootState() == LootState::GO_READY && go->isSpawned()
                && _bot->IsWithinDistInMap(go, _range) && NodeSkill(_bot, go) != 0;
        }
        Player* _bot;
        float _range;
    };

    struct SkinCheck
    {
        SkinCheck(Player* bot, float range) : _bot(bot), _range(range) { }
        bool operator()(Creature* c) const
        {
            return _bot->IsWithinDistInMap(c, _range) && CorpseSkill(_bot, c) != 0;
        }
        Player* _bot;
        float _range;
    };
}

bool PlayerbotAI::FindGatherTarget()
{
    if (_gatherGuid)
        return true;
    if (!_bot || _bot->IsInCombat() || _bot->IsInFlight() || _bot->GetTransport() || _bot->InBattleground())
        return false;
    uint32 const now = getMSTime();
    if (_gatherScanAt && getMSTimeDiff(_gatherScanAt, now) < BOT_GATHER_SCAN_MS)
        return false;
    _gatherScanAt = now;

    // Grouped bots only work what is near the leader, like loot.
    Player* leader = nullptr;
    if (Group* group = _bot->GetGroup())
        if (uint64 const leaderGuid = group->GetLeaderGUID())
            if (leaderGuid != _bot->GetGUID())
                leader = ObjectAccessor::FindPlayer(leaderGuid);
    auto nearLeader = [&](WorldObject* obj)
    {
        return !leader || !leader->IsInWorld() || leader->GetMap() != _bot->GetMap()
            || leader->IsWithinDistInMap(obj, 30.0f);
    };

    WorldObject* best = nullptr;
    float bestDist = 0.0f;
    std::list<GameObject*> nodes;
    NodeCheck nodeCheck(_bot, BOT_GATHER_SEEK);
    Skyfire::GameObjectListSearcher<NodeCheck> nodeSearcher(_bot, nodes, nodeCheck);
    _bot->VisitNearbyGridObject(BOT_GATHER_SEEK, nodeSearcher);
    for (GameObject* go : nodes)
    {
        if (_gatherSkip.count(go->GetGUID()) || !nearLeader(go))
            continue;
        float const d = _bot->GetDistance(go);
        if (!best || d < bestDist)
        {
            best = go;
            bestDist = d;
        }
    }

    std::list<Creature*> corpses;
    SkinCheck skinCheck(_bot, BOT_SKIN_SEEK);
    Skyfire::CreatureListSearcher<SkinCheck> skinSearcher(_bot, corpses, skinCheck);
    _bot->VisitNearbyGridObject(BOT_SKIN_SEEK, skinSearcher);
    for (Creature* c : corpses)
    {
        if (_gatherSkip.count(c->GetGUID()) || !nearLeader(c))
            continue;
        float const d = _bot->GetDistance(c);
        if (!best || d < bestDist)
        {
            best = c;
            bestDist = d;
        }
    }

    if (!best)
        return false;
    _gatherGuid = best->GetGUID();
    // The give-up clock starts when HandleGathering first works on the target: the
    // loot step can come round long after the trigger spotted it.
    _gatherStartedAt = 0;
    return true;
}

void PlayerbotAI::DropGatherTarget(bool skip)
{
    if (skip && _gatherGuid)
    {
        if (_gatherSkip.size() > 64)
            _gatherSkip.clear();
        _gatherSkip.insert(_gatherGuid);
    }
    _gatherGuid = 0;
}

bool PlayerbotAI::HandleGathering()
{
    if (!_bot || !_loot || (_clientControlled && !_walk))
        return false;
    if (_bot->IsInCombat() || GroupInCombat())
    {
        _gatherGuid = 0;
        return false;
    }
    if (!FindGatherTarget())
        return false;

    // A cast in progress (the gathering bar) finishes on its own.
    if (_bot->IsNonMeleeSpellCasted(false))
        return true;

    if (!_gatherStartedAt)
        _gatherStartedAt = getMSTime() | 1;
    if (getMSTimeDiff(_gatherStartedAt, getMSTime()) > BOT_GATHER_GIVE_UP_MS)
    {
        DropGatherTarget(true);
        return false;
    }

    uint64 const guid = _gatherGuid;
    GameObject* node = IS_GAMEOBJECT_GUID(guid) ? _bot->GetMap()->GetGameObject(guid) : nullptr;
    Creature* corpse = node ? nullptr : _bot->GetMap()->GetCreature(guid);
    WorldObject* target = node ? static_cast<WorldObject*>(node) : static_cast<WorldObject*>(corpse);

    // The cast finished and the core opened the loot: take what fits and close it,
    // which despawns the node or the skinned corpse.
    if (_bot->GetLootGUID() == guid)
    {
        Loot* loot = node ? &node->loot : corpse ? &corpse->loot : nullptr;
        uint32 items = 0;
        if (loot)
        {
            uint32 const maxSlot = loot->GetMaxSlotInLootFor(_bot);
            for (uint32 slot = 0; slot < maxSlot; ++slot)
                if (loot->LootItemInSlot(slot, _bot))
                {
                    _bot->StoreLootItem(uint8(slot), loot, guid);
                    ++items;
                }
        }
        _bot->GetSession()->DoLootRelease(guid);
        SF_LOG_DEBUG("modules", "[mod-playerbots] %s gathered %s (%u item(s)).", _bot->GetName().c_str(),
            target ? target->GetName().c_str() : "?", items);
        DropGatherTarget(false);
        return true;
    }

    uint32 const skill = node ? NodeSkill(_bot, node) : corpse ? CorpseSkill(_bot, corpse) : 0;
    if (!target || !skill || (node && node->getLootState() != LootState::GO_READY)
        || !_bot->IsWithinDistInMap(target, BOT_GATHER_SEEK * 2.0f))
    {
        DropGatherTarget(false);
        return false;
    }

    if (!_bot->IsWithinDistInMap(target, INTERACTION_DISTANCE))
    {
        if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
            MoveToPosition(target->GetPositionX(), target->GetPositionY(), target->GetPositionZ());
        _followGuid = 0;
        return true;
    }

    uint32 const spellId = GatherSpellFor(_bot, skill);
    SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId);
    if (!info)
    {
        DropGatherTarget(true);
        return false;
    }
    if (_bot->IsMounted())
        _bot->Dismount();
    _bot->RemoveAurasByType(SPELL_AURA_MOUNTED);
    // Spell::prepare refuses cast-time spells while the moving flags are set, and
    // StopMoving alone leaves them on a bot: clear them as the other casts do.
    BotMovement::StopAndIdle(_bot);
    // Orientation only: SetFacingToObject launches a turn spline that marks the bot as
    // moving, and the cast then fails with SPELL_FAILED_MOVING (as in the quest code).
    _bot->SetInFront(target);

    SpellCastTargets targets;
    if (node)
        targets.SetGOTarget(node);
    else
        targets.SetUnitTarget(corpse);
    _bot->CastSpell(targets, info, nullptr);
    // A refused cast (contested node, failed roll) leaves no spell running: try another later.
    if (!_bot->IsNonMeleeSpellCasted(false) && _bot->GetLootGUID() != guid)
        DropGatherTarget(true);
    return true;
}
