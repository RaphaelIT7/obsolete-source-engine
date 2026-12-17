# Converted from utils/captioncompiler/captioncompiler.vpc (VPC). Platforms: win.

se_add_executable(captioncompiler CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/captioncompiler.exe)

target_sources(captioncompiler PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/common/compiledcaptionswap.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/stringregistry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  captioncompiler.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  ${SE_ROOT_DIR}/public/captioncompiler.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/filesystem_init.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/stringregistry.h
  resource.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/pacifier.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

target_compile_definitions(captioncompiler PRIVATE
  EXENAME=captioncompiler
  captioncompiler
)
target_include_directories(captioncompiler PRIVATE
  ${SE_ROOT_DIR}/game/shared
  ${CMAKE_CURRENT_SOURCE_DIR}
)
target_link_libraries(captioncompiler PRIVATE
  appframework
  mathlib
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(captioncompiler PRIVATE /NXCOMPAT)
endif()
