# Converted from utils/vrad_launcher/vrad_launcher.vpc (VPC). Platforms: win.

se_add_executable(vrad_launcher CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vrad.exe)

target_sources(vrad_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  stdafx.cpp
  vrad_launcher.cpp
  ${SE_ROOT_DIR}/public/ivraddll.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  stdafx.h
)

target_compile_definitions(vrad_launcher PRIVATE
  EXENAME=vrad
)
target_link_libraries(vrad_launcher PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vrad_launcher PRIVATE /NXCOMPAT)
endif()
