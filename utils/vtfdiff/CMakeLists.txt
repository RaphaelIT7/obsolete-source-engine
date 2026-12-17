# Converted from utils/vtfdiff/vtfdiff.vpc (VPC). Platforms: win.

se_add_executable(vtfdiff CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vtfdiff.exe)

target_sources(vtfdiff PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vtfdiff.cpp
)

target_compile_definitions(vtfdiff PRIVATE
  EXENAME=vtfdiff
)
target_link_libraries(vtfdiff PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
  vtf
)

if (SE_OS_WIN)
  target_link_options(vtfdiff PRIVATE /NXCOMPAT)
endif()
