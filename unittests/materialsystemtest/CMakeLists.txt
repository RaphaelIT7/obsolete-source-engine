# Converted from unittests/materialsystemtest/materialsystemtest.vpc (VPC). Platforms: win.

se_add_executable(materialsystemtest WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/materialsystemtest.exe)

target_sources(materialsystemtest PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  materialsystemtest.cpp
)

target_compile_definitions(materialsystemtest PRIVATE
  EXENAME=materialsystemtest
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(materialsystemtest PRIVATE
  appframework
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(materialsystemtest PRIVATE /NXCOMPAT)
endif()
