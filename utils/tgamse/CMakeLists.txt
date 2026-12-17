# Converted from utils/tgamse/tgamse.vpc (VPC). Platforms: win.

se_add_executable(tgamse CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/tgamse.exe)

target_sources(tgamse PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  tgamse.cpp
)

target_compile_definitions(tgamse PRIVATE
  EXENAME=tgamse
)
target_link_libraries(tgamse PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(tgamse PRIVATE /NXCOMPAT)
endif()
