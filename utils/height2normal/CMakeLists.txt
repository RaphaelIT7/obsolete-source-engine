# Converted from utils/height2normal/height2normal.vpc (VPC). Platforms: win.

se_add_executable(height2normal CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/height2normal.exe)

target_sources(height2normal PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  height2normal.cpp
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(height2normal PRIVATE
  EXENAME=height2normal
)
target_link_libraries(height2normal PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(height2normal PRIVATE /NXCOMPAT)
endif()
