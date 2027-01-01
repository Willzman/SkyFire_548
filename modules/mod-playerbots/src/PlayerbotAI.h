/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - per-bot AI controller.
*
* Phase 3 (foundation): one PlayerbotAI instance drives one bot Player, ticked
* from PlayerScript::OnUpdate. Chat orders (whisper / party / raid) set
* movement and combat modes; combat and follow build on top of those.
* Self-bots keep client movement and only run cast-only combat, unless
* `nc +walk` / `co +walk` is on. Walk takes the keys to loot, to reach the
* right target (tanks peel), and to leave bad ground, then gives them back
* while the bot is idle.
*
* Strategies (AC-style co/nc) are role-gated: tanks never take healer flags,
* healers never take tank flags, etc. Class rotations still run underneath.
*
* Decision loop: BotAiEngine (Trigger → Queue → Multiplier → Action). Spell
* selection stays in rotations/; the engine picks combat/rest/follow/stay/loot.
*/

#ifndef _SF_PLAYERBOT_AI_H
#define _SF_PLAYERBOT_AI_H

#include "engine/BotStrategyEngine.h"
#include "engine/BotTargetValues.h"
#include "BotSpawnIndex.h"
#include "Define.h"
#include <functional>
#include <memory>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

class Guardian;
class Object;
class Player;
class Unit;
class Creature;
class Battleground;
class GameObject;
class BotAiEngine;
class SpellInfo;
class Item;
struct ItemTemplate;
class Quest;
class WorldObject;
struct AreaTriggerEntry;
struct MountCapabilityEntry;
// A bot turns to its target once it is outside this arc: the one the core swings a weapon in
// (Player::Update). Spells allow 180 degrees, but turning only then left bots standing 60-90
// degrees off their target without a single swing.
constexpr float BOT_FACING_ARC = 2.0f * 3.14159265f / 3.0f;

enum class BotTestOutcome : uint8;

class PlayerbotAI
{
public:
    // clientControlled: real player keeps WASD; AI only casts (self-bot mode),
    // unless walk is enabled (see IsSelfWalkEnabled).
    explicit PlayerbotAI(Player* bot, bool clientControlled = false);
    ~PlayerbotAI();

    void UpdateAI(uint32 diff);

    // Process a chat order from a real player (whisper or party/raid). Returns
    // true if the text was a recognized command (even if it had no effect).
    // When acknowledge is true the bot whispers a short confirmation back.
    bool HandleChatCommand(Player* from, std::string const& text, bool acknowledge = true);

    // Role filter for "@tank attack" style group orders (tank/heal/dps/ranged).
    bool MatchesRoleFilter(std::string const& filter) const;
    void SetHoldAssist(bool hold) { _holdAssist = hold; }
    bool IsHoldAssist() const { return _holdAssist; }

    // LFG role mask (tank/healer/damage) from the bot's active specialization.
    uint8 ComputeLfgRole();

    // Auto-respond to LFG role checks and proposals. Must run on the world
    // thread (PlayerbotMgr::Update) — UpdateProposal creates groups/teleports
    // and is not safe from Map::Update worker threads.
    void HandleLfg();

    // Dormant bots skip Player::Update, so party invites are accepted here
    // from PlayerbotMgr::Update on the world thread.
    void AcceptPendingInvite() { HandlePendingInvites(); }

    Player* GetBot() const { return _bot; }
    // Relog creates a new Player with the same GUID; keep _bot on the live object.
    void Rebind(Player* bot) { _bot = bot; }
    bool IsClientControlled() const { return _clientControlled; }
    // Self-bot `nc +walk` / `co +walk`: one switch (either prefix sets both).
    // The bot walks to loot, to its target, and out of ground hazards, and
    // releases the character whenever it is not doing that.
    bool IsSelfWalkEnabled() const { return _walk; }
    // True while the server currently owns this character's movement.
    bool IsSelfWalkDriving() const { return _selfWalkDriving; }
    // A movement helper is about to path this character. Takes client control
    // when walk is on. No-op for socket bots and when walk is off.
    void ClaimSelfMovement();
    // Give WASD back and stop any spline the bot started.
    void ReleaseSelfMovement();

    // Refresh a real player's client visibility of the bot; in the player's group the bot also
    // takes over their phases.
    void SyncPhaseWithMaster(Unit* master);
    // Back to the bot's own phases after it shared a group's. True when they were replaced.
    bool RestoreOwnPhases();

    // Revive if dead, then warp to the player. Used by summon orders and .playerbots summon.
    bool TeleportToPlayer(Player* master);

    // Re-apply role-default strategies (after init/spec change).
    void ResetStrategiesToRoleDefaults();
    // Re-check which gear set to wear on the next tick (after a re-gear).
    void ResetGearSet() { _gearSetPvp = -1; }
    // The master accepted / turned in a quest: the bot does the same when it
    // can, and whispers the master why when it cannot.
    void MirrorQuestAccept(Player* master, Quest const* quest);
    void MirrorQuestReward(Player* master, Quest const* quest, Object* questGiver);
    bool QuestRewardsFit(Quest const* quest, uint32 rewardItem) const;
    // Skip a spell that just failed to cast so the rotation moves on to its next pick.
    void BackOffSpell(uint32 spellId);
    bool IsSpellBackedOff(uint32 spellId) const;
    // Successful rotation casts, so a debuff the bot cannot see on the target is not recast every GCD.
    void NoteSpellCast(uint32 spellId, uint64 targetGuid);
    bool CastOnRecently(uint32 spellId, uint64 targetGuid, uint32 withinMs) const;
    // After teleport/init: clear stale pathing and restore open-world activity
    // for ungrouped random bots (ResetStrategies alone leaves them on follow).
    void AfterInitRelocate(bool didTeleport);
    // Sync procedural flags after ChangeStrategy from outside the AI.
    void SyncFlagsFromStrategies();

    BotStrategyEngine& GetStrategyEngine() { return _strategies; }
    BotStrategyEngine const& GetStrategyEngine() const { return _strategies; }
    bool HasStrategy(std::string const& name, BotState state) const { return _strategies.Has(name, state); }

    bool IsAoeEnabled() const { return _aoe; }
    bool IsBoostEnabled() const { return _boost; }
    bool IsCcEnabled() const { return _cc; }
    bool IsAvoidAoeEnabled() const { return _avoidAoe; }
    bool IsCombatDebug() const { return _debugCombat; }
    void DebugCombat(std::string const& action);
    // File log (no chat dedup) — use with `debug` while diagnosing hunter rotation.
    void HunterDebugLog(std::string const& line);
    std::string BuildHunterStateSnapshot(Unit* target) const;
    std::string const& GetHunterDebugLogPath() const { return _hunterDebugLogPath; }

