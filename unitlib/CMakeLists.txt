# Converted from unitlib/unitlib.vpc (VPC). Platforms: win.

se_add_shared_library(unitlib OUTPUT WIN bin/${SE_PLATSUBDIR}/unitlib.dll)

target_sources(unitlib PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  unitlib.cpp
  ${SE_ROOT_DIR}/public/unitlib/unitlib.h
)

target_compile_definitions(unitlib PRIVATE
  UNITLIB_DLL_EXPORT
  fopen=dont_use_fopen
)
target_link_libraries(unitlib PRIVATE
  odbc32
  odbccp32
  tier0
  tier1
  vstdlib
)
