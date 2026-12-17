# Converted from game/server/server_lostcoast.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(server_lostcoast OUTPUT WIN lostcoast/bin/${SE_PLATSUBDIR}/server.dll LINUX lostcoast/bin/server64.so MAC lostcoast/bin/server.dylib)
se_server_base(server_lostcoast)

target_sources(server_lostcoast PRIVATE
  ai_eventresponse.cpp
  base_gameinterface.cpp
  episodic/weapon_oldmanharpoon.cpp
  hl2/ai_behavior_operator.cpp
  hl2/hl2_client.cpp
  hl2/hl2_gamestats.cpp
  hl2/info_darknessmode_lightsource.cpp
  hl2/npc_alyx.cpp
  hl2/npc_blob.cpp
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
  ${SE_ROOT_DIR}/game/shared/hl2/achievements_hl2.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/hl2_usermessages.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/survival_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/weapon_parse_default.cpp
  ai_eventresponse.h
  EntityFlame.h
  hl2/ai_behavior_operator.h
  hl2/env_speaker.h
  hl2/hl2_gamestats.h
  hl2/info_darknessmode_lightsource.h
  hl2/npc_alyx.h
  hl2/npc_alyx_episodic.h
  hl2/npc_scanner.h
  hl2/npc_turret_floor.h
  hl2/npc_turret_ground.h
  hl2/weapon_ar2.h
  hl2/weapon_citizenpackage.h
  hl2/weapon_physcannon.h
  hl2/weapon_rpg.h
  hl2/weapon_stunstick.h
  ${SE_ROOT_DIR}/game/shared/vehicle_choreo_generic_shared.h
)

target_compile_definitions(server_lostcoast PRIVATE
  HL2_LOSTCOAST
)
target_include_directories(server_lostcoast PRIVATE
  generated_proto_lostcoast
  episodic
)

if (SE_OS_POSIX)
  target_include_directories(server_lostcoast PRIVATE
    loastcoast
  )
endif()

if (SE_OS_WIN)
  target_include_directories(server_lostcoast PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/server/loastcoast>
  )
endif()

se_target_precompile_header(server_lostcoast cbase.h)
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
  TARGET_DIRECTORY server_lostcoast
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
