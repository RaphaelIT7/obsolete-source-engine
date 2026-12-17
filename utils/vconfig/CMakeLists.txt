# Converted from utils/vconfig/vconfig.vpc (VPC). Platforms: win.

se_add_executable(vconfig WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vconfig.exe)

target_sources(vconfig PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/common/ConfigManager.cpp
  ${SE_ROOT_DIR}/common/SourceAppInfo.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  main.cpp
  ManageGamesDialog.cpp
  VConfig.rc
  VConfigDialog.cpp
  ${SE_ROOT_DIR}/common/ConfigManager.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ManageGamesDialog.h
  resource.h
  vconfig_main.h
  VConfigDialog.h
)

target_compile_definitions(vconfig PRIVATE
  EXENAME=vconfig
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  VERSION_SAFE_STEAM_API_INTERFACES
)
target_link_libraries(vconfig PRIVATE
  appframework
  mathlib
  tier0
  tier1
  tier2
  tier3
  vgui_controls
  vstdlib
)
# not in the repo, VPC cant link these either
target_link_options(vconfig PRIVATE
  ${SE_ROOT_DIR}/lib/public/x64/steam_api.lib
)

if (SE_OS_WIN)
  target_link_options(vconfig PRIVATE /NXCOMPAT)
endif()
