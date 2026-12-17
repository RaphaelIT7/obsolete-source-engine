# Converted from utils/normal2ssbump/normal2ssbump.vpc (VPC). Platforms: win.

se_add_executable(normal2ssbump CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/normal2ssbump.exe)

target_sources(normal2ssbump PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  normal2ssbump.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(normal2ssbump PRIVATE
  EXENAME=normal2ssbump
)
target_link_libraries(normal2ssbump PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(normal2ssbump PRIVATE /NXCOMPAT)
endif()
