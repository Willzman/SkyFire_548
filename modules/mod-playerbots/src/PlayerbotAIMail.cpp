/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - mail.
*
* Idea from AzerothCore / LoA-Pandaria-Playerbots' CheckMailAction (GPL v2): a bot
* empties its mailbox. Here a bot that passes a mailbox walks to it and takes the
* money and the attachments (never cash on delivery), the steps of the core's
* HandleMailTakeMoney / HandleMailTakeItem, then saves. Mailed gear, quest letters
* and items mailed back by the game reach the bot's bags, where the quest-item and
* equip code pick them up.
*/

#include "PlayerbotAI.h"
#include "CellImpl.h"
#include "GameObject.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "Item.h"
#include "Log.h"
#include "Mail.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Timer.h"

namespace
{
    constexpr float BOT_MAILBOX_SEEK = 60.0f;
    constexpr uint32 BOT_MAIL_SCAN_MS = 10 * IN_MILLISECONDS;
    // After a visit, leave the mailbox alone this long (full bags, nothing new).
    constexpr uint32 BOT_MAIL_REST_MS = 10 * MINUTE * IN_MILLISECONDS;
    constexpr uint32 BOT_MAIL_GIVE_UP_MS = 40 * IN_MILLISECONDS;

    bool Takeable(Mail const* m, time_t now)
    {
        return m && m->state != MailState::MAIL_STATE_DELETED && m->deliver_time <= now && !m->COD
            && (m->money || !m->items.empty());
    }

    struct MailboxCheck
    {
        MailboxCheck(Player* bot, float range) : _bot(bot), _range(range) { }
        bool operator()(GameObject* go)
        {
            if (go->GetGoType() != GAMEOBJECT_TYPE_MAILBOX || !go->isSpawned() || !_bot->IsWithinDistInMap(go, _range))
                return false;
            _range = _bot->GetDistance(go);
            return true;
        }
        Player* _bot;
        float _range;
    };
}

bool PlayerbotAI::HasMailWork()
{
    if (_mailboxGuid)
        return true;
    if (!_bot || _bot->IsInCombat() || _bot->InBattleground() || _bot->IsInFlight() || !_bot->GetMailSize())
        return false;
    uint32 const now = getMSTime();
    if (_mailNextAt && int32(_mailNextAt - now) > 0)
        return false;
    _mailNextAt = now + BOT_MAIL_SCAN_MS;

    time_t const t = time(nullptr);
    bool any = false;
    for (PlayerMails::iterator itr = _bot->GetMailBegin(); itr != _bot->GetMailEnd() && !any; ++itr)
        any = Takeable(*itr, t);
    if (!any)
        return false;

    GameObject* box = nullptr;
    MailboxCheck check(_bot, BOT_MAILBOX_SEEK);
    Skyfire::GameObjectLastSearcher<MailboxCheck> searcher(_bot, box, check);
    _bot->VisitNearbyGridObject(BOT_MAILBOX_SEEK, searcher);
    if (!box)
        return false;
    // Grouped bots only go to a mailbox next to the leader.
    if (Group* group = _bot->GetGroup())
        if (Player* leader = ObjectAccessor::FindPlayer(group->GetLeaderGUID()))
            if (leader != _bot && leader->GetMap() == _bot->GetMap() && !leader->IsWithinDistInMap(box, 30.0f))
                return false;
    _mailboxGuid = box->GetGUID();
    _mailStartedAt = now;
    return true;
}

bool PlayerbotAI::HandleMail()
{
    if (!_bot || (_clientControlled && !_walk) || _bot->IsInCombat() || GroupInCombat())
    {
        _mailboxGuid = 0;
        return false;
    }
    if (!HasMailWork())
        return false;

    GameObject* box = _bot->GetMap()->GetGameObject(_mailboxGuid);
    uint32 const now = getMSTime();
    if (!box || getMSTimeDiff(_mailStartedAt, now) > BOT_MAIL_GIVE_UP_MS)
    {
        _mailboxGuid = 0;
        _mailNextAt = now + BOT_MAIL_REST_MS;
        return false;
    }
    if (!_bot->GetGameObjectIfCanInteractWith(box->GetGUID(), GAMEOBJECT_TYPE_MAILBOX))
    {
        if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
            MoveToPosition(box->GetPositionX(), box->GetPositionY(), box->GetPositionZ());
        _followGuid = 0;
        return true;
    }

    time_t const t = time(nullptr);
    uint64 money = 0;
    uint32 items = 0;
    for (PlayerMails::iterator itr = _bot->GetMailBegin(); itr != _bot->GetMailEnd(); ++itr)
    {
        Mail* m = *itr;
        if (!Takeable(m, t))
            continue;

        // HandleMailTakeMoney
        if (m->money && _bot->ModifyMoney(int64(m->money), false))
        {
            money += m->money;
            m->money = 0;
            m->state = MailState::MAIL_STATE_CHANGED;
            _bot->m_mailsUpdated = true;
        }

        // HandleMailTakeItem, for every attachment that fits.
        std::vector<uint32> guids;
        for (MailItemInfo const& info : m->items)
            guids.push_back(info.item_guid);
        for (uint32 itemGuid : guids)
        {
            Item* it = _bot->GetMItem(itemGuid);
            if (!it)
                continue;
            ItemPosCountVec dest;
            if (_bot->CanStoreItem(NULL_BAG, NULL_SLOT, dest, it, false) != EQUIP_ERR_OK)
                continue;
            m->RemoveItem(itemGuid);
            m->removedItems.push_back(itemGuid);
            m->state = MailState::MAIL_STATE_CHANGED;
            _bot->m_mailsUpdated = true;
            _bot->RemoveMItem(it->GetGUIDLow());
            it->SetState(ITEM_UNCHANGED);
            _bot->MoveItemToInventory(dest, it, true);
            ++items;
        }
        m->checked |= MAIL_CHECK_MASK_READ;
    }

    // One save for money, items and mail together, as the handlers save them.
    if (money || items)
        _bot->SaveToDB();
    SF_LOG_DEBUG("modules", "[mod-playerbots] %s emptied its mailbox (%llu copper, %u item(s)).",
        _bot->GetName().c_str(), (unsigned long long)money, items);
    _mailboxGuid = 0;
    _mailNextAt = now + BOT_MAIL_REST_MS;
    return true;
}
