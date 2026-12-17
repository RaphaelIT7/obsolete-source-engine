# Converted from utils/dumpmatsyshelp/dumpmatsyshelp.vpc (VPC). Platforms: win.

se_add_executable(dumpmatsyshelp CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/dumpmatsyshelp.exe)

target_sources(dumpmatsyshelp PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  dumpmatsyshelp.cpp
)

target_compile_definitions(dumpmatsyshelp PRIVATE
  EXENAME=dumpmatsyshelp
)
target_link_libraries(dumpmatsyshelp PRIVATE
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(dumpmatsyshelp PRIVATE /NXCOMPAT)
endif()
