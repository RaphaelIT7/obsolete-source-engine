# Converted from game/client/client_episodic.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(client_episodic OUTPUT WIN episodic/bin/${SE_PLATSUBDIR}/client.dll LINUX episodic/bin/client64.so MAC episodic/bin/client.dylib)
se_client_base(client_episodic)

target_sources(client_episodic PRIVATE
  death.cpp
  episodic/c_npc_advisor.cpp
  episodic/c_npc_puppet.cpp
  episodic/c_prop_scalable.cpp
  episodic/c_vehicle_jeep_episodic.cpp
  episodic/c_weapon_hopwire.cpp
  episodic/episodic_screenspaceeffects.cpp
  episodic/flesh_internal_material_proxy.cpp
  hl2/c_weapon__stubs_hl2.cpp
  hl2/c_weapon_physcannon.cpp
  hl2/c_weapon_stunstick.cpp
  hl2/clientmode_hlnormal.cpp
  hl2/hl2_clientmode.cpp
  hl2/hud_locator.cpp
  hl2/hud_quickinfo.cpp
  hl2/hud_radar.cpp
  hud_chat.cpp
  hud_posture.cpp
  ${SE_ROOT_DIR}/game/shared/episodic/achievements_ep1.cpp
  ${SE_ROOT_DIR}/game/shared/episodic/achievements_ep2.cpp
  ${SE_ROOT_DIR}/game/shared/episodic/achievements_epx.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/hl2_usermessages.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/survival_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/weapon_parse_default.cpp
  episodic/episodic_screenspaceeffects.h
  hl2/clientmode_hlnormal.h
  hl2/hud_radar.h
  ${SE_ROOT_DIR}/game/shared/episodic/npc_advisor_shared.h
)

target_compile_definitions(client_episodic PRIVATE
  HL2_EPISODIC
)
target_include_directories(client_episodic PRIVATE
  ${SE_ROOT_DIR}/game/shared/episodic
  generated_proto_episodic
)

if (SE_OS_POSIX)
  target_include_directories(client_episodic PRIVATE
    episodic
  )
endif()

if (SE_OS_WIN)
  target_include_directories(client_episodic PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/client/episodic>
  )
endif()

se_target_precompile_header(client_episodic cbase.h)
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
  TARGET_DIRECTORY client_episodic
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