    // --- Public hooks for BotAiEngine / Values / Formation ---
    bool RunCombat();
    bool RunCombatCastOnly();
    bool RunRest();
    bool RunHeal();
    void RunFollow();
    void RunStay();
    bool RunLoot();
    void RunWander();
    void RunVendor();
    bool RunTravel();
    bool NeedsVendorWorkPublic() const;
    bool NeedsUrgentVendorPublic() const;
    bool HasQuestsStrategyPublic() const { return _quests; }
    // Grind or auto-quest: allow OOC combat ticks to pull (needed when mobs
    // will not aggro a high-level bot in a starter zone).
    // In a battleground or arena the bot goes for enemy players the same way.
    bool WantsOpenWorldPullsPublic() const { return _grind || _quests || IsInPvpMap(); }
    bool IsInPvpMap() const;
    bool IsGroupInCombatPublic() const;
    bool ShouldFollowPublic() const;
    bool NeedsRestPublic() const;
    // nc +heal: party member below OOC heal threshold while out of combat.
    bool NeedsOocHealPublic() const;
    bool IsForceResting() const { return _forceRest || _resting; }
    // Used by questgiver grid search — skip empty/bugged QUESTGIVER NPCs.
    bool QuestgiverHasUsefulWork(Creature const* npc) const;
    bool IsQuestNpcIgnored(uint32 entry) const;
    void IgnoreQuestNpc(uint32 entry, uint32 durationMs = 0);
    void RebuildAiEngine();

    // Same-map destination travel (chat go / position).
    bool HasTravelDestination() const { return _travel.active; }
    bool SetTravelDestination(uint32 mapId, float x, float y, float z);
    void ClearTravelDestination();
    // A GM command (.tele, .summon, .recall, ...) moved the bot: drop its own
    // travel plans and keep it in that area for a while. Called each AI update and
    // before a queued teleport.
    void CheckMovedByCommand();
    // True while such a hold keeps the bot from going to (mapId, x, y).
    bool IsHeldAwayFrom(uint32 mapId, float x, float y) const;
    bool IsHeldInPlace() const;
    bool IsTravelArrived(float tol = 3.0f) const;
    bool IsTravelOnOtherFloor() const;

    // .playerbots state: what the bot did on its last AI tick and why it may be idle.
    std::string DescribeState() const;

    // Read-only summary for monitoring tools (mod-farsight's live feed). Call on the world thread.
    struct StatusView
    {
        std::string lastStep;              // step of UpdateAI that ended the last tick
        uint32 ticks = 0;
        std::string role;                  // tank, healer, damage
        std::string combatStrategies;      // as "co ?" lists them
        std::string nonCombatStrategies;   // as "nc ?" lists them
        bool quests = false, grind = false, stay = false, resting = false, follow = false;
        bool travel = false;               // heading for a travel point
        uint32 travelMap = 0;
        float travelX = 0.0f, travelY = 0.0f, travelZ = 0.0f;
        uint32 stillSec = 0;               // seconds standing in the same place
    };
    StatusView GetStatusView() const;
    // Units holding the bot on their threat list (who keeps it in combat): name,
    // entry, distance, whether they can reach it, their victim. "nobody" if none.
    std::string DescribeThreatHolders() const;
    // A mob the bot stood next to without line of sight; target pickers pass it over.
    bool IsUnreachableTarget(Unit const* target) const;

    Unit* SelectLowestHpGroupEnemyPublic();
    Unit* SelectAssistTankTargetPublic();
    Unit* SelectTankTargetPublic();
    // 0=tank, 1=healer, 2=damage
    int GetCombatRolePublic() const;
    bool IsRangedClassPublic() const;
    bool ShouldWaitForAttack() const;
    // True when attack / tank attack / pull target is set — engage even while OOC.
    bool HasEngageTarget() const;
    bool HasNearbyLootPublic() const;
    // Safe wrapper: never call IsValidAttackTarget when either side lacks a map
    // (GetMap() asserts) — e.g. mid-teleport bots or stale selected units.
    bool IsSafeAttackTarget(Unit const* target) const;
    BotTargetValues& GetTargetValues() { return _targets; }
    BotTargetValues const& GetTargetValues() const { return _targets; }

    // Equips bag items that beat the worn ones (the Need rule); names of what was equipped.
    uint32 EquipBagUpgrades(std::vector<std::string>* equipped = nullptr);
    uint32 DiscardDeadQuestItems();
    // A new item reached the bags (loot, roll won, quest reward): check for upgrades soon.
    void QueueEquipUpgrades() { _equipUpgradesPending = true; }

    // --- Play-tester (PlayerbotAITester.cpp) ---
    // A kill that should have advanced a quest objective and did not is a finding.
    void NoteCreatureKill(Creature* killed);
    // The bot reached a new level: run the level-up upkeep when out of combat.
    void NoteLevelChanged() { _levelUpPending = true; }
    // Rotation cast outcome. A spell that is picked again and again and never starts is a finding.
    void NoteSpellResult(uint32 spellId, bool started);
    // Accept / turn in the way the client opcode handlers do. False when the quest
    // log did not change as it should have.
    bool AcceptQuest(Quest const* quest, Object* giver);
    bool TurnInQuest(Quest const* quest, Object* giver);
    // Given up on by this bot: a quest the core would not accept or that has no
    // ender for good (this session), a stalled one for BOT_ABANDON_RETRY_MS.
    bool IsQuestAbandoned(uint32 questId) const;
    void MarkQuestAbandoned(uint32 questId, bool forGood);

    // Directed test: play one quest from its starter to the turn-in and report the
    // outcome to BotTestMgr. World thread. prepare lets a random bot be leveled
    // for the quest. False with *error when this bot cannot run it.
    bool StartQuestTest(uint32 questId, uint64 requesterGuid, bool prepare, std::string* error);
    // Empty when the bot can start a test now; else why not (dead, in combat, on a
    // flight path, a teleport pending, ...). A busy bot fails every trip at 0 s.
    std::string TestBusyReason() const;
    // Empty when the quest is for this bot's side: its race may take it and at
    // least one creature that starts it is not hostile to the bot. Else why not.
    std::string QuestSideRefusal(Quest const* quest) const;
    // `.playerbots test quest <id> <test bot> prep`: rewards every earlier quest of the chain the bot can take
    // (PrevQuestId, other quests' NextQuestId and NextQuestIdChain, one per exclusive group), sets the level to
    // the quest's, refreshes the phases and teleports the bot to the starter. World thread. False with *note
    // when it cannot; else *note says what was done.
    bool PrepareTestChain(uint32 questId, std::string* note);
    // A named test bot that is busy: resurrected, taken out of combat, taken out of an instance. Returns what
    // was done (empty: nothing to do, or only waiting helps: a flight, a teleport). World thread.
    std::string ReadyForTest();
    // Non-empty when an objective can only be credited by a core script or spell: its creature has no
    // spawn a bot can fight (none, or only invisible triggers), no kill credit, SmartAI or summon source, no
    // spell click, and the quest gives no item to use. 14098's Evacuation Facing Marker (opened doors).
    static std::string ScriptOnlyCredit(Quest const* quest);
    // Drops a running test without a result.
    void CancelQuestTest();
    // World thread: carries out a teleport TravelToSpawn asked for.
    void ProcessPendingTeleport();
    bool IsQuestTesting() const { return _test.questId != 0; }
    uint32 GetTestQuestId() const { return _test.questId; }
    char const* GetTestStepName() const;

private:
    // Coarse combat role used by filters and strategy gating.
    enum class CombatRole { Tank, Healer, Damage };

