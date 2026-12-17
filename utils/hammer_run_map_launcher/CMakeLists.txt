# Converted from utils/hammer_run_map_launcher/hammer_run_map_launcher.vpc (VPC). Platforms: win.

se_add_executable(hammer_run_map_launcher CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/hammer_run_map_launcher.exe)

target_sources(hammer_run_map_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  main.cpp
)

target_compile_definitions(hammer_run_map_launcher PRIVATE
  EXENAME=hammer_run_map_launcher
)

if (SE_OS_WIN)
  target_link_options(hammer_run_map_launcher PRIVATE /NXCOMPAT)
endif()
