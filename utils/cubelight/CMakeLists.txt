# Converted from utils/cubelight/cubelight.vpc (VPC). Platforms: win.

se_add_executable(cubelight CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/cubelight.exe)

target_sources(cubelight PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  cubelight.cpp
)

target_compile_definitions(cubelight PRIVATE
  EXENAME=cubelight
)
target_link_libraries(cubelight PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(cubelight PRIVATE /NXCOMPAT)
endif()
