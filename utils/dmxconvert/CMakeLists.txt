# Converted from utils/dmxconvert/dmxconvert.vpc (VPC). Platforms: win.

se_add_executable(dmxconvert CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/dmxconvert.exe)

target_sources(dmxconvert PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  dmxconvert.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(dmxconvert PRIVATE
  EXENAME=dmxconvert
)
target_link_libraries(dmxconvert PRIVATE
  User32
  appframework
  datamodel
  dmserializers
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(dmxconvert PRIVATE /NXCOMPAT)
endif()
