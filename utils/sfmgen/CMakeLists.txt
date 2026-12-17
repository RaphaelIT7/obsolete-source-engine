# Converted from utils/sfmgen/sfmgen.vpc (VPC). Platforms: win.

se_add_executable(sfmgen CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/sfmgen.exe)

target_sources(sfmgen PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects.cpp
  ${SE_ROOT_DIR}/public/sentence.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  sfmgen.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/sentence.h
)

target_compile_definitions(sfmgen PRIVATE
  EXENAME=sfmgen
)
target_link_libraries(sfmgen PRIVATE
  appframework
  datamodel
  dmserializers
  mathlib
  movieobjects
  sfmobjects
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(sfmgen PRIVATE /NXCOMPAT)
endif()
