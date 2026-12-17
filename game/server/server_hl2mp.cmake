# Converted from game/server/server_hl2mp.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(server_hl2mp OUTPUT WIN hl2mp/bin/${SE_PLATSUBDIR}/server.dll LINUX hl2mp/bin/server64.so MAC hl2mp/bin/server.dylib)
se_server_base(server_hl2mp)

target_sources(server_hl2mp PRIVATE
  hl2/npc_alyx.cpp
  hl2mp/grenade_satchel.cpp
  hl2mp/grenade_tripmine.cpp
  hl2mp/hl2mp_bot_temp.cpp
  hl2mp/hl2mp_client.cpp
  hl2mp/hl2mp_cvars.cpp
  hl2mp/hl2mp_gameinterface.cpp
  hl2mp/hl2mp_player.cpp
  hl2mp/te_hl2mp_shotgun_shot.cpp
  team_control_point.cpp
  team_control_point_master.cpp
  team_control_point_round.cpp
  team_objectiveresource.cpp
  team_train_watcher.cpp
  trigger_area_capture.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/hl2_usermessages.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/survival_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/hl2mp_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/hl2mp_player_shared.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/hl2mp_weapon_parse.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_357.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_ar2.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_crossbow.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_crowbar.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_frag.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbase.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbase_machinegun.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbasebasebludgeon.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbasehlmpcombatweapon.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_physcannon.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_pistol.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_rpg.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_shotgun.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_slam.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_smg1.cpp
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_stunstick.cpp
  ${SE_ROOT_DIR}/game/shared/predicted_viewmodel.cpp
  ${SE_ROOT_DIR}/game/shared/teamplay_round_timer.cpp
  ${SE_ROOT_DIR}/game/shared/teamplayroundbased_gamerules.cpp
  EntityFlame.h
  hl2/npc_alyx.h
  hl2mp/grenade_satchel.h
  hl2mp/grenade_tripmine.h
  hl2mp/hl2mp_bot_temp.h
  hl2mp/hl2mp_gameinterface.h
  hl2mp/hl2mp_player.h
  hl2mp/te_hl2mp_shotgun_shot.h
  team_control_point.h
  team_control_point_master.h
  team_control_point_round.h
  team_objectiveresource.h
  team_train_watcher.h
  trigger_area_capture.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/hl2mp_gamerules.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/hl2mp_player_shared.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/hl2mp_weapon_parse.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_ar2.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbase.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbase_machinegun.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_hl2mpbasehlmpcombatweapon.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_physcannon.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_rpg.h
  ${SE_ROOT_DIR}/game/shared/hl2mp/weapon_slam.h
  ${SE_ROOT_DIR}/game/shared/predicted_viewmodel.h
  ${SE_ROOT_DIR}/game/shared/teamplay_round_timer.h
)

target_compile_definitions(server_hl2mp PRIVATE
  HL2MP
)
target_include_directories(server_hl2mp PRIVATE
  generated_proto_hl2mp
  hl2mp
  ${SE_ROOT_DIR}/game/shared/hl2mp
)

if (SE_OS_WIN)
  target_include_directories(server_hl2mp PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/server/hl2mp>
  )
endif()

se_target_precompile_header(server_hl2mp cbase.h)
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
  TARGET_DIRECTORY server_hl2mp
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
