# Converted from unittests/tier3test/tier3test.vpc (VPC). Platforms: win.

se_add_shared_library(tier3test OUTPUT WIN bin/unittests/${SE_PLATSUBDIR}/tier3test.dll)

target_sources(tier3test PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  tier3test.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/movieobjects/dmx_to_vcd.h
)

target_compile_definitions(tier3test PRIVATE
  TIER3TEST_EXPORTS
)
target_link_libraries(tier3test PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  tier3
  unitlib
  vstdlib
)
