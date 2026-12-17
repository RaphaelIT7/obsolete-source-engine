# Converted from utils/height2ssbump/height2ssbump.vpc (VPC). Platforms: win.

se_add_executable(height2ssbump CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/height2ssbump.exe)

target_sources(height2ssbump PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  height2ssbump.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(height2ssbump PRIVATE
  EXENAME=height2ssbump
)
target_link_libraries(height2ssbump PRIVATE
  bitmap
  mathlib
  raytrace
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(height2ssbump PRIVATE /NXCOMPAT)
endif()
