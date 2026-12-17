# Converted from utils/mdlinfo/mdlinfo.vpc (VPC). Platforms: win.

se_add_executable(mdlinfo CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/mdlinfo.exe)

target_sources(mdlinfo PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  main.cpp
)

target_compile_definitions(mdlinfo PRIVATE
  EXENAME=mdlinfo
)
target_link_libraries(mdlinfo PRIVATE
  appframework
  mathlib
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(mdlinfo PRIVATE /NXCOMPAT)
endif()