    struct TravelPoint
    {
        uint32 mapId = 0;
        float x = 0.0f;
        float y = 0.0f;
        float z = 0.0f;
    };

    struct TravelDest : TravelPoint
    {
        bool active = false;
    };

    // Behaviour steps.
    void HandlePendingInvites();
    // Slow activity: invite, finish a drink, teleport to a real leader. No wander.
    void HandleSlowActivity();
    // On join: follow pack (-quests/-grind). On leave (random bots): restore +quests/+grind.
    void SyncPartyStrategies();
    void HandleInteractions();
    bool HandleCombat();
    bool HandleCombatCastOnly();
    // belowPct: only heal allies under this HP% (90 combat healer, 30 offheal, etc).
    bool HandleHealing(float belowPct = 90.0f);
    bool TryAcceptResurrect();
    bool HandleResurrect();
    bool HandleRest();
    bool HandleLoot();
    // Herb and ore nodes, skinning (PlayerbotAIGather.cpp).
    bool HandleGathering();
    // Mailbox: money and attachments (PlayerbotAIMail.cpp).
    bool HandleMail();
    bool HasMailWork();
    bool FindGatherTarget();
    void DropGatherTarget(bool skip);
    void HandleFollow();
    void HandleWander();
    void HandleStay();
    void HandleVendor();
    bool HandleQuestNpcs();
    bool HandleAutoQuesting();
    bool TryGossipForVendorOrQuest(Creature* npc, bool wantVendor, bool wantQuest);
    bool SelectGossipOption(Creature* npc, uint32 gossipListId);
    // The reward choice to take, as its item id (what RewardQuest expects), 0 when none.
    uint32 BestRewardItem(Quest const* quest) const;
    // maxDist 0: Playerbots.Vendor.HubMaxDistance.
    bool TravelToVendorHub(bool preferRepair, float maxDist = 0.0f);
    void ExpireEmptyVendorHubs();
    bool TravelToQuestObjective();
    bool TravelToNearbyQuestgiver();
    bool TravelToQuestStarter();
    uint32 CountFreeBagSlots() const;
    bool ShouldVendorDumpItem(Item* item) const;
    bool HasVendorJunk() const;
    uint32 SellVendorJunk(Creature* vendor);
    enum class BotMountKind : uint8 { None = 0, Ground, SwiftGround, Flying, SwiftFlying };
    static BotMountKind ClassifyMountSpell(SpellInfo const* info);
    static BotMountKind ClassifyUnitMount(Unit const* unit);
    static bool MountSpellCanFly(SpellInfo const* info);
    static float GetMountSpellSpeedBonus(SpellInfo const* info);
    static bool MountCapabilityIsFlight(MountCapabilityEntry const* cap);
    static MountCapabilityEntry const* FindBotMountCapability(Player const* bot, uint32 mountType, bool preferFlight);
    uint32 FindMountSpell(BotMountKind preferred) const;
    bool TryMount(BotMountKind preferred = BotMountKind::None);
    void TryDismount();
    void SyncMountWithMaster();
    // MoP visibility uses phase-id sets. FinalizeBotTeleport → UpdateAreaPhase
    // applies the bot's own quest conditions and can desync from nearby players
    // (visible only with .gm on / in a group). Re-align to a nearby real player.
    void EnsureVisiblePhases();
    // True when master is clearly above terrain (not skimming ground on a flyer).
    static bool IsMasterAirborne(Unit const* master);
    void ClampBotToGround();
    // True flight state for clients: CAN_FLY + DISABLE_GRAVITY + FLYING (+ move update).
    bool EnsureFlightMountCapability();
    // Ground SpeedModSpell for the current mount (flyer on the ground included).
    bool EnsureGroundMountCapability();
    void SetBotFlyingMovement(bool enable);
    void TeleportToLeader(Player* leader);
    void StopResting();
    bool StartRefreshment();
    bool HasFoodOrDrinkAura() const;
    static bool MemberHasFoodOrDrinkAura(Player const* player);
    bool CastRefreshmentSpell();
    void ApplyDirectRestRegen();
    void CancelRestConsumables();
    bool PartyNeedsRest() const;
    bool PartyNotAlmostReady() const;
    // True when the group leader is parked nearby — safe to drink / hold for allies.
    // False while the master is moving or far ahead (keep following; no convoy stutter).
    bool IsMasterWaitingForRest() const;
    bool HandleLootRolls();
    static bool IsLootUpgrade(Player* bot, ItemTemplate const* proto);

    // AC-style co / nc strategy engine (role-gated).
    bool HandleStrategyCommand(Player* from, std::string const& cmd, bool acknowledge);
    std::string FormatStrategies(bool combat) const;
    bool StrategyAllowed(bool combat, std::string const& name) const;

