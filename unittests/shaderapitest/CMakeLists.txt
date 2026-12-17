# Converted from unittests/shaderapitest/shaderapitest.vpc (VPC). Platforms: win.

se_add_executable(shaderapitest WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/shaderapitest.exe)

target_sources(shaderapitest PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  shaderapitest.cpp
)

target_compile_definitions(shaderapitest PRIVATE
  EXENAME=shaderapitest
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(shaderapitest PRIVATE
  appframework
  tier0
  tier1
  tier2
  vstdlib
)
# not in the repo, VPC cant link these either
target_link_options(shaderapitest PRIVATE
  ${SE_ROOT_DIR}/lib/common/x64/libbz2.lib
)

if (SE_OS_WIN)
  target_link_options(shaderapitest PRIVATE /NXCOMPAT)
endif()
