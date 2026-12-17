# Converted from utils/remoteshadercompile/remoteshadercompile.vpc (VPC). Platforms: win.

se_add_executable(remoteshadercompile CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/remoteshadercompile.exe)

target_sources(remoteshadercompile PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  remoteshadercompile.cpp
  resource.h
)

target_compile_definitions(remoteshadercompile PRIVATE
  EXENAME=remoteshadercompile
)
target_link_libraries(remoteshadercompile PRIVATE
  ws2_32
  D3DCompiler
  tier0
)

if (SE_OS_WIN)
  target_link_options(remoteshadercompile PRIVATE /NXCOMPAT)
endif()
