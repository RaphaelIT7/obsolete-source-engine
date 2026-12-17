# Converted from utils/unittest/unittest.vpc (VPC). Platforms: win.

se_add_executable(unittest CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/unittest.exe)

target_sources(unittest PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  unittest.cpp
)

target_compile_definitions(unittest PRIVATE
  EXENAME=unittest
  PROTECTED_THINGS_DISABLE
)
target_link_libraries(unittest PRIVATE
  appframework
  tier0
  tier1
  unitlib
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(unittest PRIVATE /NXCOMPAT)
endif()
