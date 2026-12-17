# Converted from utils/vmf_tweak/vmf_tweak.vpc (VPC). Platforms: win.

se_add_executable(vmf_tweak CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vmf_tweak.exe)

target_sources(vmf_tweak PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/chunkfile.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  stdafx.cpp
  vmf_tweak.cpp
  ${SE_ROOT_DIR}/public/chunkfile.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/tier1/tokenreader.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  stdafx.h
)

target_compile_definitions(vmf_tweak PRIVATE
  EXENAME=vmf_tweak
)
target_include_directories(vmf_tweak PRIVATE
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(vmf_tweak PRIVATE
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vmf_tweak PRIVATE /NXCOMPAT)
endif()
