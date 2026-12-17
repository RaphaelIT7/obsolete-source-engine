# Converted from utils/dx_proxy/dx_proxy_dx11_v00_pc.vpc (VPC). Platforms: win.

se_add_shared_library(dx_proxy_dx11_v00_pc OUTPUT WIN ${SE_ROOT_DIR}/dx11sdk/utilities/dx11/${SE_PLATSUBDIR}/dx_proxy.dll)

target_sources(dx_proxy_dx11_v00_pc PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  dx_proxy.cpp
  filememcache.cpp
  ${SE_ROOT_DIR}/common/dx_proxy/dx_proxy.h
  dxincludeimpl.h
  filememcache.h
  resource.h
)

target_compile_definitions(dx_proxy_dx11_v00_pc PRIVATE
  DX_PROXY_EXPORTS
  DX11_V00_PC
)
target_include_directories(dx_proxy_dx11_v00_pc PRIVATE
  ${SE_ROOT_DIR}/dx9sdk/include
)
target_link_libraries(dx_proxy_dx11_v00_pc PRIVATE
  D3DCompiler
  ${SE_ROOT_DIR}/dx9sdk/lib/x64/d3dx9.lib
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(dx_proxy_dx11_v00_pc PRIVATE $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:libcpd.lib> $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:libcmtd.lib> $<$<CONFIG:Debug>:/NODEFAULTLIB:libcp.lib> $<$<CONFIG:Debug>:/NODEFAULTLIB:libcmt.lib>)
endif()
