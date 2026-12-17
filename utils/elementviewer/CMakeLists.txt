# Converted from utils/elementviewer/elementviewer.vpc (VPC). Platforms: win.

se_add_executable(elementviewer WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/elementviewer.exe)

target_sources(elementviewer PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  elementviewer.cpp
  elementviewerpanel.cpp
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  elementviewer.h
)

target_compile_definitions(elementviewer PRIVATE
  EXENAME=elementviewer
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_include_directories(elementviewer PRIVATE
  ${SE_ROOT_DIR}/vgui2/include
  ${SE_ROOT_DIR}/vgui2/controls
)
target_link_libraries(elementviewer PRIVATE
  comctl32
  odbc32
  odbccp32
  Rpcrt4
  User32
  Shell32
  appframework
  datamodel
  dme_controls
  dmserializers
  dmxloader
  mathlib
  matsys_controls
  movieobjects
  sfmobjects
  tier0
  tier1
  tier2
  tier3
  vgui_controls
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(elementviewer PRIVATE /NXCOMPAT)
endif()
