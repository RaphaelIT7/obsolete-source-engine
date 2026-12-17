# Converted from utils/vcdupdate/vcdupdate.vpc (VPC). Platforms: win.

se_add_executable(vcdupdate CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vcdupdate.exe)

target_sources(vcdupdate PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/sentence.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vcdupdate.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/sentence.h
)

target_compile_definitions(vcdupdate PRIVATE
  EXENAME=vcdupdate
)
target_include_directories(vcdupdate PRIVATE
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(vcdupdate PRIVATE
  appframework
  choreoobjects
  mathlib
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vcdupdate PRIVATE /NXCOMPAT)
endif()
