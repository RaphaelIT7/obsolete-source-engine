# Converted from utils/vvis_launcher/vvis_launcher.vpc (VPC). Platforms: win.

se_add_executable(vvis_launcher CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vvis.exe)

target_sources(vvis_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  StdAfx.cpp
  vvis_launcher.cpp
  ${SE_ROOT_DIR}/public/tier1/interface.h
  StdAfx.h
)

target_compile_definitions(vvis_launcher PRIVATE
  EXENAME=vvis
)
target_link_libraries(vvis_launcher PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vvis_launcher PRIVATE /NXCOMPAT)
endif()
