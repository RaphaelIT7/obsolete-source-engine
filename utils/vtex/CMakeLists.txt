# Converted from utils/vtex/vtex_launcher.vpc (VPC). Platforms: win.

se_add_executable(vtex_launcher CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vtex.exe)

target_sources(vtex_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vtex_launcher.cpp
  ${SE_ROOT_DIR}/public/ilaunchabledll.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
)

target_compile_definitions(vtex_launcher PRIVATE
  EXENAME=vtex
  PROTECTED_THINGS_DISABLE
)
target_link_libraries(vtex_launcher PRIVATE
  odbc32
  odbccp32
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vtex_launcher PRIVATE /NXCOMPAT)
endif()