    // Combat helpers.
    Unit* SelectTarget();
    Unit* SelectGrindTarget();
    Unit* SelectQuestObjectiveTarget();
    Unit* SelectTankTarget();
    Unit* SelectGroupThreatTarget();
    Unit* SelectUntankedBoss();
    bool IsUntankedBoss(Unit const* unit) const;
    bool AvoidedMovingHazardRecently() const;
    Unit* SelectAssistTankTarget();
    Unit* SelectLowestHpGroupEnemy();
    Player* SelectHealTarget(float belowPct = 90.0f);
    Unit* GetForcedTarget() const;
    void SetForcedTarget(Unit* target);
    void ClearForcedTarget();
    CombatRole GetCombatRole() const;
    bool IsRangedClass() const;
    // Mage / Warlock / Elemental / Balance / Priest: cast only — never weapon swing.
    bool IsPureCaster() const;
    // Healer dps that fights in melee: mistweaver, holy paladin, resto catweave.
    bool IsMeleeHealerDps() const;
    // A healer deals damage when nobody needs heals: with +healer dps, or always
    // when it has no group (nobody else will kill what attacks it).
    bool HealerDealsDamage() const;
    // Hunter ranged Auto Shot (spell 75), not melee Attack().
    bool IsHunterRanged() const;
    bool GroupInCombat() const;
    // True when this hostile is currently beating on a non-tank group ally.
    bool IsUrgentTankPeel(Unit* target) const;
    int ScoreTankPeelMember(Player* member) const;
    float HealthPct() const;
    // Health below which this bot rests: Rest.SoloHealthPct when it has no group.
    float RestHealthThreshold() const;
    float ManaPct() const;
    bool UsesMana() const;
    bool TryStealthApproach(Unit* target); // Stealth / Prowl before an opener; true while it holds the swing
    static constexpr float STEALTH_APPROACH_RANGE = 30.0f;
    bool ShouldThrottleThreat(Unit* target) const;
    uint32 GetFillerSpell() const;
    uint32 GetTauntSpell() const;
    uint32 GetAoeThreatSpell() const;
    uint32 GetPullOpenerSpell(Unit* target) const;
    float GetPullOpenerRange(Unit* target) const;
    // Warrior: Charge (or Leap) first; Heroic Throw only when Charge cannot fire.
    // Returns true if a gap-closer was cast this tick (do not cast Throw afterward).
    bool TryMeleeGapClose(Unit* target); // Shadowstep / Sprint, cat Wild Charge / Dash, solo Death Grip
    bool TryWarriorGapClose(Unit* target);
    // Off-GCD taunt when focus is on someone else. Safe to call after Charge.
    bool TryTankTaunt(Unit* target);
    // After Charge/Leap into a pack, queue one Thunder Clap (or class pack AoE).
    void ArmPullPackAoeIfNeeded(Unit* target);
    bool TryConsumePullPackAoe(Unit* target);
    uint32 GetPullPackAoeSpell() const;
    uint32 CountEnemiesNear(Unit* center, float range) const;
    bool HandlePullSequence();
    void BeginPullSequence(Unit* target);
    void EndPullSequence(bool keepForcedTarget);
    bool TryCombatFlee(Unit* focus);
    // Dungeon + tank: maintain cast range. Solo/open-world: stand ground above 30% HP.
    bool WantsRangedKiting() const;
    bool TryAvoidAoe();
    // Steps out of a frontal cone a hostile is casting. True when it moved.
    bool TryDodgeCone();
    bool TryAutoMarkRti();
    // Healer/ranged: stand at cast range from focus — never master formation in combat.
    void HoldRangedCombatPosition(Unit* focus, float maxRange);
    Unit* SelectHealerCombatAnchor();
    bool CanOffHealClass() const;
    uint32 GetHealSpell() const;
    void DoRotation(Unit* target);
    // Hunters: arm Auto Shot (75) once; core keeps it firing.
    void StartHunterAutoShot(Unit* target);
    void StopHunterAutoShot();
    // Returns true if this call spent the GCD (caller should skip DoRotation).
    bool DoTankExtras(Unit* target, bool closing = false);

    void ReplyTo(Player* from, std::string const& text);
    // Whisper class/spec combat spells the bot actually knows (debug / verify init).
    void ReportClassSpells(Player* from);
    bool BeginTravelTo(float x, float y, float z, Player* from, bool acknowledge);
    bool HandleGoCommand(Player* from, std::string const& args, bool acknowledge);
    bool HandlePositionCommand(Player* from, std::string const& args, bool acknowledge);
    // AC `autogear [reset] [match|<quality>|<item level>]`.
    bool HandleAutoGearCommand(Player* from, std::string const& args, bool acknowledge);
    // AC `quests all|completed|incompleted|summary`: whispers the quest log.
    // False for any other argument (bare `quests` is accept / turn in).
    bool HandleQuestListCommand(Player* from, std::string const& args);

    Creature* FindNearbyLoot();
    Creature* FindNearbyRepairer();
    Creature* FindNearbyVendor();
    Creature* FindNearbyQuestgiver();
    bool NeedsRepair() const;
    bool HasGrayJunk() const;
    uint32 SellGrayJunk(Creature* vendor);
    void MoveToPosition(float x, float y, float z);
    // Socket bots always. Self-bots only while +walk is on.
    bool BotMayMove() const { return !_clientControlled || _walk; }
    // Self-bot +walk, and the player currently has the keys (bot is not pathing).
    bool PlayerKeepsMove() const { return _clientControlled && _walk && !_selfWalkDriving; }
    // After a decision tick: keep control if a path is still running, else release.
    void FinishSelfWalkTick();
    bool SelfWalkMotionActive() const;

    Player* _bot;
    bool _clientControlled;
    uint32 _updateTimer;

    uint64 _chaseGuid;
    // Hunter Auto Shot: GUID we already armed; do not re-cast every tick.
    uint64 _autoShotGuid;
    // Last combat-debug line (avoid spamming the same "Casting: X" every tick).
    std::string _debugLastAction;
    uint32 _debugLastMs;
    std::string _hunterDebugLogPath;
    uint32 _hunterDebugSeq = 0;
    uint64 _followGuid;
    uint64 _lootGuid;
    uint32 _wanderTimer;
    uint32 _strandedCheckTimer = 0;
    // Gear set fully swapped in: 1 PvP, 0 PvE, -1 not settled yet.
    int8 _gearSetPvp = -1;
    uint32 _gearSetRetryMs = 0;
    uint64 _powerUpGuid = 0;
    uint32 _powerUpCheckMs = 0;
    uint8 _gearSetTries = 0;
    // Automatic bag upgrades: requested by a new item, else every Playerbots.AutoEquip.Interval.
    bool _equipUpgradesPending = true;
    // Level-up upkeep due; true at login so a bot that levelled before it existed catches up.
    bool _levelUpPending = true;
    uint32 _equipUpgradesTimer = 0;
    // spellId -> getMSTime() until which the rotation skips it.
    std::unordered_map<uint32, uint32> _spellBackoff;
    // spellId -> (target GUID, getMSTime() of the cast).
    std::unordered_map<uint32, std::pair<uint64, uint32>> _lastSpellCast;
    // Corpses skipped after a full-bag loot attempt (still open once for rolls).
    std::unordered_set<uint64> _lootBagFullSkip;
    uint64 _gatherGuid = 0;
    uint32 _gatherScanAt = 0;
    uint32 _gatherStartedAt = 0;
    std::unordered_set<uint64> _gatherSkip;
    uint64 _mailboxGuid = 0;
    uint32 _mailNextAt = 0;
    uint32 _mailStartedAt = 0;
    // Corpses we already opened so group rolls could start.
    std::unordered_set<uint64> _lootRollOpened;

    BotStrategyEngine _strategies;
    std::unique_ptr<BotAiEngine> _aiEngine;
    BotTargetValues _targets;
    time_t _combatStartTime = 0;

