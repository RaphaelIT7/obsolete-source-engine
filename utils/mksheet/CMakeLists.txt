# Converted from utils/mksheet/mksheet.vpc (VPC). Platforms: win.

se_add_executable(mksheet CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/mksheet.exe)

target_sources(mksheet PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  mksheet.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(mksheet PRIVATE
  EXENAME=mksheet
)
target_link_libraries(mksheet PRIVATE
  bitmap
  mathlib
  raytrace
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(mksheet PRIVATE /NXCOMPAT)
endif()
