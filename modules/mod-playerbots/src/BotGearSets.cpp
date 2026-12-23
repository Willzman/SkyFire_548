#include "BotGearSets.h"
#include "Bag.h"
#include "Item.h"
#include "ItemPrototype.h"
#include "ObjectMgr.h"
#include "rotations/BotRotation_Pvp.h"
#include "Player.h"
#include <string>
#include <vector>

namespace BotGearSets
{
namespace
{
    uint16 Pos(uint8 bag, uint8 slot)
    {
        return uint16(bag) << 8 | slot;
    }

    bool IsTwoHand(Item* item)
    {
        ItemTemplate const* proto = item ? item->GetTemplate() : nullptr;
        return proto && proto->InventoryType == INVTYPE_2HWEAPON;
    }
}

bool IsPvpItem(ItemTemplate const* proto)
{
    if (!proto)
        return false;
    for (uint8 i = 0; i < MAX_ITEM_PROTO_STATS; ++i)
    {
        uint32 const stat = proto->ItemStat[i].ItemStatType;
        if (stat == ITEM_MOD_RESILIENCE_RATING || stat == ITEM_MOD_PVP_POWER)
            return true;
    }
    return IsPvpTrinket(proto);
}

bool IsPvpTrinket(ItemTemplate const* proto)
{
    if (!proto || proto->InventoryType != INVTYPE_TRINKET)
        return false;
    for (_Spell const& spell : proto->Spells)
        if (spell.SpellId == int32(SPELL_PVP_TRINKET))
            return true;
    return false;
}

void EnsurePvpTrinket(Player* bot)
{
    if (!bot || bot->getRace() == RACE_HUMAN) // Every Man for Himself
        return;
    Bag* bag = EnsureGearBag(bot);
    if (!bag)
        return;
    uint8 const bagSlot = bag->GetSlot();
    for (uint8 slot : { EQUIPMENT_SLOT_TRINKET1, EQUIPMENT_SLOT_TRINKET2 })
        for (Item* item : { bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot), bot->GetItemByPos(bagSlot, slot) })
            if (item && IsPvpTrinket(item->GetTemplate()) && bot->CanUseItem(item->GetTemplate()) == EQUIP_ERR_OK)
                return;

    // The best one of its level and faction that fits its other gear.
    static std::vector<ItemTemplate const*> const trinkets = []
    {
        std::vector<ItemTemplate const*> found;
        for (auto const& entry : *sObjectMgr->GetItemTemplateStore())
            if (IsPvpTrinket(&entry.second) && entry.second.Quality < ITEM_QUALITY_LEGENDARY
                && entry.second.Name1.find("QA ") == std::string::npos)
                found.push_back(&entry.second);
        return found;
    }();
    uint32 const wanted = uint32(bot->GetAverageItemLevel()) + 10;
    // Meditation has spirit, Cruelty critical strike, Tenacity (tanks) resilience.
    char const* const kind = BotRotation::IsHealerSpec(bot) ? "Meditation" : "Cruelty";
    ItemTemplate const* best = nullptr;
    for (ItemTemplate const* proto : trinkets)
    {
        if (bot->CanUseItem(proto) != EQUIP_ERR_OK)
            continue;
        bool const fits = proto->ItemLevel <= wanted;
        bool const bestFits = best && best->ItemLevel <= wanted;
        bool const better = !best || (fits ? !bestFits || proto->ItemLevel > best->ItemLevel
            : !bestFits && proto->ItemLevel < best->ItemLevel);
        bool const suits = best && fits == bestFits && proto->ItemLevel == best->ItemLevel
            && proto->Name1.find(kind) != std::string::npos;
        if (better || suits)
            best = proto;
    }
    if (!best)
        return;

    // Into the second trinket slot of the PvP set; the piece there makes room.
    uint8 const slot = EQUIPMENT_SLOT_TRINKET2;
    if (Item* stored = bot->GetItemByPos(bagSlot, slot))
    {
        if (!IsPvpItem(stored->GetTemplate()))
            return; // its PvE trinket is parked here
        bot->DestroyItem(bagSlot, slot, true);
    }
    ItemPosCountVec dest;
    if (bot->CanStoreNewItem(bagSlot, slot, dest, best->ItemId, 1) == EQUIP_ERR_OK)
        bot->StoreNewItem(dest, best->ItemId, true);
}

