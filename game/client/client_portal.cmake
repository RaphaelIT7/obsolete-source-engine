# Converted from game/client/client_portal.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(client_portal OUTPUT WIN portal/bin/${SE_PLATSUBDIR}/client.dll LINUX portal/bin/client64.so MAC portal/bin/client.dylib)
se_client_base(client_portal)

target_sources(client_portal PRIVATE
  death.cpp
  episodic/c_vehicle_jeep_episodic.cpp
  episodic/c_weapon_hopwire.cpp
  episodic/flesh_internal_material_proxy.cpp
  hl2/c_weapon_stunstick.cpp
  hl2/hud_bonusprogress.cpp
  hl2/hud_radar.cpp
  hud_chat.cpp
  portal/c_env_lightraill_endpoint.cpp
  portal/c_env_portal_path_track.cpp
  portal/c_func_liquidportal.cpp
  portal/c_neurotoxin_countdown.cpp
  portal/c_npc_portal_turret_floor.cpp
  portal/c_npc_rocket_turret.cpp
  portal/c_portal_player.cpp
  portal/c_portal_radio.cpp
  portal/C_PortalGhostRenderable.cpp
  portal/c_prop_energy_ball.cpp
  portal/c_prop_portal.cpp
  portal/c_prop_portal_stats_display.cpp
  portal/c_weapon_physcannon.cpp
  portal/c_weapon_portalgun.cpp
  portal/c_weapon_stubs_portal.cpp
  portal/clientmode_portal.cpp
  portal/fx_portal.cpp
  portal/hud_quickinfo.cpp
  portal/MaterialProxy_Portal_PickAlphaMask.cpp
  portal/materialproxy_portalstatic.cpp
  portal/portal_credits.cpp
  portal/Portal_DynamicMeshRenderingUtils.cpp
  portal/portal_hud_crosshair.cpp
  portal/portal_render_targets.cpp
  portal/PortalRender.cpp
  portal/portalrenderable_flatbasic.cpp
  portal/vgui_neurotoxin_countdown_screen.cpp
  portal/vgui_portal_stats_display_screen.cpp
  ${SE_ROOT_DIR}/game/shared/hl2/survival_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/Multiplayer/multiplayer_animstate.cpp
  ${SE_ROOT_DIR}/game/shared/portal/achievements_portal.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_collideable_enumerator.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_gamemovement.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_gamerules.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_player_shared.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_playeranimstate.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_shareddefs.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_usermessages.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_util_shared.cpp
  ${SE_ROOT_DIR}/game/shared/portal/portal_weapon_parse.cpp
  ${SE_ROOT_DIR}/game/shared/portal/PortalSimulation.cpp
  ${SE_ROOT_DIR}/game/shared/portal/prop_portal_shared.cpp
  ${SE_ROOT_DIR}/game/shared/portal/StaticCollisionPolyhedronCache.cpp
  ${SE_ROOT_DIR}/game/shared/portal/weapon_portalbase.cpp
  ${SE_ROOT_DIR}/game/shared/portal/weapon_portalbasecombatweapon.cpp
  ${SE_ROOT_DIR}/game/shared/portal/weapon_portalgun_shared.cpp
  hl2/clientmode_hlnormal.h
  portal/c_func_liquidportal.h
  portal/c_neurotoxin_countdown.h
  portal/c_portal_player.h
  portal/C_PortalGhostRenderable.h
  portal/c_prop_portal.h
  portal/c_prop_portal_stats_display.h
  portal/c_weapon_portalgun.h
  portal/clientmode_portal.h
  portal/Portal_DynamicMeshRenderingUtils.h
  portal/portal_hud_crosshair.h
  portal/portal_render_targets.h
  portal/PortalRender.h
  portal/portalrenderable_flatbasic.h
  ${SE_ROOT_DIR}/game/shared/Multiplayer/multiplayer_animstate.h
  ${SE_ROOT_DIR}/game/shared/portal/env_lightrail_endpoint_shared.h
  ${SE_ROOT_DIR}/game/shared/portal/env_portal_path_track_shared.h
  ${SE_ROOT_DIR}/game/shared/portal/portal_collideable_enumerator.h
  ${SE_ROOT_DIR}/game/shared/portal/portal_gamerules.h
  ${SE_ROOT_DIR}/game/shared/portal/portal_player_shared.h
  ${SE_ROOT_DIR}/game/shared/portal/portal_playeranimstate.h
  ${SE_ROOT_DIR}/game/shared/portal/portal_shareddefs.h
  ${SE_ROOT_DIR}/game/shared/portal/portal_util_shared.h
  ${SE_ROOT_DIR}/game/shared/portal/PortalSimulation.h
  ${SE_ROOT_DIR}/game/shared/portal/prop_portal_shared.h
  ${SE_ROOT_DIR}/game/shared/portal/StaticCollisionPolyhedronCache.h
  ${SE_ROOT_DIR}/game/shared/portal/weapon_portalbase.h
  ${SE_ROOT_DIR}/game/shared/portal/weapon_portalbasecombatweapon.h
  ${SE_ROOT_DIR}/game/shared/portal/weapon_portalgun_shared.h
)

target_compile_definitions(client_portal PRIVATE
  PORTAL
  HL2_EPISODIC
)
target_include_directories(client_portal PRIVATE
  portal
  portal/vgui
  ${SE_ROOT_DIR}/game/shared/Multiplayer
  ${SE_ROOT_DIR}/gcsdk/steamextra
  ${SE_ROOT_DIR}/game/shared/portal
  generated_proto_portal
)

if (SE_OS_WIN)
  target_include_directories(client_portal PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/game/client/portal>
  )
endif()

se_target_precompile_header(client_portal cbase.h)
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
  TARGET_DIRECTORY client_portal
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
