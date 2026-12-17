# Converted from tools/commedit/commedit.vpc (VPC). Platforms: win.

se_add_shared_library(commedit OUTPUT WIN bin/${SE_PLATSUBDIR}/tools/${SE_PLATSUBDIR}/commedit.dll)

target_sources(commedit PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  commeditdoc.cpp
  commedittool.cpp
  commentarynodebrowserpanel.cpp
  commentarypropertiespanel.cpp
  dmecommentarynodeentity.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  commeditdoc.h
  commedittool.h
  commentarynodebrowserpanel.h
  commentarypropertiespanel.h
  dmecommentarynodeentity.h
)

target_compile_definitions(commedit PRIVATE
  COMMEDIT_EXPORTS
)
target_include_directories(commedit PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/tools/common
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(commedit PRIVATE
  Psapi
  Shell32
  User32
  datamodel
  dme_controls
  dmserializers
  mathlib
  matsys_controls
  movieobjects
  sfmobjects
  tier0
  tier1
  tier2
  tier3
  toolutils
  vgui_controls
  vstdlib
)
