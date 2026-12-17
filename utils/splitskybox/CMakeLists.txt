# Converted from utils/splitskybox/splitskybox.vpc (VPC). Platforms: win.

se_add_executable(splitskybox CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/splitskybox.exe)

target_sources(splitskybox PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  splitskybox.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/filesystem_init.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(splitskybox PRIVATE
  EXENAME=splitskybox
)
target_link_libraries(splitskybox PRIVATE
  bitmap
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(splitskybox PRIVATE /NXCOMPAT)
endif()
