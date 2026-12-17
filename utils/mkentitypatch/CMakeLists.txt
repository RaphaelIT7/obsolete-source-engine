# Converted from utils/mkentitypatch/mkentitypatch.vpc (VPC). Platforms: win.

se_add_executable(mkentitypatch CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/mkentitypatch.exe)

target_sources(mkentitypatch PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/lumpfiles.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  ${SE_ROOT_DIR}/utils/common/bsplib.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  mkentitypatch.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/lumpfiles.h
  ${SE_ROOT_DIR}/utils/common/bsplib.h
)

target_compile_definitions(mkentitypatch PRIVATE
  EXENAME=mkentitypatch
  DONT_PROTECT_FILEIO_FUNCTIONS
)
target_link_libraries(mkentitypatch PRIVATE
  appframework
  lzma
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(mkentitypatch PRIVATE /NXCOMPAT)
endif()
