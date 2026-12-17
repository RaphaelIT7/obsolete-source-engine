# Converted from unittests/tier1test/tier1test.vpc (VPC). Platforms: win.

se_add_shared_library(tier1test OUTPUT WIN bin/unittests/${SE_PLATSUBDIR}/tier1test.dll)

target_sources(tier1test PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  commandbuffertest.cpp
  processtest.cpp
  tier1test.cpp
  utlstringtest.cpp
)

target_compile_definitions(tier1test PRIVATE
  TIER1TEST_EXPORTS
)
target_link_libraries(tier1test PRIVATE
  mathlib
  tier0
  tier1
  unitlib
  vstdlib
)