    // The fight the bot is in, kept for the solo-death finding (TrackFight)
    bool _fightActive = false;
    uint8 _fightStartHealthPct = 0;
    uint8 _fightMaxAttackers = 0;
    uint32 _fightEnemyEntry = 0;
    uint64 _fightEnemyGuid = 0;
    uint8 _fightEnemyLevel = 0;
    // Creatures that killed the bot: GUID -> (getMSTime() of the first death, deaths).
    // A second death to the same one within BOT_KILLER_WINDOW_MS makes the bot leave
    // it alone for a while (AvoidRepeatKiller).
    std::unordered_map<uint64, std::pair<uint32, uint8>> _killers;
    // Repeat killers: GUID -> getMSTime() until which no target picker takes them
    // (IsUnreachableTarget). Still fought when they attack.
    std::unordered_map<uint64, uint32> _avoidedKillers;
    // Quests whose NPCs or objectives are next to a creature far above the bot that killed
    // it: questId -> getMSTime() until which IsQuestAbandoned holds them.
    std::unordered_map<uint32, uint32> _dangerQuests;
    // Places where the bot died three times in a row: the quests aimed there are held
    // until it is two levels higher or two hours have passed (IsQuestAbandoned).
    struct BotDangerZone
    {
        uint32 mapId = 0;
        float x = 0.0f;
        float y = 0.0f;
        uint32 untilMs = 0;
        uint8 untilLevel = 0;
    };
    std::vector<BotDangerZone> _dangerZones;
    // questId -> (objective in a danger zone, getMSTime() of the check)
    mutable std::unordered_map<uint32, std::pair<bool, uint32>> _dangerZoneQuests;
    void AddDangerZone(uint32 mapId, float x, float y);
    bool IsQuestInDangerZone(uint32 questId) const;
    // Killed by such a creature: revive at the graveyard, not at the corpse beside it.
    bool _reviveAtGraveyard = false;
    void AvoidRepeatKiller();
    void TrackFight();
    void RecordSoloDeath();
    time_t _lastCombatFlee = 0;
    // Last avoid-aoe sidestep. The next dodge will not reverse straight back into the hazard.
    float _lastAvoidAngle = 0.0f;
    uint32 _lastAvoidMs = 0;
    bool _lastAvoidMoving = false;
    time_t _pullStartTime = 0;
    enum class PullPhase : uint8 { None, Reach, Opener };
    PullPhase _pullPhase = PullPhase::None;
    // Set when Charge/Leap into 2+ mobs; cleared after one pack AoE (e.g. Thunder Clap).
    bool _pendingPullAoe = false;

    TravelDest _travel;
    // Step of UpdateAI that ended the last tick, and the tick count so far.
    std::string _lastStep = "none";
    uint32 _ticks = 0;
    // Where the bot has stood since _stillMs began counting (stuck-in-place check).
    uint32 _stillMapId = 0;
    float _stillX = 0.0f;
    float _stillY = 0.0f;
    uint32 _stillMs = 0;
    // Where a GM command put the bot, and until when (getMSTime()) it stays near it.
    uint32 _placedUntilMs = 0;
    uint32 _petSpellNextMs = 0;
    uint32 _petCallNextMs = 0;
    uint32 _liveTargetNextMs = 0;
    bool _phasesCopied = false;
    uint32 _placedMapId = 0;
    float _placedX = 0.0f;
    float _placedY = 0.0f;
    // Mobs the bot stood next to without line of sight (inside or behind world
    // geometry): GUID -> getMSTime() until which no target picker takes them.
    std::unordered_map<uint64, uint32> _unreachableTargets;
    uint64 _noLosGuid = 0;
    uint32 _noLosMs = 0;
    // Counts time next to target without line of sight; true once it is given up on.
    bool NoteTargetLineOfSight(Unit* target);
    // Out of combat, walking to a target that gets no closer: pass it over.
    uint64 _approachGuid = 0;
    float _approachBest = 0.0f;
    uint32 _approachMs = 0;
    bool NoteTargetProgress(Unit* target);
    // In combat with nothing it can reach or hit (a mob deep under water, an
    // untargetable trigger): after a while the fight is dropped and reported.
    uint32 _stalemateMs = 0;
    uint32 _stalemateHealth = 0;
    float _stalemateBest = 0.0f;
    uint64 _stalemateFoeHealth = 0;
    bool _stalemateContact = false;
    bool NoteCombatStalemate();
    // Fights dropped in a row at one place; the bot leaves after a few.
    uint32 _stalemateDrops = 0;
    uint32 _stalemateDropMs = 0;
    uint32 _stalemateMapId = 0;
    float _stalemateX = 0.0f;
    float _stalemateY = 0.0f;
    // Drops the combat and goes to the hearth, or to a zone of its level when bound here.
    void LeaveStuckSpot();
    // Time next to a melee target the chase has reached but swings do not.
    uint32 _chaseShortMs = 0;
    // Stop attacking a target and skip it for BOT_UNREACHABLE_MS.
    void PassOverTarget(Unit* target);
    uint8 _travelFailCount = 0;
    // Closest the bot has been to the travel destination, and time since it got closer.
    float _travelBest = 0.0f;
    uint32 _travelNoProgressMs = 0;
    // Spots the travel action found no path to: not set as a destination again
    // until `until` (getMSTime()), or a bot walks at a ledge every few seconds
    // (Murawoka, Sunspire: 228 failures in 13 minutes).
    struct FailedTravel
    {
        uint32 mapId;
        float x;
        float y;
        uint32 until;
    };
    std::vector<FailedTravel> _failedTravel;
    bool IsFailedTravelSpot(uint32 mapId, float x, float y);
    std::unordered_map<std::string, TravelPoint> _savedPositions;
    bool _forceVendor = false;
    bool _forceSellAll = false;
    bool _forceQuest = false;
    // creature_template.entry → getMSTime() expiry for empty/bugged questgivers.
    std::unordered_map<uint32, uint32> _ignoredQuestNpcEntries;

    // --- Flags synced from _strategies (procedural AI still reads these) ---
    bool _stay;          // nc stay (implies not follow)
    bool _food;          // nc food
    bool _loot;          // nc loot
    bool _quests;        // nc quests (open-world auto-quest)

    bool _passive;       // co/nc passive
    bool _grind;         // co/nc grind

