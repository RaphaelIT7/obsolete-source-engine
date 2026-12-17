# Converted from materialsystem/stdshaders/stdshader_dx7.vpc (VPC). Platforms: win.

se_add_shared_library(stdshader_dx7 OUTPUT WIN bin/${SE_PLATSUBDIR}/stdshader_dx7.dll)

target_sources(stdshader_dx7 PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.cpp
  core_dx7.cpp
  filmdust_dx7.cpp
  filmgrain_dx7.cpp
  shatteredglass_dx7.cpp
  vertexlitgeneric_dx7.cpp
  vortwarp_dx7.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/tier1/checksum_crc.cpp
  ${SE_ROOT_DIR}/tier1/checksum_md5.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.h
)

target_compile_definitions(stdshader_dx7 PRIVATE
  STDSHADER_DX7_DLL_EXPORT
  FAST_MATERIALVAR_ACCESS
)
target_link_libraries(stdshader_dx7 PRIVATE
  odbc32
  odbccp32
  mathlib
  shaderlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_include_directories(stdshader_dx7 PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/materialsystem/stdshaders/dx7>
  )
endif()
