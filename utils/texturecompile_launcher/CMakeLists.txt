# Converted from utils/texturecompile_launcher/texturecompile_launcher.vpc (VPC). Platforms: win.

se_add_executable(texturecompile_launcher CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/texturecompile.exe)

target_sources(texturecompile_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  texturecompile_launcher.cpp
)

target_compile_definitions(texturecompile_launcher PRIVATE
  EXENAME=texturecompile
)
target_link_libraries(texturecompile_launcher PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(texturecompile_launcher PRIVATE /NXCOMPAT)
endif()
