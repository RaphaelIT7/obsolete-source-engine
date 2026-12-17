# Converted from game/server/server_episodic.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(server_episodic OUTPUT WIN episodic/bin/${SE_PLATSUBDIR}/server.dll LINUX episodic/bin/server64.so MAC episodic/bin/server.dylib)
se_server_base(server_episodic)

target_sources(server_episodic PRIVATE
  ai_behavior_passenger.cpp
  ai_eventresponse.cpp
  base_gameinterface.cpp
  episodic/ai_behavior_alyx_injured.cpp
  episodic/ai_behavior_passenger_companion.cpp
  episodic/ai_behavior_passenger_zombie.cpp
  episodic/ep1_gamestats.cpp
  episodic/ep2_gamestats.cpp
  episodic/npc_advisor.cpp
  episodic/npc_combine_cannon.cpp
  episodic/npc_hunter.cpp
  episodic/npc_magnusson.cpp
  episodic/npc_puppet.cpp
  episodic/prop_scalable.cpp
  episodic/vehicle_jeep_episodic.cpp
  episodic/weapon_striderbuster.cpp
  hl2/ai_behavior_operator.cpp
  hl2/func_bulletshield.cpp
  hl2/grenade_spit.cpp
  hl2/hl2_client.cpp
  hl2/info_darknessmode_lightsource.cpp
  hl2/npc_alyx_episodic.cpp
  hl2/npc_antliongrub.cpp
  hl2/npc_zombine.cpp
  hl2/vehicle_cannon.cpp
  hl2/weapon_357.cpp
  hl2/weapon_alyxgun.cpp
  hl2/weapon_ar2.cpp
  hl2/weapon_citizenpackage.cpp
  hl2/weapon_crossbow.cpp
  hl2/weapon_crowbar.cpp
  hl2/weapon_frag.cpp
  hl2/weapon_physcannon.cpp
  hl2/weapon_pistol.cpp
  hl2/weapon_rpg.cpp
  hl2/weapon_shotgun.cpp
  hl2/weapon_smg1.cpp
  hl2/weapon_stunstick.cpp
  logic_achievement.cpp
  vehicle_choreo_generic.cpp
  ${SE_ROOT_DIR}/game/shared/episodic/achievements_ep1.cpp
  ${SE_ROOT_DIR}/game/shared/episodic/achievements_ep2.cpp
  ${SE_ROOT_DIR}/game/shared/episodic/achievements_epx.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/hl2_usermessages.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/survival_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/weapon_parse_default.cpp
  ai_behavior_passenger.h
  ai_eventresponse.h
  episodic/ai_behavior_alyx_injured.h
  episodic/ai_behavior_passenger_companion.h
  episodic/ai_behavior_passenger_zombie.h
  episodic/ep1_gamestats.h
  episodic/ep2_gamestats.h
  episodic/npc_hunter.h
  episodic/vehicle_jeep_episodic.h
  episodic/weapon_striderbuster.h
  hl2/ai_behavior_operator.h
  hl2/func_bulletshield.h
  hl2/grenade_spit.h
  hl2/info_darknessmode_lightsource.h
  hl2/npc_alyx_episodic.h
  hl2/npc_scanner.h
  hl2/weapon_ar2.h
  hl2/weapon_citizenpackage.h
  hl2/weapon_physcannon.h
  hl2/weapon_rpg.h
  hl2/weapon_stunstick.h
  ${SE_ROOT_DIR}/game/shared/episodic/npc_advisor_shared.h
  ${SE_ROOT_DIR}/game/shared/vehicle_choreo_generic_shared.h
)

target_compile_definitions(server_episodic PRIVATE
  HL2_EPISODIC
  USES_SAVERESTORE
)
target_include_directories(server_episodic PRIVATE
  generated_proto_episodic
  ${SE_ROOT_DIR}/game/shared/episodic
  episodic
)

if (SE_OS_WIN)
  target_include_directories(server_episodic PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/server/episodic>
  )
endif()

se_target_precompile_header(server_episodic cbase.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/dt_send.cpp
  ${SE_ROOT_DIR}/public/dt_utlvector_common.cpp
  ${SE_ROOT_DIR}/public/dt_utlvector_send.cpp
  ${SE_ROOT_DIR}/public/editor_sendcommand.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  gamehandle.cpp
  GameStats_BasicStatsFunctions.cpp
  h_export.cpp
  init_factory.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/game/shared/interval.cpp
  ${SE_ROOT_DIR}/public/keyframe/keyframe.cpp
  ${SE_ROOT_DIR}/common/language.cpp
  ${SE_ROOT_DIR}/public/map_utils.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/networkvar.cpp
  ${SE_ROOT_DIR}/common/randoverride.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/rope_physics.cpp
  ${SE_ROOT_DIR}/public/scratchpad3d.cpp
  ${SE_ROOT_DIR}/public/ScratchPadUtils.cpp
  ${SE_ROOT_DIR}/public/server_class.cpp
  ${SE_ROOT_DIR}/game/shared/sheetsimulator.cpp
  ${SE_ROOT_DIR}/public/simple_physics.cpp
  ${SE_ROOT_DIR}/common/steamid.cpp
  ${SE_ROOT_DIR}/public/stringregistry.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  episodic/ep1_gamestats.cpp
  episodic/ep2_gamestats.cpp
  TARGET_DIRECTORY server_episodic
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
