# Converted from tools/sampletool/sampletool.vpc (VPC). Platforms: win.

se_add_shared_library(sampletool OUTPUT WIN bin/tools/${SE_PLATSUBDIR}/sampletool.dll)

target_sources(sampletool PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  cbase.cpp
  sampletool.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  cbase.h
)

target_compile_definitions(sampletool PRIVATE
  SAMPLETOOL_EXPORTS
)
target_include_directories(sampletool PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/tools/common
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(sampletool PRIVATE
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

se_target_precompile_header(sampletool cbase.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  TARGET_DIRECTORY sampletool
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
