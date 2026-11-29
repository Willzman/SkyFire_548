/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "ScriptedEscortAI.h"
#include "SpellScript.h"
#include "SpellAuraEffects.h"
#include "Vehicle.h"
#include "CombatAI.h"
#include "Player.h"
#include "WorldSession.h"
#include "TaskScheduler.h"

/////////////////////
///npc_injured_goblin
/////////////////////

enum InjuredGoblinMiner
{
    QUEST_BITTER_DEPARTURE     = 12832,
    SAY_QUEST_ACCEPT           = 0,
    SAY_END_WP_REACHED         = 1,
    GOSSIP_ID                  = 9859,
    GOSSIP_OPTION_ID           = 0
};

class npc_injured_goblin : public CreatureScript
{
public:
    npc_injured_goblin() : CreatureScript("npc_injured_goblin") { }

    struct npc_injured_goblinAI : public npc_escortAI
    {
        npc_injured_goblinAI(Creature* creature) : npc_escortAI(creature) { }

        void WaypointReached(uint32 waypointId) OVERRIDE
        {
            Player* player = GetPlayerForEscort();
            if (!player)
                return;

            switch (waypointId)
            {
                case 26:
                    Talk(SAY_END_WP_REACHED, player);
                    break;
                case 27:
                    player->GroupEventHappens(QUEST_BITTER_DEPARTURE, me);
                    break;
            }
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE { }

        void Reset() OVERRIDE { }

        void JustDied(Unit* /*killer*/) OVERRIDE
        {
            Player* player = GetPlayerForEscort();
            if (HasEscortState(STATE_ESCORT_ESCORTING) && player)
                player->FailQuest(QUEST_BITTER_DEPARTURE);
        }

       void UpdateAI(uint32 uiDiff) OVERRIDE
        {
            npc_escortAI::UpdateAI(uiDiff);
            if (!UpdateVictim())
                return;
            DoMeleeAttackIfReady();
        }

        void sGossipSelect(Player* player, uint32 sender, uint32 action) OVERRIDE
        {
            if (sender == GOSSIP_ID && action == GOSSIP_OPTION_ID)
            {
                player->CLOSE_GOSSIP_MENU();
                me->setFaction(113);
                npc_escortAI::Start(true, true, player->GetGUID());
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_injured_goblinAI(creature);
    }

    bool OnQuestAccept(Player* /*player*/, Creature* creature, Quest const* quest) OVERRIDE
    {
        if (quest->GetQuestId() == QUEST_BITTER_DEPARTURE)
            creature->AI()->Talk(SAY_QUEST_ACCEPT);

        return false;
    }
};

/*######
## npc_roxi_ramrocket
######*/

enum RoxiRamrocket
{
    SPELL_MECHANO_HOG               = 60866,
    SPELL_MEKGINEERS_CHOPPER        = 60867
};

class npc_roxi_ramrocket : public CreatureScript
{
public:
    npc_roxi_ramrocket() : CreatureScript("npc_roxi_ramrocket") { }

    bool OnGossipHello(Player* player, Creature* creature) OVERRIDE
    {
        //Quest Menu
        if (creature->IsQuestGiver())
            player->PrepareQuestMenu(creature->GetGUID());

        //Trainer Menu
        if ( creature->IsTrainer() )
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_TRAINER, GOSSIP_TEXT_TRAIN, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_TRAIN);

        //Vendor Menu
        if ( creature->IsVendor() )
            if (player->HasSpell(SPELL_MECHANO_HOG) || player->HasSpell(SPELL_MEKGINEERS_CHOPPER))
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_VENDOR, GOSSIP_TEXT_BROWSE_GOODS, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_TRADE);

        player->SEND_GOSSIP_MENU(player->GetGossipTextId(creature), creature->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) OVERRIDE
    {
        player->PlayerTalkClass->ClearMenus();
        switch (action)
        {
        case GOSSIP_ACTION_TRAIN:
            player->GetSession()->SendTrainerList(creature->GetGUID());
            break;
        case GOSSIP_ACTION_TRADE:
            player->GetSession()->SendListInventory(creature->GetGUID());
            break;
        }
        return true;
    }
};

/*######
## npc_brunnhildar_prisoner
######*/

enum BrunnhildarPrisoner {
    SPELL_ICE_PRISON           = 54894,
    SPELL_ICE_LANCE            = 55046,
    SPELL_FREE_PRISONER        = 55048,
    SPELL_RIDE_DRAKE           = 55074,
    SPELL_SHARD_IMPACT         = 55047
};

class npc_brunnhildar_prisoner : public CreatureScript
{
public:
    npc_brunnhildar_prisoner() : CreatureScript("npc_brunnhildar_prisoner") { }

