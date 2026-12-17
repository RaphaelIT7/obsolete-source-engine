# Converted from utils/pfm2tgas/pfm2tgas.vpc (VPC). Platforms: win.

se_add_executable(pfm2tgas CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/pfm2tgas.exe)

target_sources(pfm2tgas PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  pfm2tgas.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(pfm2tgas PRIVATE
  EXENAME=pfm2tgas
)
target_link_libraries(pfm2tgas PRIVATE
  bitmap
  mathlib
  raytrace
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(pfm2tgas PRIVATE /NXCOMPAT)
endif()
