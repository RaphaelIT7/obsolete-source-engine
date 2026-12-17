# Converted from game/client/client_hl2mp.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(client_hl2mp OUTPUT WIN hl2mp/bin/${SE_PLATSUBDIR}/client.dll LINUX hl2mp/bin/client64.so MAC hl2mp/bin/client.dylib)
se_client_base(client_hl2mp)

target_sources(client_hl2mp PRIVATE
  c_team_train_watcher.cpp
  hl2/c_weapon__stubs_hl2.cpp
  hl2/hl2_clientmode.cpp
  hl2/hud_quickinfo.cpp
  hl2mp/c_hl2mp_player.cpp
  hl2mp/c_te_hl2mp_shotgun_shot.cpp
  hl2mp/clientmode_hl2mpnormal.cpp
  hl2mp/hl2mp_hud_chat.cpp
  hl2mp/hl2mp_hud_target_id.cpp
  hl2mp/hl2mp_hud_team.cpp
  hl2mp/hud_deathnotice.cpp
  hl2mp/ui/backgroundpanel.cpp
  hl2mp/ui/hl2mpclientscoreboard.cpp
  hl2mp/ui/hl2mptextwindow.cpp
  hud_voicestatus.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/hl2_usermessages.cpp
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
  c_team_train_watcher.h
  hl2mp/c_hl2mp_player.h
  hl2mp/clientmode_hl2mpnormal.h
  hl2mp/hl2mp_hud_chat.h
  hl2mp/ui/backgroundpanel.h
  hl2mp/ui/hl2mpclientscoreboard.h
  hl2mp/ui/hl2mptextwindow.h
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

target_compile_definitions(client_hl2mp PRIVATE
  HL2MP
)
target_include_directories(client_hl2mp PRIVATE
  generated_proto_hl2mp
  hl2mp/ui
  hl2mp
  ${SE_ROOT_DIR}/game/shared/hl2mp
)

if (SE_OS_WIN)
  target_include_directories(client_hl2mp PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/client/hl2mp>
  )
endif()

se_target_precompile_header(client_hl2mp cbase.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/client_class.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/common/compiledcaptionswap.cpp
  ${SE_ROOT_DIR}/public/crtmemdebug.cpp
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/dt_recv.cpp
  ${SE_ROOT_DIR}/public/dt_utlvector_common.cpp
  ${SE_ROOT_DIR}/public/dt_utlvector_recv.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  hud_lcd.cpp
  in_mouse.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/game/shared/interval.cpp
  ${SE_ROOT_DIR}/public/jigglebones.cpp
  ${SE_ROOT_DIR}/common/language.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  mumble.cpp
  ${SE_ROOT_DIR}/public/networkvar.cpp
  ${SE_ROOT_DIR}/public/posedebugger.cpp
  ${SE_ROOT_DIR}/common/randoverride.cpp
  ${SE_ROOT_DIR}/public/renamed_recvtable_compat.cpp
  rendertexture.cpp
  ${SE_ROOT_DIR}/public/rope_physics.cpp
  ${SE_ROOT_DIR}/public/scratchpad3d.cpp
  ${SE_ROOT_DIR}/public/ScratchPadUtils.cpp
  ${SE_ROOT_DIR}/public/sentence.cpp
  ${SE_ROOT_DIR}/game/shared/sheetsimulator.cpp
  ${SE_ROOT_DIR}/public/simple_physics.cpp
  ${SE_ROOT_DIR}/common/steamid.cpp
  ${SE_ROOT_DIR}/public/stringregistry.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/vallocator.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  TARGET_DIRECTORY client_hl2mp
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
