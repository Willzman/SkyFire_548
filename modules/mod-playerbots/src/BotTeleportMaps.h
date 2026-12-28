/*
 * SkyFire playerbots — level/faction gates and init scatter teleports.
 *
 * Summon / follow-to-master is unrestricted (the master chose the place).
 * Random / init scatter teleports must call CanBotTeleportTo() / TeleportForLevel().
 *
 * Destinations come from creature spawns (innkeepers and flight masters), the
 * same source mod-playerbots uses for RandomTeleportForLevel, and each spot is
 * rejected unless the map tile exists, ground height resolves, and the area
 * belongs to that map. A teleport that does not actually change map is aborted
 * so foreign coordinates are not left on the bot's old continent.
 */

#ifndef _SF_BOT_TELEPORT_MAPS_H
#define _SF_BOT_TELEPORT_MAPS_H

#include "Define.h"

#include <functional>

class Player;
class Quest;

namespace BotTeleportMaps
{
    // Expansion / starter continents by bot level:
    //   always : Eastern Kingdoms, Kalimdor, Outland (incl. Draenei/BE starts),
    //            worgen/goblin/pandaren starts (race-gated in CanBotTeleportTo)
    //   68+    : Northrend
    //   82+    : Deepholm, The Maelstrom
    //   85+    : Pandaria
    bool IsMapAllowedForLevel(uint32 mapId, uint32 level);

    // Hostile capital zones (Orgrimmar for Alliance, Stormwind for Horde, etc.).
    bool IsHostileCapitalZone(uint32 zoneId, uint32 team /* ALLIANCE or HORDE */);

    // True when map is in the level band, the zone is not an enemy capital, and
    // race-exclusive starts (Gilneas / Kezan / Lost Isles / Wandering Isle)
    // match the bot's race.
    bool CanBotTeleportTo(Player const* bot, uint32 mapId, uint32 zoneId = 0);

    // Pick a safe open-world anchor for the bot's *current* level and faction,
    // then TeleportTo + FinalizeBotTeleport. Call after relevel/init so the
    // destination matches the post-init level.
    //
    // Levels 1–5 stay at race spawn when that tile is real. A stuck position
    // (missing map tile, no ground, unknown area) is moved. Explicit player
    // `.playerbots init … tele` sends levels 1–5 to homebind / race create.
    bool TeleportForLevel(Player* bot, bool fromPlayerCommand = false);

    // A spot in another zone of the bot's level and faction, as TeleportForLevel
    // picks them, without teleporting. False below the scatter level or with no zone.
    // canDo (quest, map of the zone): only the zones with the most quests it accepts
    // (three are as good as thirty), and false when no zone has any.
    bool PickLevelSpot(Player* bot, uint32& mapId, float& x, float& y, float& z,
        std::function<bool(Quest const*, uint32)> const& canDo = nullptr);

    // A place with a good number of mobs around the bot's level that it can fight, and no
    // elites or hostile mobs far above it next to them (AC RandomTeleportGrindForLevel).
    // avoid (map, x, y): places to leave out. World thread only: it reads terrain of
    // other maps.
    bool PickGrindSpot(Player* bot, uint32& mapId, float& x, float& y, float& z,
        std::function<bool(uint32, float, float)> const& avoid);

    // For a stuck bot whose hearth point is close to where it is stuck (bound in
    // the city it cannot leave): a spot to send it to instead, a zone of its level
    // or, below the scatter level, its race's starting point. False when the
    // hearth point is far enough away to be the rescue, or there is no other spot.
    bool PickRescueSpot(Player* bot, uint32& mapId, float& x, float& y, float& z);

    // Teleports to a creature or gameobject spawn point on an open-world map
    // (quest travel, directed tests). No level or faction gate: the caller
    // decides. Reverts when the bot does not arrive.
    bool TeleportToSpawn(Player* bot, uint32 mapId, float x, float y, float z);

    // Hearth / homebind location (falls back to race create coords).
    // Refuses a homebind that is not on a real tile for its map.
    bool TeleportToHomebind(Player* bot);

    // False when an open-world bot stands where its map has no terrain tile or
    // the area there does not belong to that map (e.g. Teldrassil coordinates
    // on Eastern Kingdoms). Instances, transports and taxis always pass.
    bool IsOnKnownGround(Player const* bot);

    // True when the terrain tile file for (map, x, y) is present. No logging.
    bool HasMapTile(uint32 mapId, float x, float y);

    // Logs the stranded position and sends the bot home (homebind, else race
    // create). Returns true when the bot was moved.
    bool RescueStrandedBot(Player* bot);
}

#endif