    struct npc_brunnhildar_prisonerAI : public ScriptedAI
    {
        npc_brunnhildar_prisonerAI(Creature* creature) : ScriptedAI(creature) { }

        bool freed;

        void Reset() OVERRIDE
        {
            freed = false;
            me->CastSpell(me, SPELL_ICE_PRISON, true);
        }

        void JustRespawned() OVERRIDE
        {
            Reset();
        }

        void UpdateAI(uint32 /*diff*/) OVERRIDE
        {
            if (!freed)
                return;

            if (!me->GetVehicle())
                me->DespawnOrUnsummon();
        }

        void SpellHit(Unit* caster, const SpellInfo* spell) OVERRIDE
        {
            if (spell->Id != SPELL_ICE_LANCE)
                return;

            if (caster->GetVehicleKit()->GetAvailableSeatCount() != 0)
            {
                me->CastSpell(me, SPELL_FREE_PRISONER, true);
                me->CastSpell(caster, SPELL_RIDE_DRAKE, true);
                me->CastSpell(me, SPELL_SHARD_IMPACT, true);
                freed = true;
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_brunnhildar_prisonerAI(creature);
    }
};

/*######
## npc_freed_protodrake
######*/

enum FreedProtoDrake
{
    NPC_DRAKE                           = 29709,

    AREA_VALLEY_OF_ANCIENT_WINTERS      = 4437,

    TEXT_EMOTE                          = 0,

    SPELL_KILL_CREDIT_PRISONER          = 55144,
    SPELL_SUMMON_LIBERATED              = 55073,
    SPELL_KILL_CREDIT_DRAKE             = 55143,

    EVENT_CHECK_AREA                    = 1,
    EVENT_REACHED_HOME                  = 2,
};

class npc_freed_protodrake : public CreatureScript
{
public:
    npc_freed_protodrake() : CreatureScript("npc_freed_protodrake") { }

    struct npc_freed_protodrakeAI : public VehicleAI
    {
        npc_freed_protodrakeAI(Creature* creature) : VehicleAI(creature) { }

        EventMap events;

        void Reset() OVERRIDE
        {
            events.ScheduleEvent(EVENT_CHECK_AREA, 5000);
        }

        void MovementInform(uint32 type, uint32 id) OVERRIDE
        {
            if (type != WAYPOINT_MOTION_TYPE)
                return;

            if (id == 15)
            // drake reached village
            events.ScheduleEvent(EVENT_REACHED_HOME, 2000);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            events.Update(diff);

            switch (events.ExecuteEvent())
            {
                case EVENT_CHECK_AREA:
                    if (me->GetAreaId() == AREA_VALLEY_OF_ANCIENT_WINTERS)
                    {
                        if (Vehicle* vehicle = me->GetVehicleKit())
                            if (Unit* passenger = vehicle->GetPassenger(0))
                            {
                                Talk(TEXT_EMOTE, passenger);
                                me->GetMotionMaster()->MovePath(NPC_DRAKE, false);
                            }
                    }
                    else
                        events.ScheduleEvent(EVENT_CHECK_AREA, 5000);
                    break;
                case EVENT_REACHED_HOME:
                    Unit* player = me->GetVehicleKit()->GetPassenger(0);
                    if (player && player->GetTypeId() == TypeID::TYPEID_PLAYER)
                    {
                        // for each prisoner on drake, give credit
                        for (uint8 i = 1; i < 4; ++i)
                            if (Unit* prisoner = me->GetVehicleKit()->GetPassenger(i))
                            {
                                if (prisoner->GetTypeId() != TypeID::TYPEID_UNIT)
                                    return;
                                prisoner->CastSpell(player, SPELL_KILL_CREDIT_PRISONER, true);
                                prisoner->CastSpell(prisoner, SPELL_SUMMON_LIBERATED, true);
                                prisoner->ExitVehicle();
                            }
                        me->CastSpell(me, SPELL_KILL_CREDIT_DRAKE, true);
                        player->ExitVehicle();
                    }
                    break;
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_freed_protodrakeAI(creature);
    }
};

class npc_icefang : public CreatureScript
{
public:
    npc_icefang() : CreatureScript("npc_icefang") { }

    struct npc_icefangAI : public npc_escortAI
    {
        npc_icefangAI(Creature* creature) : npc_escortAI(creature) { }

