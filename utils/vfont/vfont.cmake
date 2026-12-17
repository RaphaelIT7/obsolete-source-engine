# Converted from utils/vfont/vfont.vpc (VPC). Platforms: win.

se_add_executable(vfont CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vfont.exe)

target_sources(vfont PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vfont.cpp
)

target_compile_definitions(vfont PRIVATE
  EXENAME=vfont
)
target_link_libraries(vfont PRIVATE
  WinMM
  comctl32
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vfont PRIVATE /NXCOMPAT)
endif()
