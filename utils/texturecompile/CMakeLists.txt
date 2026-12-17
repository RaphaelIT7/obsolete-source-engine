# Converted from utils/texturecompile/texturecompile_dll.vpc (VPC). Platforms: win.

se_add_shared_library(texturecompile_dll OUTPUT WIN bin/${SE_PLATSUBDIR}/texturecompile_dll.dll)

target_sources(texturecompile_dll PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  ${SE_ROOT_DIR}/utils/common/threads.cpp
  ${SE_ROOT_DIR}/utils/common/vmpi_tools_shared.cpp
  texturecompile.cpp
  ${SE_ROOT_DIR}/public/tier1/UtlStringMap.h
)

target_compile_definitions(texturecompile_dll PRIVATE
  TEXTURECOMPILE_EXPORTS
)
target_include_directories(texturecompile_dll PRIVATE
  ${SE_ROOT_DIR}/utils/common
  ${SE_ROOT_DIR}/utils/vmpi
)
target_link_libraries(texturecompile_dll PRIVATE
  ws2_32
  odbc32
  odbccp32
  tier0
  tier1
  tier2
  vmpi
  vstdlib
)