        void AttackStart(Unit* /*who*/) OVERRIDE { }
        void EnterCombat(Unit* /*who*/) OVERRIDE { }
        void EnterEvadeMode() OVERRIDE { }

        void PassengerBoarded(Unit* who, int8 /*seatId*/, bool apply) OVERRIDE
        {
            if (who->GetTypeId() == TypeID::TYPEID_PLAYER)
            {
                if (apply)
                    Start(false, true, who->GetGUID());
            }
        }

        void WaypointReached(uint32 /*waypointId*/) OVERRIDE
        {
        }

        void JustDied(Unit* /*killer*/) OVERRIDE
        {
        }

        void OnCharmed(bool /*apply*/) OVERRIDE
        {
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            npc_escortAI::UpdateAI(diff);

            if (!UpdateVictim())
                return;
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_icefangAI(creature);
    }
};

class npc_hyldsmeet_protodrake : public CreatureScript
{
    enum NPCs
    {
        NPC_HYLDSMEET_DRAKERIDER = 29694
    };

    public:
        npc_hyldsmeet_protodrake() : CreatureScript("npc_hyldsmeet_protodrake") { }

        class npc_hyldsmeet_protodrakeAI : public CreatureAI
        {
            public:
                npc_hyldsmeet_protodrakeAI(Creature* creature) : CreatureAI(creature), _accessoryRespawnTimer(0), _vehicleKit(creature->GetVehicleKit()) { }

                void PassengerBoarded(Unit* who, int8 /*seat*/, bool apply) OVERRIDE
                {
                    if (apply)
                        return;

                    if (who->GetEntry() == NPC_HYLDSMEET_DRAKERIDER)
                        _accessoryRespawnTimer = 5 * MINUTE * IN_MILLISECONDS;
                }

                void UpdateAI(uint32 diff) OVERRIDE
                {
                    //! We need to manually reinstall accessories because the vehicle itself is friendly to players,
                    //! so EnterEvadeMode is never triggered. The accessory on the other hand is hostile and killable.
                    if (_accessoryRespawnTimer && _accessoryRespawnTimer <= diff && _vehicleKit)
                    {
                        _vehicleKit->InstallAllAccessories(true);
                        _accessoryRespawnTimer = 0;
                    }
                    else
                        _accessoryRespawnTimer -= diff;
                }

            private:
                uint32 _accessoryRespawnTimer;
                Vehicle* _vehicleKit;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_hyldsmeet_protodrakeAI(creature);
        }
};

enum CloseRift
{
    SPELL_DESPAWN_RIFT          = 61665
};

class spell_close_rift : public SpellScriptLoader
{
    public:
        spell_close_rift() : SpellScriptLoader("spell_close_rift") { }

        class spell_close_rift_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_close_rift_AuraScript);

            bool Load() OVERRIDE
            {
                _counter = 0;
                return true;
            }

            bool Validate(SpellInfo const* /*spell*/) OVERRIDE
            {
                return sSpellMgr->GetSpellInfo(SPELL_DESPAWN_RIFT);
            }

            void HandlePeriodic(AuraEffect const* /* aurEff */)
            {
                if (++_counter == 5)
                    GetTarget()->CastSpell((Unit*)NULL, SPELL_DESPAWN_RIFT, true);
            }

            void Register() OVERRIDE
            {
                OnEffectPeriodic += AuraEffectPeriodicFn(spell_close_rift_AuraScript::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
            }

        private:
            uint8 _counter;
        };

        AuraScript* GetAuraScript() const OVERRIDE
        {
            return new spell_close_rift_AuraScript();
        }
};

/*#####
# npc_brann_bronzebeard_keystone, quest 13285 "Forging the Keystone"
# Ported from TrinityCore 3.3.5 zone_storm_peaks.cpp (GPL v2).
#####*/

enum BrannBronzebeardKeystone
{
    NPC_A_DISTANT_VOICE   = 31814,
    OBJECT_TOL_SIGNAL_1   = 193590,
    SPELL_VOICE_RESURRECTION = 58854,

    SAY_BRANN_1           = 0,
    SAY_BRANN_2           = 1,
    SAY_BRANN_3           = 2,
    SAY_VOICE_1           = 0,

