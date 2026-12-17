# Converted from tools/foundry/foundry.vpc (VPC). Platforms: win.

se_add_shared_library(foundry OUTPUT WIN bin/${SE_PLATSUBDIR}/tools/${SE_PLATSUBDIR}/foundry.dll)

target_sources(foundry PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  DmeVMFEntity.cpp
  entityreportpanel.cpp
  foundrydoc.cpp
  foundrytool.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  DmeVMFEntity.h
  entityreportpanel.h
  foundrydoc.h
  foundrytool.h
)

target_compile_definitions(foundry PRIVATE
  FOUNDRY_EXPORTS
)
target_include_directories(foundry PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(foundry PRIVATE
  Psapi
  Shell32
  User32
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
  toolutils
  vgui_controls
  vstdlib
)
