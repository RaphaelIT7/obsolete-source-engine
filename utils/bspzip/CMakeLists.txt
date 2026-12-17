# Converted from utils/bspzip/bspzip.vpc (VPC). Platforms: win.

se_add_executable(bspzip CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/bspzip.exe)

target_sources(bspzip PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/lumpfiles.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  bspzip.cpp
  ${SE_ROOT_DIR}/utils/common/bsplib.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  ${SE_ROOT_DIR}/public/bspfile.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/tier1/characterset.h
  ${SE_ROOT_DIR}/public/zip_utils.h
  ${SE_ROOT_DIR}/utils/common/bsplib.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(bspzip PRIVATE
  EXENAME=bspzip
  ZIP_SUPPORT_LZMA_ENCODE
)
target_link_libraries(bspzip PRIVATE
  lzma
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(bspzip PRIVATE /NXCOMPAT)
endif()
