# Converted from utils/sceneviewer/sceneviewer.vpc (VPC). Platforms: win.

se_add_executable(sceneviewer WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/sceneviewer.exe)

target_sources(sceneviewer PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  clipviewpanel.cpp
  sceneviewer.cpp
  sceneviewerpanel.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  clipviewpanel.h
  sceneviewer.h
  SceneViewerPanel.h
)

target_compile_definitions(sceneviewer PRIVATE
  EXENAME=sceneviewer
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(sceneviewer PRIVATE
  Rpcrt4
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
  target_link_options(sceneviewer PRIVATE /NXCOMPAT)
endif()