    EVENT_KEYSTONE_1      = 1,
    EVENT_KEYSTONE_2,
    EVENT_KEYSTONE_3,
    EVENT_KEYSTONE_4,
    EVENT_KEYSTONE_SIGIL, // four more sigils, one every six seconds
    EVENT_KEYSTONE_9,
    EVENT_KEYSTONE_10,
    EVENT_KEYSTONE_11,
    EVENT_KEYSTONE_12,
    EVENT_KEYSTONE_13
};

struct KeystoneSigil
{
    float x, y, z, o, rot2, rot3;
};

KeystoneSigil const keystoneSigils[5] =
{
    { 7860.273f, -1383.622f, 1538.302f, -1.658062f, -0.737277f,  0.6755905f  },
    { 7875.67f,  -1387.266f, 1538.323f, -2.373644f, -0.9271832f, 0.3746083f  },
    { 7879.212f, -1401.175f, 1538.279f,  2.967041f,  0.9961939f, 0.08716504f },
    { 7868.944f, -1411.18f,  1538.213f,  2.111848f,  0.8703556f, 0.4924237f  },
    { 7855.11f,  -1406.839f, 1538.42f,   1.151916f,  0.5446386f, 0.8386708f  }
};

struct npc_brann_bronzebeard_keystone : public ScriptedAI
{
    npc_brann_bronzebeard_keystone(Creature* creature) : ScriptedAI(creature), playerGUID(0), voiceGUID(0), sigilCount(0)
    {
        memset(sigilGUID, 0, sizeof(sigilGUID));
    }

    void Reset() OVERRIDE
    {
        memset(sigilGUID, 0, sizeof(sigilGUID));
        playerGUID = 0;
        voiceGUID = 0;
        sigilCount = 0;
    }

    void sGossipSelect(Player* player, uint32 /*menuId*/, uint32 /*gossipListId*/) OVERRIDE
    {
        player->CLOSE_GOSSIP_MENU();
        if (playerGUID)
            return;
        playerGUID = player->GetGUID();
        events.ScheduleEvent(EVENT_KEYSTONE_1, 100);
    }

    void VoiceTalk(uint8 id)
    {
        if (Creature* voice = ObjectAccessor::GetCreature(*me, voiceGUID))
            voice->AI()->Talk(id, ObjectAccessor::GetPlayer(*me, playerGUID));
    }

    void SummonSigil()
    {
        KeystoneSigil const& s = keystoneSigils[sigilCount];
        if (GameObject* go = me->SummonGameObject(OBJECT_TOL_SIGNAL_1 + sigilCount, s.x, s.y, s.z, s.o, 0.0f, 0.0f, s.rot2, s.rot3, 0))
            sigilGUID[sigilCount] = go->GetGUID();
        VoiceTalk(SAY_VOICE_1 + sigilCount);
        ++sigilCount;
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            Player* player = ObjectAccessor::GetPlayer(*me, playerGUID);
            switch (eventId)
            {
                case EVENT_KEYSTONE_1:
                    Talk(SAY_BRANN_1, player);
                    me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP | UNIT_NPC_FLAG_QUESTGIVER);
                    if (Creature* voice = me->SummonCreature(NPC_A_DISTANT_VOICE, 7863.43f, -1396.585f, 1538.076f, 2.949606f, TempSummonType::TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 49000))
                        voiceGUID = voice->GetGUID();
                    events.ScheduleEvent(EVENT_KEYSTONE_2, 4000);
                    break;
                case EVENT_KEYSTONE_2:
                    me->SetWalk(true);
                    me->GetMotionMaster()->MovePoint(0, 7861.488f, -1396.376f, 1534.059f, false);
                    events.ScheduleEvent(EVENT_KEYSTONE_3, 6000);
                    break;
                case EVENT_KEYSTONE_3:
                    me->SetUInt32Value(UNIT_FIELD_NPC_EMOTESTATE, EMOTE_STATE_WORK_MINING);
                    events.ScheduleEvent(EVENT_KEYSTONE_4, 6000);
                    break;
                case EVENT_KEYSTONE_4:
                    me->SetUInt32Value(UNIT_FIELD_NPC_EMOTESTATE, 0);
                    if (Creature* voice = ObjectAccessor::GetCreature(*me, voiceGUID))
                        voice->CastSpell(voice, SPELL_VOICE_RESURRECTION);
                    SummonSigil();
                    events.ScheduleEvent(EVENT_KEYSTONE_SIGIL, 6000);
                    break;
                case EVENT_KEYSTONE_SIGIL:
                    SummonSigil();
                    events.ScheduleEvent(sigilCount < 5 ? EVENT_KEYSTONE_SIGIL : EVENT_KEYSTONE_9, 6000);
                    break;
                case EVENT_KEYSTONE_9:
                    if (Creature* voice = ObjectAccessor::GetCreature(*me, voiceGUID))
                        voice->CastSpell(voice, SPELL_VOICE_RESURRECTION);
                    events.ScheduleEvent(EVENT_KEYSTONE_10, 6000);
                    break;
                case EVENT_KEYSTONE_10:
                    if (player)
                    {
                        Talk(SAY_BRANN_2, player);
                        player->KilledMonsterCredit(me->GetEntry());
                    }
                    events.ScheduleEvent(EVENT_KEYSTONE_11, 6000);
                    break;
                case EVENT_KEYSTONE_11:
                    me->SetFacingTo(2.932153f);
                    if (player)
                        Talk(SAY_BRANN_3, player);

                    for (uint8 i = 0; i < 5; ++i)
                        if (GameObject* go = ObjectAccessor::GetGameObject(*me, sigilGUID[i]))
                            go->Delete();

                    events.ScheduleEvent(EVENT_KEYSTONE_12, 6000);
                    break;
                case EVENT_KEYSTONE_12:
                    me->GetMotionMaster()->Clear();
                    me->SetWalk(false);
                    me->GetMotionMaster()->MovePoint(0, 7799.908f, -1413.561f, 1534.829f, false);
                    events.ScheduleEvent(EVENT_KEYSTONE_13, 10000);
                    break;
                case EVENT_KEYSTONE_13:
                    me->DisappearAndDie();
                    break;
                default:
                    break;
            }
        }
    }

private:
    EventMap events;
    uint64 playerGUID;
    uint64 voiceGUID;
    uint64 sigilGUID[5];
    uint8 sigilCount;
};

/*#####
# Quest 13003 Thrusting Hodir's Spear (Wild Wyrm - 30275), from TrinityCore 3.3.5
#####*/

enum WildWyrm
{
    PATH_WILD_WYRM                      = (30275 * 10) << 3,

