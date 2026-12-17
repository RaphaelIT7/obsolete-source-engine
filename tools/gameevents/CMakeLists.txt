# Converted from tools/gameevents/gameevents.vpc (VPC). Platforms: win.

se_add_shared_library(gameevents OUTPUT WIN bin/tools/${SE_PLATSUBDIR}/gameevents.dll)

target_sources(gameevents PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  gameeventeditdoc.cpp
  gameeventeditpanel.cpp
  gameevents.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  gameeventeditdoc.h
  gameeventeditpanel.h
)

target_compile_definitions(gameevents PRIVATE
  GAMEEVENTS_EXPORTS
)
target_include_directories(gameevents PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/tools/common
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(gameevents PRIVATE
  Psapi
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
