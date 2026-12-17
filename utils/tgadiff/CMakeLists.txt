# Converted from utils/tgadiff/tgadiff.vpc (VPC). Platforms: win.

se_add_executable(tgadiff CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/tgadiff.exe)

target_sources(tgadiff PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  tgadiff.cpp
)

target_compile_definitions(tgadiff PRIVATE
  EXENAME=tgadiff
)
target_link_libraries(tgadiff PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(tgadiff PRIVATE /NXCOMPAT)
endif()
