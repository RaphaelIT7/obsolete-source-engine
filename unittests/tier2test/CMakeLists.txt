# Converted from unittests/tier2test/tier2test.vpc (VPC). Platforms: win.

se_add_shared_library(tier2test OUTPUT WIN bin/unittests/${SE_PLATSUBDIR}/tier2test.dll)

target_sources(tier2test PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  tier2test.cpp
)

target_compile_definitions(tier2test PRIVATE
  TIER2TEST_EXPORTS
)
target_link_libraries(tier2test PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  unitlib
  vstdlib
)
