# Converted from tools/vcdblock/vcdblock.vpc (VPC). Platforms: win.

se_add_shared_library(vcdblock OUTPUT WIN bin/${SE_PLATSUBDIR}/tools/${SE_PLATSUBDIR}/vcdblock.dll)

target_sources(vcdblock PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  dmevmfentity.cpp
  infotargetbrowserpanel.cpp
  infotargetpropertiespanel.cpp
  vcdblockdoc.cpp
  vcdblocktool.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  dmevmfentity.h
  infotargetbrowserpanel.h
  infotargetpropertiespanel.h
  vcdblockdoc.h
  vcdblocktool.h
)

target_compile_definitions(vcdblock PRIVATE
  VCDBLOCK_EXPORTS
)
target_include_directories(vcdblock PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/tools/common
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(vcdblock PRIVATE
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
