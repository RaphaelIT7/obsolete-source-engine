# Converted from materialsystem/shaderapidx9/shaderapidx9.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(shaderapidx9 OUTPUT WIN bin/${SE_PLATSUBDIR}/shaderapidx9.dll LINUX bin/shaderapidx964.so MAC bin/shaderapidx9.dylib)

target_sources(shaderapidx9 PRIVATE
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/hardwareconfig.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/meshbase.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderapibase.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderdevicebase.cpp
  colorformatdx8.cpp
  cvballoctracker.cpp
  meshdx8.cpp
  shaderapidx8.cpp
  shaderdevicedx8.cpp
  shadershadowdx8.cpp
  texturedx8.cpp
  TransitionTable.cpp
  vertexdecl.cpp
  vertexshaderdx8.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/hardwareconfig.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/locald3dtypes.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/meshbase.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderapi_global.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderapibase.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/shaderdevicebase.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/winutils.h
  ${SE_ROOT_DIR}/materialsystem/shader_api_common/wmi.h
  colorformatdx8.h
  dynamicib.h
  dynamicvb.h
  imeshdx8.h
  recording.h
  shaderapidx8.h
  shaderapidx8_global.h
  shaderdevicedx8.h
  shadershadowdx8.h
  stubd3ddevice.h
  texturedx8.h
  TransitionTable.h
  vertexdecl.h
  vertexshaderdx8.h
  ${SE_ROOT_DIR}/public/materialsystem/idebugtextureinfo.h
  ${SE_ROOT_DIR}/public/materialsystem/ivballoctracker.h
  ${SE_ROOT_DIR}/public/materialsystem/shader_vcs_version.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderapi.h
  ${SE_ROOT_DIR}/public/shaderapi/IShaderDevice.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderdynamic.h
  ${SE_ROOT_DIR}/public/shaderapi/ishadershadow.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderutil.h
)

if (SE_OS_POSIX)
  target_sources(shaderapidx9 PRIVATE
    ${SE_ROOT_DIR}/materialsystem/shader_api_common/winutils.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(shaderapidx9 PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    ${SE_ROOT_DIR}/materialsystem/shader_api_common/wmi.cpp
    recording.cpp
  )
endif()

target_compile_definitions(shaderapidx9 PRIVATE
  SHADERAPIDX9
  SHADER_DLL_EXPORT
  PROTECTED_THINGS_ENABLE
  strncpy=use_Q_strncpy_instead
  _snprintf=use_Q_snprintf_instead
)
target_include_directories(shaderapidx9 PRIVATE
  ${SE_ROOT_DIR}/materialsystem
  ${SE_ROOT_DIR}/materialsystem/shader_api_common
)
target_link_libraries(shaderapidx9 PRIVATE
  bitmap
  mathlib
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(shaderapidx9 PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(shaderapidx9 PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(shaderapidx9 PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
    -ltogl64
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(shaderapidx9 PRIVATE
    togl
    breakpad
    coroutine_osx
    "-framework Carbon"
    "-framework OpenGL"
    "-framework Quartz"
    "-framework Cocoa"
    "-framework IOKit"
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_link_libraries(shaderapidx9 PRIVATE
    ${SE_ROOT_DIR}/thirdparty/bzip2/libbz2.a
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(shaderapidx9 PRIVATE
    USE_ACTUAL_DX
  )
  target_link_libraries(shaderapidx9 PRIVATE
    d3d9
    d3dcompiler
    Ws2_32
    ${SE_ROOT_DIR}/thirdparty/bzip2/libbz2.lib
  )
endif()