    // Phase 1
    SPELL_PLAYER_MOUNT_WYRM             = 56672,
    SPELL_FIGHT_WYRM                    = 56673,
    SPELL_SPEAR_OF_HODIR                = 56671,
    SPELL_GRIP                          = 56689,
    SPELL_GRAB_ON                       = 60533,
    SPELL_DODGE_CLAWS                   = 56704,
    SPELL_THRUST_SPEAR                  = 56690,
    SPELL_MIGHTY_SPEAR_THRUST           = 60586,
    SPELL_CLAW_SWIPE_PERIODIC           = 60689,
    SPELL_LOW_HEALTH_TRIGGER            = 60596,

    // Phase 2
    SPELL_EJECT_PASSENGER_1             = 60603,
    SPELL_PRY_JAWS_OPEN                 = 56706,
    SPELL_FATAL_STRIKE                  = 60587,
    SPELL_FATAL_STRIKE_DAMAGE           = 60881,
    SPELL_JAWS_OF_DEATH_PERIODIC        = 56692,
    SPELL_FLY_STATE_VISUAL              = 60865,

    // Dead phase
    SPELL_WYRM_KILL_CREDIT              = 56703,
    SPELL_FALLING_DRAGON_FEIGN_DEATH    = 55795,
    SPELL_EJECT_ALL_PASSENGERS          = 50630,

    SAY_WYRM_SWIPE                      = 0,
    SAY_WYRM_DODGED                     = 1,
    SAY_WYRM_PHASE_2                    = 2,
    SAY_WYRM_GRIP_WARN                  = 3,
    SAY_WYRM_STRIKE_MISS                = 4,

    ACTION_CLAW_SWIPE_WARN              = 1,
    ACTION_CLAW_SWIPE_DODGE             = 2,
    ACTION_GRIP_FAILING                 = 3,
    ACTION_GRIP_LOST                    = 4,
    ACTION_FATAL_STRIKE_MISS            = 5,

    POINT_WYRM_START_FIGHT              = 1,
    POINT_WYRM_FALL                     = 2,

    SEAT_WYRM_INITIAL                   = 0,
    SEAT_WYRM_MOUTH                     = 1,

    PHASE_WYRM_INITIAL                  = 0,
    PHASE_WYRM_MOUTH                    = 1,
    PHASE_WYRM_DEAD                     = 2,
    PHASE_WYRM_MAX                      = 3
};

uint8 const WyrmControllableSpellsCount = 4;
uint32 const WyrmControlSpells[PHASE_WYRM_MAX][WyrmControllableSpellsCount] =
{
    { SPELL_GRAB_ON,       SPELL_DODGE_CLAWS, SPELL_THRUST_SPEAR, SPELL_MIGHTY_SPEAR_THRUST },
    { SPELL_PRY_JAWS_OPEN, 0,                 SPELL_FATAL_STRIKE, 0                         },
    { 0,                   0,                 0,                  0                         }
};

struct npc_wild_wyrm : public VehicleAI
{
    npc_wild_wyrm(Creature* creature) : VehicleAI(creature)
    {
        Initialize();
    }

