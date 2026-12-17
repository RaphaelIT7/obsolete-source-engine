# Converted from utils/dist2alpha/dist2alpha.vpc (VPC). Platforms: win.

se_add_executable(dist2alpha CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/dist2alpha.exe)

target_sources(dist2alpha PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/chunkfile.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/ScratchPadUtils.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  dist2alpha.cpp
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
)

target_compile_definitions(dist2alpha PRIVATE
  EXENAME=dist2alpha
)
target_link_libraries(dist2alpha PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(dist2alpha PRIVATE /NXCOMPAT)
endif()
