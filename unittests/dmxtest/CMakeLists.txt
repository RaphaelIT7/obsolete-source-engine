# Converted from unittests/dmxtest/dmxtest.vpc (VPC). Platforms: win.

se_add_shared_library(dmxtest OUTPUT WIN bin/unittests/${SE_PLATSUBDIR}/dmxtest.dll)

target_sources(dmxtest PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/movieobjects/dmx_to_vcd.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  dmxtest.cpp
  dmxtest_dmeloglayers.cpp
  dmxtest_vcdtodme.cpp
  dmxtestarray.cpp
  dmxtestdmelog.cpp
  dmxtestloader.cpp
  dmxtestnotify.cpp
  dmxtestserialization.cpp
  dmxtestundoredo.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/movieobjects/dmx_to_vcd.h
)

target_compile_definitions(dmxtest PRIVATE
  DMXTEST_EXPORTS
)
target_include_directories(dmxtest PRIVATE
  ${SE_ROOT_DIR}/game/shared
  ${SE_ROOT_DIR}/utils/common
)
target_link_libraries(dmxtest PRIVATE
  choreoobjects
  datamodel
  dmserializers
  dmxloader
  mathlib
  movieobjects
  tier0
  tier1
  tier2
  tier3
  unitlib
  vstdlib
)