    bool _tankMode;      // tank role: peel + hold threat (off = play as DPS)
    bool _tankAssist;    // tank role: peel allies
    bool _dpsMode;       // damage role marker / tank-as-dps
    bool _dpsAssist;     // damage: assist party (AC dps assist)
    bool _threat;        // damage: throttle when high on threat
    bool _healerDps;     // healer: damage when nobody needs heals
    bool _saveMana;      // healer: efficient heals when low mana
    bool _offHeal;       // DPS hybrid: emergency heal below threshold
    bool _ncHeal;        // healer: top up allies out of combat
    bool _waitForAttack; // non-tanks delay DPS after combat starts
    bool _aoe;           // multi-target rotation branches
    bool _boost;         // trinkets + offensive racials
    bool _cc;            // crowd control utilities
    bool _avoidAoe;      // step out of ground effects, traps, and trigger creatures
    bool _walk;          // self-bot: bot may path (loot, target, avoid); idle = player
    bool _debugCombat;   // say casting / combat actions in chat
    // Server currently owns the self-bot's client (SMSG_CLIENT_CONTROL_UPDATE 0).
    bool _selfWalkDriving = false;
    // A movement helper ran during this decision tick.
    bool _selfWalkClaimed = false;

    bool _forceRest;
    bool _resting;
    bool _holdAssist;    // @tank attack: hold until tank/party engages, then assist
    uint64 _forcedTargetGuid;

    bool _lfgRoleResponded;
    bool _lfgProposalResponded;
    bool _wasGrouped;    // detect invite/leave for strategy packs
    // --- Play-tester state ---
    enum class TestStep : uint8 { None, Accept, Objectives, TurnIn };

    struct QuestTest
    {
        uint32 questId = 0;
        TestStep step = TestStep::None;
        uint64 requester = 0;
        uint32 startedMs = 0;
        // Time spent in the current step, and since the objectives last advanced.
        uint32 stepMs = 0;
        uint32 idleMs = 0;
        uint32 signature = 0;
        uint32 killsWithoutCredit = 0;
        uint32 deaths = 0;
        // Quest giver the current step walks to.
        uint32 giverEntry = 0;
        bool giverIsObject = false;
        BotSpawn giverSpawn;
        // The bot's strategies before the test, put back when it ends.
        BotStrategyEngine savedStrategies;
    };

    struct QuestWatch
    {
        uint32 signature = 0;
        uint32 idleMs = 0;
    };

    void UpdateTester(uint32 elapsed);
    void UpdateQuestWatch(uint32 elapsed);
    // Runs the directed test. True when it used this tick.
    bool UpdateQuestTest(uint32 elapsed);
    bool BeginTestStep(TestStep step, std::string& failure);
    void FinishQuestTest(BotTestOutcome outcome, std::string const& message);
    Object* FindTestGiver() const;
    uint32 QuestProgressSignature(Quest const* quest) const;
    // First unfinished objective, described for a result or finding. supported is
    // false when a bot cannot work on it (use an object, cast a spell, explore).
    std::string DescribeOpenObjective(Quest const* quest, bool& supported, uint32& objectId) const;
    // "Market Homes Evacuated 0/3; ..." for a test result.
    std::string TestObjectiveCounts(Quest const* quest) const;
    // Frees bag slots (grey items first, then the cheapest non-quest items) until the quest's reward fits;
    // the quest's own items stay. Returns how many stacks were destroyed.
    uint32 MakeRewardRoom(Quest const* quest, uint32 reward);
    // Creature entries worth killing for the bot's open kill and item objectives.
    void CollectQuestKillEntries(std::unordered_set<uint32>& out) const;
    // Nearest place to work on an open objective of the quest.
    bool FindObjectiveSpawn(Quest const* quest, BotSpawn& out) const;
    // A spawn the bot can see wins over one in a phase it is not in. With none it
    // can see, the phased one is still returned and *blockedPhase says its phase.
    // *allHostile: there are givers, and every one is hostile to the bot.
    bool FindQuestGiverSpawn(Quest const* quest, bool ender, uint32& entry, bool& isObject, BotSpawn& out,
        bool& anyRelation, bool* allHostile = nullptr, uint32* blockedPhase = nullptr) const;
    bool IsQuestGiverHostile(uint32 entry, bool isObject) const;
    // Walks to a spot on this map; teleports when it is on another map or far
    // away and teleporting is allowed. False when the bot cannot get there.
    bool TravelToSpawn(BotSpawn const& spawn);
    bool TravelToQuestEnder();
    // forRoom: dropped only to free a slot; taken again after the usual wait, and
    // never counts toward giving the quest up for good.
    void AbandonQuest(uint32 questId, bool forRoom = false);

    // --- Battlegrounds and arenas (PlayerbotAIBattleground.cpp) ---
    // Nearest enemy player the bot can see and attack, within range.
    Unit* SelectPvpTarget(float range) const;
    // Waits for the gates, then walks toward the nearest enemy. True when it used this tick.
    bool HandleBattleground(uint32 elapsed);
    // Dead in a battleground: release, then get up at the graveyard. False outside one.
    bool HandleBattlegroundDeath(uint32 diff);
    // The map's objective (flags, banners, towers). True when it used this tick.
    bool HandleBgObjective(Battleground* bg, uint32 elapsed);
    bool BgHold();
    bool BgHoldPost(uint32 elapsed);
    // Runs to a power-up nearby that is of use: speed, restoration, berserking.
    bool TakePowerUp(Battleground* bg, uint32 elapsed);
    bool _bgHold = false; // this tick: on its post
    uint32 _controlLostMs = 0; // stunned, feared or confused for this long
    // Carrying a flag: take it home. True when it used this tick.
    bool HandleBgFlagCarrier(Battleground* bg, uint32 elapsed);
    bool BgMoveTo(float x, float y, float z, uint32 elapsed);
    // Start platforms without a way down: walk to the edge and jump.
    bool TryLeavePlatform(Battleground* bg);
    // Place of the bot among its team's players on the map, and how many they are.
    uint32 BgTeamSlot(uint32& teamSize) const;
    // Alterac Valley: graveyards, towers, the captain and the general (BotAlteracValley.h).
    bool HandleAlteracValley(Battleground* bg, uint32 elapsed);
    bool BgUseObject(GameObject* go, uint32 elapsed);
    // The same for a creature that is clicked (a capture point, a track switch).
    bool BgUseCreature(Creature* creature, float range, uint32 elapsed);
    // Goes to a base the bot was sent to, takes it (`use`) or guards it.
    bool BgPlayBase(WorldObject* banner, bool holding, std::function<bool()> const& use, uint32 elapsed);
    bool IsNearestMateTo(WorldObject const* place) const;
    // The battlegrounds of Mists of Pandaria (PlayerbotAIBgPandaria.cpp).
    bool HandleKotmogu(Battleground* bg, uint32 elapsed);
    bool HandleKotmoguCarrier(Battleground* bg, uint32 elapsed);
    GameObject* KotmoguOrbFor(Battleground* bg) const;
    bool HandleSilvershard(Battleground* bg, uint32 elapsed);
    bool HandleDeepwind(Battleground* bg, uint32 elapsed);
    bool HandleDeepwindCarrier(Battleground* bg, uint32 elapsed);
    // Strand of the Ancients, on foot and in a demolisher or cannon (PlayerbotAIStrand.cpp).
    bool HandleStrand(Battleground* bg, uint32 elapsed);
    bool UpdateStrandVehicle();
    // Towards a point through the broken gates. False when there, or when a gate stops it.
    bool StrandMoveTo(Unit* mover, float x, float y, float z, float radius, uint32 elapsed);
    bool _strandBreach = false; // on the straight stretch through a gate
    // Isle of Conquest, on foot and in a siege weapon or keep cannon (PlayerbotAIIsle.cpp).
    bool HandleIsle(Battleground* bg, uint32 elapsed);
    bool HandleIsleGeneral(Battleground* bg, bool attack, uint32 elapsed);
    bool UpdateIsleVehicle();
    // Towards a point through broken gates and teleporters. Always true but when there.
    bool IsleMoveTo(float x, float y, float z, float radius, uint32 elapsed);
    // On the other side of a wall with no way through: not someone to fight.
    bool IsleApart(WorldObject const* other) const;
    bool _isleStraight = false; // on a stretch without navmesh
    uint32 _isleCannonIdleMs = 0;