    void Initialize()
    {
        _phase = PHASE_WYRM_INITIAL;
        _playerCheckTimer = 1 * IN_MILLISECONDS;
    }

    void InitSpellsForPhase()
    {
        for (uint8 i = 0; i < WyrmControllableSpellsCount; ++i)
            me->m_spells[i] = WyrmControlSpells[_phase][i];
    }

    void Reset() OVERRIDE
    {
        Initialize();

        _playerGuid = 0;
        _scheduler.CancelAll();

        InitSpellsForPhase();

        me->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC);
    }

    void DoAction(int32 action) OVERRIDE
    {
        Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid);
        if (!player)
            return;

        switch (action)
        {
            case ACTION_CLAW_SWIPE_WARN:
                Talk(SAY_WYRM_SWIPE, player);
                break;
            case ACTION_CLAW_SWIPE_DODGE:
                Talk(SAY_WYRM_DODGED, player);
                break;
            case ACTION_GRIP_FAILING:
                Talk(SAY_WYRM_GRIP_WARN, player);
                break;
            case ACTION_GRIP_LOST:
                DoCastAOE(SPELL_EJECT_PASSENGER_1, true);
                EnterEvadeMode();
                break;
            case ACTION_FATAL_STRIKE_MISS:
                Talk(SAY_WYRM_STRIKE_MISS, player);
                break;
            default:
                break;
        }
    }

    void SpellHit(Unit* caster, SpellInfo const* spellInfo) OVERRIDE
    {
        if (_playerGuid || spellInfo->Id != SPELL_SPEAR_OF_HODIR || caster->GetTypeId() != TypeID::TYPEID_PLAYER)
            return;

        _playerGuid = caster->GetGUID();
        // Full Heal Mana (32432) is not in the 5.4.8 client
        me->SetFullHealth();
        me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC);

        me->GetMotionMaster()->MovePoint(POINT_WYRM_START_FIGHT, caster->GetPositionX(), caster->GetPositionY(), caster->GetPositionZ());
    }

    void MovementInform(uint32 type, uint32 id) OVERRIDE
    {
        if (type != POINT_MOTION_TYPE && type != EFFECT_MOTION_TYPE)
            return;

        switch (id)
        {
            case POINT_WYRM_START_FIGHT:
            {
                Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid);
                if (!player)
                    return;

                DoCast(player, SPELL_PLAYER_MOUNT_WYRM);
                me->GetMotionMaster()->Clear();
                break;
            }
            case POINT_WYRM_FALL:
                DoCastAOE(SPELL_EJECT_ALL_PASSENGERS);
                me->Kill(me);
                break;
            default:
                break;
        }
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
    {
        if (damage < me->GetHealth())
            return;

        damage = me->GetHealth() - 1;

        if (_phase == PHASE_WYRM_DEAD)
            return;

        _phase = PHASE_WYRM_DEAD;
        _scheduler.CancelAll();
        _scheduler.Async([this]
        {
            InitSpellsForPhase();

            if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
                player->VehicleSpellInitialize();

            DoCastAOE(SPELL_WYRM_KILL_CREDIT);
            DoCastAOE(SPELL_FALLING_DRAGON_FEIGN_DEATH);

            me->RemoveAurasDueToSpell(SPELL_JAWS_OF_DEATH_PERIODIC);
            me->RemoveAurasDueToSpell(SPELL_PRY_JAWS_OPEN);

            me->SetUInt32Value(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_NONE);

            me->GetMotionMaster()->MoveFall(POINT_WYRM_FALL);
        });
    }

