# Converted from utils/vice/vice.vpc (VPC). Platforms: win.

se_add_executable(vice CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vice.exe)

target_sources(vice PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  vice.cpp
  ${SE_ROOT_DIR}/public/mathlib/IceKey.H
)

target_compile_definitions(vice PRIVATE
  EXENAME=vice
)
target_link_libraries(vice PRIVATE
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vice PRIVATE /NXCOMPAT)
endif()