    // --- Objectives that are not kills (PlayerbotAIQuestObjects.cpp) ---
    struct QuestInteractTarget
    {
        uint32 questId = 0;
        uint32 entry = 0;
        bool gameobject = false;
        // A chest that may hold a quest item: an empty one is no problem.
        bool container = false;
        // A creature that credits the objective through its script: how to get the credit.
        bool scripted = false;
        BotCreditKind kind = BotCreditKind::GossipHello;
        uint32 param1 = 0;
        uint32 param2 = 0;
        // A quest item whose spell wants the creature within this range (0: the usual cast range).
        float range = 0.0f;
        // An object that credits each player once (a Merchant Square Door): after a use the
        // bot goes on to the next one of the entry instead of trying the same one again.
        bool once = false;
    };
    struct QuestInteractTries
    {
        uint32 signature = 0;
        uint8 tries = 0;
        // Giving up holds on this map only: another map's spawn of the same entry
        // may be the one that gives the credit (Sky Admiral Rogers in Pandaria
        // vs. on the Skyfire over Stormwind).
        uint32 mapId = 0;
    };
    // Objects to use, chests to open and NPCs to talk to for the open objectives.
    void CollectQuestInteractTargets(std::vector<QuestInteractTarget>& out) const;
    // Walks to the nearest of them and uses it. True when it used this tick.
    bool HandleQuestObjects();
    // A quest pet's action bar spells (the Gilnean Mastiff's Attack Lurker, 14204): cast when an objective
    // creature within 30 yards can't be attacked yet (stealthed, non-attackable), as a player clicks the button.
    bool HandleQuestPetSpells();
    // Calls a quest's pet with the quest's own item when it is gone or was left behind (Gilnean Mastiff Collar).
    bool CallQuestPet(Guardian* pet);
    // The nearest living creature the open kill objectives ask for, past the hunt radius: where to go when the
    // place the bot hunts in is cleared (the nearest spawn point is the one it just emptied).
    bool FindLiveQuestKill(BotSpawn& out);
    // Gets into the vehicle the bot called that stands empty nearby.
    bool BoardOwnVehicle();
    // Quest items used anywhere in the quest's area (no creature to aim them at).
    bool HandleQuestItemPlacement();
    void NoteQuestItemPlaced(SpellInfo const* spell, uint32 now);
    struct QuestPlacementState
    {
        uint32 questId = 0;
        uint32 signature = 0;
        uint8 uses = 0;
        float lastX = 0.0f;
        float lastY = 0.0f;
        uint32 lastUseMs = 0;
        uint32 summonEntry = 0; // what the spell summons (a Swoop Egg), 0 if nothing
        std::set<uint64> usedFocus; // spell focus objects (Swoop Nests) already used
    };
    QuestPlacementState _placement;
    bool InSpellArea(SpellInfo const* spell, float x, float y, float z) const;
    bool FindSpellAreaSpot(SpellInfo const* spell, float cx, float cy, float range, float& outX, float& outY, float& outZ) const;
    // Quest givers that are objects (wanted posters, the Horde Communication Panel):
    // hand in and take quests there, as HandleQuestNpcs does with NPCs.
    bool HandleQuestGameObjects();
    bool QuestObjectHasUsefulWork(GameObject const* go) const;
    // Items that start a quest (a letter, a wanted poster that dropped): read them
    // and take the quest when it is worth doing, as AC's "use start quest item".
    void UseQuestStartItems();
    bool UseQuestObject(GameObject* object);
    // attempt: which of the NPC's conversation options to pick this time.
    bool TalkToQuestNpc(Creature* npc, uint32 questId, uint8 attempt = 0);
    // Scripted credit: talk, pick a set gossip option, click, or cast a spell or use an item on it.
    bool UseCreditSource(Creature* npc, QuestInteractTarget const& target, uint8 attempt);
    bool CanUseCreditSource(BotCreditSource const& source) const;
    Item* FindItemCastingSpell(uint32 spellId) const;
    void DropFailedQuests();
    // AC NewRpgHelpers IsQuestWorthDoing + IsQuestCapableDoing, for a bot questing on
    // its own: not grey, at most 3 levels above it, not repeatable or a holiday quest,
    // and a solo quest (no group, dungeon, raid, PvP, scenario or legendary type, no
    // suggested group size). A grouped bot takes what its leader takes.
    bool IsQuestWorthTaking(Quest const* quest) const;
    bool CanReachQuestEnder(Quest const* quest) const;
    // The bot stood still for minutes at the site of these quests: it cannot work
    // on them (a vehicle quest's credit marker on a ledge), so they are dropped.
    void DropQuestsAtStuckSite();
    // A destination up or down a lift or a tower the paths do not climb: reached as
    // the lift would take the bot (a short teleport). False when it is not one.
    bool TryTravelByLift();
    // A closed door a player could open is in the way: walk to it and open it.
    bool TryOpenDoor(uint64 doorGuid);
    std::unordered_map<uint64, uint8> _doorOpenTries;
    // AC NewRpgBaseAction::OrganizeQuestLog: with fewer than 2 free slots, drop the
    // quests that are no longer worth taking (grey by now, or never doable alone).
    void OrganizeQuestLog();
    void RebindHearthHere();
    // After a practice cast on a creature that does not fight back (a training
    // dummy), the bot leaves the combat the cast put it in.
    void ReleasePracticeCombat();
    // Empty quest log and no quest giver left on this map: move on to a zone of the bot's level.
    bool TravelToNextZone();
    // A quest giver object (a capital's Hero's Call or Warchief's Command board)
    // with a quest worth taking, on any map: the breadcrumb that sends a player to
    // the next zone, Pandaria included.
    bool TravelToBreadcrumbBoard();
    // Flight paths (PlayerbotAITaxi.cpp): learn flight points on the way, and fly a long
    // trip on one map between known points instead of teleporting.
    struct TaxiPlan
    {
        bool active = false;
        std::vector<uint32> nodes;
        uint32 mapId = 0;
        float x = 0.0f, y = 0.0f, z = 0.0f;
        uint32 until = 0;
    };
    TaxiPlan _taxiPlan;
    uint32 _taxiDiscoverMs = 0;
    uint64 _vehicleBaseGuid = 0;
    uint32 _vehicleIdleMs = 0;
    uint32 _vehicleCastMs = 0;
    uint32 _vehicleSignature = 0;
    float _vehicleLastX = 0.0f;
    float _vehicleLastY = 0.0f;
    void DiscoverNearbyFlightMaster();
    // Exploration objectives: fire the quest's area trigger when the bot is inside it.
    uint32 _areaTriggerCheckMs = 0;
    void CheckQuestAreaTriggers();
    bool IsInsideAreaTrigger(AreaTriggerEntry const* trigger) const;
    bool PlanFlight(uint32 mapId, float x, float y, float z);
    // The party leader took off from a flight master near the bot: take the same flight.
    void JoinLeaderFlight(Player* leader);
    uint32 _leaderFlightJoinAt = 0;
    // True while the plan holds the bot (in flight, at the flight master).
    bool UpdateFlightPlan();
    // In a vehicle (PlayerbotAIVehicle.cpp): drive it and use its spells on the
    // quest's targets, or sit out a scripted ride; true while it handled the tick.
    bool UpdateVehicle();
    uint32 QuestLogProgressSignature() const;
    void CancelFlightPlan(bool teleportInstead);
    // Nobody resurrects a bot that dies alone: it gets up where it fell after
    // a while, and a directed test gives up after a few deaths.
    void HandleSoloDeath(uint32 diff);
    // Before a solo bot revives at its corpse: a spot within reach of the corpse
    // with as few idle hostile mobs near it as possible. False when none is better
    // than where it lies.
    bool PickSafeRevivePoint(float& x, float& y, float& z) const;
    // Drops incomplete quests, the least useful first (another map, far away,
    // lowest level), until the log has this many free slots; quests near the bot
    // only with nearToo. Returns the number dropped.
    uint32 MakeQuestLogRoom(uint32 wantFree, uint32 keepQuestId = 0, bool nearToo = false);
    void NoteTravelProgress(uint32 elapsed);