    void PassengerBoarded(Unit* passenger, int8 seatId, bool apply) OVERRIDE
    {
        if (!apply || passenger->GetGUID() != _playerGuid)
            return;

        if (seatId != SEAT_WYRM_INITIAL)
            return;

        me->CastCustomSpell(SPELL_GRIP, SPELLVALUE_AURA_STACK, 50, me, TRIGGERED_NONE);
        DoCastAOE(SPELL_CLAW_SWIPE_PERIODIC);

        _scheduler.Async([this]
        {
            me->GetMotionMaster()->MovePath(PATH_WILD_WYRM, true);
        });
        _scheduler.Schedule(std::chrono::milliseconds(500), [this](TaskContext context)
        {
            if (_phase == PHASE_WYRM_MOUTH)
                return;

            if (me->HealthBelowPct(25))
            {
                _phase = PHASE_WYRM_MOUTH;
                context.Async([this]
                {
                    InitSpellsForPhase();
                    DoCastAOE(SPELL_LOW_HEALTH_TRIGGER, true);
                    me->RemoveAurasDueToSpell(SPELL_CLAW_SWIPE_PERIODIC);
                    me->RemoveAurasDueToSpell(SPELL_GRIP);

                    if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
                        Talk(SAY_WYRM_PHASE_2, player);

                    DoCastAOE(SPELL_EJECT_PASSENGER_1, true);
                    DoCastAOE(SPELL_JAWS_OF_DEATH_PERIODIC);
                    DoCastAOE(SPELL_FLY_STATE_VISUAL);
                });
                return;
            }

            context.Repeat();
        });
    }

    // the fight goes on while the rider is there and alive (or the wyrm is already falling)
    bool EvadeCheck() const
    {
        Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid);
        if (!player)
            return false;

        return _phase == PHASE_WYRM_DEAD || player->IsAlive();
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        if (!_playerGuid)
        {
            if (UpdateVictim())
                DoMeleeAttackIfReady();
            return;
        }

        if (_playerCheckTimer <= diff)
        {
            if (!EvadeCheck())
                EnterEvadeMode();

            _playerCheckTimer = 1 * IN_MILLISECONDS;
        }
        else
            _playerCheckTimer -= diff;

        _scheduler.Update(diff);
    }

private:
    uint8 _phase;
    uint32 _playerCheckTimer;
    uint64 _playerGuid;
    TaskScheduler _scheduler;
};

// 56689 - Grip
class spell_grip : public AuraScript
{
    PrepareAuraScript(spell_grip);

    void DummyTick(AuraEffect const* /*aurEff*/)
    {
        ++_tickNumber;

        // each 15 ticks stack reduction increases by 2 (increases by 1 at each 7th and 15th tick)
        // except for the first 15 ticks that remove 1 stack each
        uint32 const period = ((_tickNumber - 1) % 15) + 1;
        uint32 const sequence = (_tickNumber - 1) / 15;

        uint32 stacksToRemove;
        if (sequence == 0)
            stacksToRemove = 1;
        else
        {
            stacksToRemove = sequence * 2;
            if (period > 7)
                ++stacksToRemove;
        }

        Creature* wyrm = GetTarget()->ToCreature();

        // the last stack going ends the aura: tell the wyrm first, the aura is gone afterwards
        if (GetStackAmount() <= stacksToRemove)
        {
            if (wyrm && wyrm->IsAIEnabled)
                wyrm->AI()->DoAction(ACTION_GRIP_LOST);
            Remove(AURA_REMOVE_BY_EXPIRE);
            return;
        }

        ModStackAmount(-int32(stacksToRemove));

        if (GetStackAmount() < 15 && !_warning)
        {
            _warning = true;
            if (wyrm && wyrm->IsAIEnabled)
                wyrm->AI()->DoAction(ACTION_GRIP_FAILING);
        }
        else if (GetStackAmount() > 30)
            _warning = false;
    }

    void Register() OVERRIDE
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_grip::DummyTick, EFFECT_0, SPELL_AURA_PERIODIC_DUMMY);
    }

    // tick number in the AuraEffect gets reset each time we stack the aura, so keep track of it locally
    uint32 _tickNumber = 0;
    bool _warning = false;
};

// 60533 - Grab On
class spell_grab_on : public SpellScript
{
    PrepareSpellScript(spell_grab_on);

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        if (Aura* grip = GetCaster()->GetAura(SPELL_GRIP, GetCaster()->GetGUID()))
            grip->ModStackAmount(GetEffectValue());
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_grab_on::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 56690 - Thrust Spear (5 stacks), 60586 - Mighty Spear Thrust (15 stacks)
class spell_wyrm_loosen_grip : public SpellScript
{
    PrepareSpellScript(spell_wyrm_loosen_grip);

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        int32 const stacksToLose = GetSpellInfo()->Id == SPELL_MIGHTY_SPEAR_THRUST ? 15 : 5;
        Aura* grip = GetCaster()->GetAura(SPELL_GRIP);
        if (!grip)
            return;

