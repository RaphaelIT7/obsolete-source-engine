# Converted from unittests/inputtest/inputtest.vpc (VPC). Platforms: win.

se_add_executable(inputtest WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/inputtest.exe)

target_sources(inputtest PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  inputtest.cpp
)

target_compile_definitions(inputtest PRIVATE
  EXENAME=inputtest
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(inputtest PRIVATE
  appframework
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(inputtest PRIVATE /NXCOMPAT)
endif()
