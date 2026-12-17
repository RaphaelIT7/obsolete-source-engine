# Converted from game/client/client_hl2.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(client_hl2 OUTPUT WIN hl2/bin/${SE_PLATSUBDIR}/client.dll LINUX hl2/bin/client64.so MAC hl2/bin/client.dylib)
se_client_base(client_hl2)

target_sources(client_hl2 PRIVATE
  death.cpp
  hl2/c_weapon__stubs_hl2.cpp
  hl2/c_weapon_physcannon.cpp
  hl2/c_weapon_stunstick.cpp
  hl2/clientmode_hlnormal.cpp
  hl2/hl2_clientmode.cpp
  hl2/hud_quickinfo.cpp
  hud_chat.cpp
  hud_posture.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/achievements_hl2.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/hl2_usermessages.cpp
  ${SE_ROOT_DIR}/game/shared/weapon_parse_default.cpp
  hl2/clientmode_hlnormal.h
)

target_include_directories(client_hl2 PRIVATE
  generated_proto_hl2
)

if (SE_OS_WIN)
  target_include_directories(client_hl2 PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/client/hl2>
  )
endif()

se_target_precompile_header(client_hl2 cbase.h)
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
  TARGET_DIRECTORY client_hl2
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