        if (grip->GetStackAmount() <= stacksToLose)
        {
            if (Creature* wyrm = GetCaster()->ToCreature())
                if (wyrm->IsAIEnabled)
                    wyrm->AI()->DoAction(ACTION_GRIP_LOST);
            grip->Remove(AURA_REMOVE_BY_EXPIRE);
        }
        else
            grip->ModStackAmount(-stacksToLose);
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_wyrm_loosen_grip::HandleScript, EFFECT_1, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 60596 - Low Health Trigger
class spell_low_health_trigger : public SpellScript
{
    PrepareSpellScript(spell_low_health_trigger);

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        GetHitUnit()->CastSpell((Unit*)NULL, GetEffectValue(), true);
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_low_health_trigger::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 60776 - Claw Swipe, 60864 - Jaws of Death: damage is a percentage of the target's health
class spell_jaws_of_death_claw_swipe_pct_damage : public SpellScript
{
    PrepareSpellScript(spell_jaws_of_death_claw_swipe_pct_damage);

    void HandleDamage(SpellEffIndex /*effIndex*/)
    {
        SetHitDamage(int32(GetHitUnit()->CountPctFromMaxHealth(GetEffectValue())));
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_jaws_of_death_claw_swipe_pct_damage::HandleDamage, EFFECT_0, SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

// 56705 - Claw Swipe
class spell_claw_swipe_check : public AuraScript
{
    PrepareAuraScript(spell_claw_swipe_check);

    void OnApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Creature* wyrm = GetTarget()->ToCreature())
            if (wyrm->IsAIEnabled)
                wyrm->AI()->DoAction(ACTION_CLAW_SWIPE_WARN);
    }

    void OnRemove(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/)
    {
        if (Vehicle* vehicle = GetTarget()->GetVehicleKit())
        {
            if (Unit* player = vehicle->GetPassenger(SEAT_WYRM_INITIAL))
            {
                if (player->HasAura(SPELL_DODGE_CLAWS))
                {
                    if (Creature* wyrm = GetTarget()->ToCreature())
                        if (wyrm->IsAIEnabled)
                            wyrm->AI()->DoAction(ACTION_CLAW_SWIPE_DODGE);
                    return;
                }
            }
        }

        GetTarget()->CastSpell((Unit*)NULL, aurEff->GetAmount(), false);
    }

    void Register() OVERRIDE
    {
        AfterEffectApply += AuraEffectApplyFn(spell_claw_swipe_check::OnApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(spell_claw_swipe_check::OnRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 60587 - Fatal Strike
class spell_fatal_strike : public SpellScript
{
    PrepareSpellScript(spell_fatal_strike);

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        int32 chance = 0;
        if (AuraEffect const* aurEff = GetCaster()->GetAuraEffect(SPELL_PRY_JAWS_OPEN, EFFECT_0))
            chance = aurEff->GetAmount();

        if (!roll_chance_i(chance))
        {
            if (Creature* wyrm = GetCaster()->ToCreature())
                if (wyrm->IsAIEnabled)
                    wyrm->AI()->DoAction(ACTION_FATAL_STRIKE_MISS);
            return;
        }

        GetCaster()->CastSpell((Unit*)NULL, SPELL_FATAL_STRIKE_DAMAGE, true);
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_fatal_strike::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 56672 - Player Mount Wyrm
class spell_player_mount_wyrm : public AuraScript
{
    PrepareAuraScript(spell_player_mount_wyrm);

    void HandleDummy(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->CastSpell((Unit*)NULL, SPELL_FIGHT_WYRM, true);
    }

    void Register() OVERRIDE
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_player_mount_wyrm::HandleDummy, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

void AddSC_storm_peaks()
{
    RegisterCreatureAI(npc_brann_bronzebeard_keystone);
    new npc_injured_goblin();
    new npc_roxi_ramrocket();
    new npc_brunnhildar_prisoner();
    new npc_freed_protodrake();
    new npc_icefang();
    new npc_hyldsmeet_protodrake();
    new spell_close_rift();
    RegisterCreatureAI(npc_wild_wyrm);
    RegisterAuraScript(spell_grip);
    RegisterSpellScript(spell_grab_on);
    RegisterSpellScript(spell_wyrm_loosen_grip);
    RegisterSpellScript(spell_low_health_trigger);
    RegisterSpellScript(spell_jaws_of_death_claw_swipe_pct_damage);
    RegisterAuraScript(spell_claw_swipe_check);
    RegisterSpellScript(spell_fatal_strike);
    RegisterAuraScript(spell_player_mount_wyrm);
}
