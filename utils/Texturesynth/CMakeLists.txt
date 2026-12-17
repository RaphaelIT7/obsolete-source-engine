# Converted from utils/Texturesynth/texturesynth.vpc (VPC). Platforms: win.

se_add_executable(texturesynth CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/texturesynth.exe)

target_sources(texturesynth PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  tsynth.cpp
)

target_compile_definitions(texturesynth PRIVATE
  EXENAME=texturesynth
)
target_link_libraries(texturesynth PRIVATE
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(texturesynth PRIVATE /NXCOMPAT)
endif()
