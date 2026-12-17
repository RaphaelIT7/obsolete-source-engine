# Converted from utils/modelbrowser/modelbrowser.vpc (VPC). Platforms: win.

se_add_executable(modelbrowser WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/modelbrowser.exe)

target_sources(modelbrowser PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  modelbrowser.cpp
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
)

target_compile_definitions(modelbrowser PRIVATE
  EXENAME=modelbrowser
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_include_directories(modelbrowser PRIVATE
  ${SE_ROOT_DIR}/vgui2/include
  ${SE_ROOT_DIR}/vgui2/controls
)
target_link_libraries(modelbrowser PRIVATE
  comctl32
  odbc32
  odbccp32
  Rpcrt4
  appframework
  dmxloader
  mathlib
  matsys_controls
  tier0
  tier1
  tier2
  tier3
  vgui_controls
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(modelbrowser PRIVATE /NXCOMPAT)
endif()
