# Converted from utils/shadercompile_launcher/shadercompile_launcher.vpc (VPC). Platforms: win.

se_add_executable(shadercompile_launcher CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/shadercompile.exe)

target_sources(shadercompile_launcher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  shadercompile_launcher.cpp
  resource.h
)

target_compile_definitions(shadercompile_launcher PRIVATE
  EXENAME=shadercompile
)
target_link_libraries(shadercompile_launcher PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(shadercompile_launcher PRIVATE /NXCOMPAT)
endif()
