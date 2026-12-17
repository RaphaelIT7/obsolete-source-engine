# Converted from materialsystem/shader_api_dx11/shaderapidx11.vpc (VPC). Platforms: win.

se_add_shared_library(shaderapidx11 OUTPUT WIN bin/${SE_PLATSUBDIR}/shaderapidx11.dll)

target_sources(shaderapidx11 PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/hardwareconfig.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/meshbase.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderapibase.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderdevicebase.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/wmi.cpp
  input_layout_dx11.cpp
  mesh_dx11.cpp
  shader_api_dx11.cpp
  shader_device_dx11.cpp
  shader_shadow_dx11.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/hardwareconfig.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/locald3dtypes.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/meshbase.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderapi_global.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderapibase.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderdevicebase.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/wmi.h
  input_layout_dx11.h
  mesh_dx11.h
  shader_api_dx11.h
  shader_api_dx11_global.h
  shader_device_dx11.h
  shader_shadow_dx11.h
  ${SE_ROOT_DIR}/public/materialsystem/idebugtextureinfo.h
  ${SE_ROOT_DIR}/public/materialsystem/ivballoctracker.h
  ${SE_ROOT_DIR}/public/materialsystem/shader_vcs_version.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderapi.h
  ${SE_ROOT_DIR}/public/shaderapi/IShaderDevice.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderdynamic.h
  ${SE_ROOT_DIR}/public/shaderapi/ishadershadow.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderutil.h
)

target_compile_definitions(shaderapidx11 PRIVATE
  SHADERAPIDX11
  SHADER_DLL_EXPORT
  PROTECTED_THINGS_ENABLE
  strncpy=use_Q_strncpy_instead
  _snprintf=use_Q_snprintf_instead
  USE_ACTUAL_DX
)
target_include_directories(shaderapidx11 PRIVATE
  ${SE_ROOT_DIR}/materialsystem
  ${SE_ROOT_DIR}/materialsystem/shader_api_common
)
target_link_libraries(shaderapidx11 PRIVATE
  d3d11
  d3dcompiler
  dxgi
  Gdi32
  bitmap
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  set_source_files_properties(input_layout_dx11.cpp
    TARGET_DIRECTORY shaderapidx11
    PROPERTIES COMPILE_DEFINITIONS DX11
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(mesh_dx11.cpp
    TARGET_DIRECTORY shaderapidx11
    PROPERTIES COMPILE_DEFINITIONS DX11
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(shader_api_dx11.cpp
    TARGET_DIRECTORY shaderapidx11
    PROPERTIES COMPILE_DEFINITIONS DX11
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(shader_device_dx11.cpp
    TARGET_DIRECTORY shaderapidx11
    PROPERTIES COMPILE_DEFINITIONS DX11
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(shader_shadow_dx11.cpp
    TARGET_DIRECTORY shaderapidx11
    PROPERTIES COMPILE_DEFINITIONS DX11
  )
endif()
