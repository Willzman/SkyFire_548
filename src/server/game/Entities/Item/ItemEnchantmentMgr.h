/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SF_ITEM_ENCHANTMENT_MGR_H
#define SF_ITEM_ENCHANTMENT_MGR_H

#include "Common.h"

void LoadRandomEnchantmentsTable();
uint32 GetItemEnchantMod(int32 entry);
// itemLevel 0 = the item's own level; another level gives the factor the item would have at that level (item level caps)
uint32 GenerateEnchSuffixFactor(uint32 item_id, uint32 itemLevel = 0);
#endif
