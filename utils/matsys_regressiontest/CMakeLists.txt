# Converted from utils/matsys_regressiontest/matsys_regressiontest.vpc (VPC). Platforms: win.

se_add_executable(matsys_regressiontest WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/matsys_regressiontest.exe)

target_sources(matsys_regressiontest PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  matsys_regressiontest.cpp
)

target_compile_definitions(matsys_regressiontest PRIVATE
  EXENAME=matsys_regressiontest
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(matsys_regressiontest PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)
# not in the repo, VPC cant link these either
target_link_options(matsys_regressiontest PRIVATE
  ${SE_ROOT_DIR}/lib/public/nvtc.lib
)

if (SE_OS_WIN)
  target_link_options(matsys_regressiontest PRIVATE /NXCOMPAT)
endif()
