# Converted from utils/pfmcomp/pfmcomp.vpc (VPC). Platforms: win.

se_add_executable(pfmcomp CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/pfmcomp.exe)

target_sources(pfmcomp PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/chunkfile.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/ScratchPadUtils.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  pfmcomp.cpp
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
)

target_compile_definitions(pfmcomp PRIVATE
  EXENAME=pfmcomp
)
target_link_libraries(pfmcomp PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(pfmcomp PRIVATE /NXCOMPAT)
endif()
