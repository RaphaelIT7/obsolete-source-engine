# Converted from utils/vbspinfo/vbspinfo.vpc (VPC). Platforms: win.

se_add_executable(vbspinfo CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vbspinfo.exe)

target_sources(vbspinfo PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/lumpfiles.cpp
  ${SE_ROOT_DIR}/public/scratchpad3d.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  ${SE_ROOT_DIR}/utils/common/bsplib.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  vbspinfo.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/filesystem_init.h
  ${SE_ROOT_DIR}/public/iscratchpad3d.h
  ${SE_ROOT_DIR}/public/lumpfiles.h
  ${SE_ROOT_DIR}/public/zip_utils.h
  ${SE_ROOT_DIR}/utils/common/bsplib.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(vbspinfo PRIVATE
  EXENAME=vbspinfo
  DONT_PROTECT_FILEIO_FUNCTIONS
)
target_link_libraries(vbspinfo PRIVATE
  odbc32
  odbccp32
  lzma
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vbspinfo PRIVATE /NXCOMPAT)
endif()