Bag* FindGearBag(Player* bot)
{
    if (!bot)
        return nullptr;
    for (uint8 slot = INVENTORY_SLOT_BAG_START; slot < INVENTORY_SLOT_BAG_END; ++slot)
        if (Bag* bag = bot->GetBagByPos(slot))
            if (bag->GetEntry() == GEAR_BAG_ENTRY)
                return bag;
    return nullptr;
}

Bag* EnsureGearBag(Player* bot)
{
    if (Bag* bag = FindGearBag(bot))
        return bag;
    if (!bot)
        return nullptr;

    for (uint8 slot = INVENTORY_SLOT_BAG_START; slot < INVENTORY_SLOT_BAG_END; ++slot)
    {
        if (bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
            continue;
        uint16 dest = 0;
        if (bot->CanEquipNewItem(slot, dest, GEAR_BAG_ENTRY, false) != EQUIP_ERR_OK)
            continue;
        if (bot->EquipNewItem(dest, GEAR_BAG_ENTRY, true))
            return bot->GetBagByPos(slot);
    }
    return nullptr;
}

void ClearStoredSet(Player* bot)
{
    Bag* bag = FindGearBag(bot);
    if (!bag)
        return;
    uint8 const bagSlot = bag->GetSlot();
    for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
    {
        Item* item = bot->GetItemByPos(bagSlot, slot);
        if (!item)
            continue;
        ItemTemplate const* proto = item->GetTemplate();
        if (proto && (proto->Class == ITEM_CLASS_ARMOR || proto->Class == ITEM_CLASS_WEAPON))
            bot->DestroyItem(bagSlot, slot, true);
    }
}

void StoreEquippedAsPvpSet(Player* bot)
{
    Bag* bag = FindGearBag(bot);
    if (!bag)
        return;
    uint8 const bagSlot = bag->GetSlot();
    for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
    {
        Item* worn = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
        if (!worn || !IsPvpItem(worn->GetTemplate()) || bot->GetItemByPos(bagSlot, slot))
            continue;
        bot->SwapItem(Pos(INVENTORY_SLOT_BAG_0, slot), Pos(bagSlot, slot));
    }
}

void DropMismatchedWeapons(Player* bot)
{
    Bag* bag = FindGearBag(bot);
    if (!bag)
        return;
    uint8 const bagSlot = bag->GetSlot();
    Item* storedMain = bot->GetItemByPos(bagSlot, EQUIPMENT_SLOT_MAINHAND);
    Item* wornMain = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND);
    if (!storedMain || !wornMain || IsTwoHand(storedMain) == IsTwoHand(wornMain))
        return;

    bot->DestroyItem(bagSlot, EQUIPMENT_SLOT_MAINHAND, true);
    if (bot->GetItemByPos(bagSlot, EQUIPMENT_SLOT_OFFHAND))
        bot->DestroyItem(bagSlot, EQUIPMENT_SLOT_OFFHAND, true);
}

bool WearSet(Player* bot, bool pvp)
{
    Bag* bag = FindGearBag(bot);
    if (!bag)
        return true;

    bool done = true;
    uint8 const bagSlot = bag->GetSlot();
    for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
    {
        Item* stored = bot->GetItemByPos(bagSlot, slot);
        if (!stored || IsPvpItem(stored->GetTemplate()) != pvp)
            continue;

        Item* worn = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
        bool const wornPvp = worn && IsPvpItem(worn->GetTemplate());
        // Back in PvE only a worn PvP piece goes out; anything else stored here is loot.
        if (pvp ? wornPvp : !wornPvp)
            continue;

        bot->SwapItem(Pos(bagSlot, slot), Pos(INVENTORY_SLOT_BAG_0, slot));
        if (bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot) != stored)
            done = false;
    }
    return done;
}

} // namespace BotGearSets
