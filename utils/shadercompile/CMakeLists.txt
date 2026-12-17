# Converted from utils/shadercompile/shadercompile_dll.vpc (VPC). Platforms: win.

se_add_shared_library(shadercompile_dll OUTPUT WIN bin/${SE_PLATSUBDIR}/shadercompile_dll.dll)

target_sources(shadercompile_dll PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  cfgprocessor.cpp
  cmdsink.cpp
  d3dxfxc.cpp
  shadercompile.cpp
  ${SE_ROOT_DIR}/utils/vmpi/messbuf.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/filesystem_init.h
  ${SE_ROOT_DIR}/public/ishadercompiledll.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/pacifier.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  cfgprocessor.h
  cmdsink.h
  d3dxfxc.h
  resource.h
  utlnodehash.h
  ${SE_ROOT_DIR}/utils/vmpi/messbuf.h
)

target_compile_definitions(shadercompile_dll PRIVATE
  SHADERCOMPILE_EXPORTS
)
target_include_directories(shadercompile_dll PRIVATE
  ${SE_ROOT_DIR}/utils
  ${SE_ROOT_DIR}/utils/common
  ${SE_ROOT_DIR}/dx9sdk/include
  ${SE_ROOT_DIR}/thirdparty/zlib
  ${SE_ROOT_DIR}/thirdparty/zlib/out
  ${SE_ROOT_DIR}/thirdparty/zlib/out/Release
)
target_link_libraries(shadercompile_dll PRIVATE
  comsuppw
  ${SE_ROOT_DIR}/thirdparty/zlib/out/Release/libzs.lib
  lzma
  tier0
  tier1
  tier2
  vstdlib
)
