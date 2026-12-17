# Converted from utils/vcdimport/vcdimport.vpc (VPC). Platforms: win.

se_add_executable(vcdimport CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vcdimport.exe)

target_sources(vcdimport PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/movieobjects/importintovcd.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vcdimport.cpp
)

target_compile_definitions(vcdimport PRIVATE
  EXENAME=vcdimport
)
target_include_directories(vcdimport PRIVATE
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(vcdimport PRIVATE
  appframework
  choreoobjects
  datamodel
  dmserializers
  mathlib
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vcdimport PRIVATE /NXCOMPAT)
endif()
