# Converted from tools/actbusy/actbusy.vpc (VPC). Platforms: win.

se_add_shared_library(actbusy OUTPUT WIN bin/${SE_PLATSUBDIR}/tools/${SE_PLATSUBDIR}/actbusy.dll)

target_sources(actbusy PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  actbusydoc.cpp
  actbusytool.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  actbusydoc.h
  actbusytool.h
)

target_link_libraries(actbusy PRIVATE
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
