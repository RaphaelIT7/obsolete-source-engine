# Converted from utils/vfont/vfont_decompiler.vpc (VPC). Platforms: win.

se_add_executable(vfont_decompiler CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vfont_decompiler.exe)

target_sources(vfont_decompiler PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  vfont_decompiler.cpp
)

target_compile_definitions(vfont_decompiler PRIVATE
  EXENAME=vfont_decompiler
)
target_link_libraries(vfont_decompiler PRIVATE
  WinMM
  comctl32
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vfont_decompiler PRIVATE /NXCOMPAT)
endif()