    uint32 _testerTimer = 0;
    QuestTest _test;
    TravelDest _pendingTeleport;
    std::unordered_map<uint32, QuestWatch> _questWatch;
    // Quest id -> getMSTime() when it was given up on (0: for good). Expired
    // entries stay, so a finding recorded once per quest is not recorded again.
    std::unordered_map<uint32, uint32> _abandonedQuests;
    // (quest id << 8 | objective index) -> counter when it was last looked at.
    std::unordered_map<uint64, uint16> _objectiveCounters;
    // spell id -> casts in a row that did not start; 0xFF once it has cast.
    std::unordered_map<uint32, uint8> _spellFails;
    std::unordered_map<uint32, uint32> _spellFailMs;
    // Complete quest -> trips made to its ender / ticks spent waiting next to it.
    std::unordered_map<uint32, uint32> _enderTrips;
    std::unordered_map<uint32, uint32> _enderWaits;
    // Complete quest -> closest 2D distance to its ender at the start of a trip.
    std::unordered_map<uint32, float> _enderBestDist;
    // Complete quest -> trips to its ender that a fight cut short (capped separately).
    std::unordered_map<uint32, uint32> _enderFoughtTrips;
    // The bot was in combat since the last trip to a quest ender started.
    bool _enderTripFought = false;
    // Vendor hub spawn guids the bot reached and found no vendor at (another
    // phase), and since when the set has been filling.
    std::unordered_set<uint32> _emptyVendorHubs;
    uint32 _emptyVendorHubsSince = 0;
    // Spawn guid of the vendor hub the current travel goes to (0: other travel).
    uint32 _vendorHubTravelGuid = 0;
    // Quest-starter search: getMSTime() of the next search, and starter entries
    // already walked to -> getMSTime() before which they are not tried again.
    uint32 _starterSearchMs = 0;
    std::unordered_map<uint32, uint32> _starterRetry;
    // Object / NPC GUID -> getMSTime() before which it is not used again.
    std::unordered_map<uint64, uint32> _questObjectRetry;
    // Entry -> uses in a row that did not advance its quest.
    std::unordered_map<uint32, QuestInteractTries> _questInteractTries;
    // The object or NPC being walked to, and for how many AI ticks.
    uint64 _questApproachGuid = 0;
    uint32 _questApproachTicks = 0;
    uint32 _questGiverObjectSearchMs = 0;
    uint64 _questGiverObjectGuid = 0;
    uint32 _questGiverObjectTicks = 0;
    uint32 _questStartItemMs = 0;
    float _travelLastX = 0.0f;
    float _travelLastY = 0.0f;
    uint32 _travelStillMs = 0;
    uint32 _deadMs = 0;
    // Solo deaths in a row (reset after a while without one).
    uint8 _deathStreak = 0;
    uint32 _lastDeathMs = 0;
    // Creature the bot last cast a practice spell on.
    uint64 _practiceGuid = 0;
    // Idle wander stays around this point: the end of the last trip.
    TravelDest _wanderAnchor;
    // getMSTime() before which the bot does not look for a new zone again.
    uint32 _nextZoneMs = 0;
    // Zones the bot left with nothing to do: zone -> getMSTime() until which
    // TravelToNextZone does not pick them for their quests.
    std::unordered_map<uint32, uint32> _emptyZones;
    // The queued teleport is to a place to grind, picked on the world thread.
    bool _pendingGrind = false;
    TravelDest _grindSite;
    uint32 _grindUntilMs = 0;
    bool IsAtGrindSite();
    std::unordered_map<uint32, uint8> _boardTrips;
    bool _pvpReleased = false;
    uint32 _pvpWave = 0; // the spirit guide's, at the release
    uint32 _pvpAdvanceMs = 0;
    // Battleground object the bot is casting Opening on.
    uint64 _bgCastGuid = 0;
    // getMSTime() before which the bot does not try to mount in a battleground again.
    uint32 _bgMountRetryMs = 0;
};

#endif // _SF_PLAYERBOT_AI_H
