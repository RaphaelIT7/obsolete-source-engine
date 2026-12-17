# Converted from utils/vtfscrew/vtfscrew.vpc (VPC). Platforms: win.

se_add_executable(vtfscrew CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vtfscrew.exe)

target_sources(vtfscrew PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vtfscrew.cpp
)

target_compile_definitions(vtfscrew PRIVATE
  EXENAME=vtfscrew
)
target_link_libraries(vtfscrew PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
  vtf
)

if (SE_OS_WIN)
  target_link_options(vtfscrew PRIVATE /NXCOMPAT)
endif()
