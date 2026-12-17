# Converted from hammer_launcher/hammer_launcher.vpc (VPC). Platforms: win.

se_add_executable(hammer_launcher WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/hammer.exe)

target_sources(hammer_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  main.cpp
)

target_compile_definitions(hammer_launcher PRIVATE
  EXENAME=hammer
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(hammer_launcher PRIVATE
  User32
  Wsock32
  appframework
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(hammer_launcher PRIVATE /NXCOMPAT)
endif()
