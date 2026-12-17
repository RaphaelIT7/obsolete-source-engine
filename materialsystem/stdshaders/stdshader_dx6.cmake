# Converted from materialsystem/stdshaders/stdshader_dx6.vpc (VPC). Platforms: win.

se_add_shared_library(stdshader_dx6 OUTPUT WIN bin/${SE_PLATSUBDIR}/stdshader_dx6.dll)

target_sources(stdshader_dx6 PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.cpp
  BufferClearObeyStencil_dx6.cpp
  cable_dx6.cpp
  cloud.cpp
  decal.cpp
  DecalBaseTimesLightmapAlphaBlendSelfIllum_dx6.cpp
  decalmodulate.cpp
  eyeball.cpp
  eyes_dx6.cpp
  introscreenspaceeffect_dx60.cpp
  lightmappedgeneric_dx6.cpp
  lightmappedtwotexture.cpp
  modulate_dx6.cpp
  portal_dx60.cpp
  portalstaticoverlay_dx60.cpp
  refract_dx60.cpp
  rift_dx6.cpp
  SetZ.cpp
  shadow_dx6.cpp
  shadowbuild_dx6.cpp
  sky_dx6.cpp
  sprite_dx6.cpp
  teeth_dx6.cpp
  unlitgeneric_dx6.cpp
  unlittwotexture_dx6.cpp
  vertexlitgeneric_dx6.cpp
  viewalpha.cpp
  volumetricfog.cpp
  water_dx60.cpp
  worldtwotextureblend_dx6.cpp
  worldvertextransition_dx6.cpp
  worldvertextransition_dx6_helper.cpp
  writez_dx6.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/tier1/checksum_crc.cpp
  ${SE_ROOT_DIR}/tier1/checksum_md5.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.h
  worldvertextransition_dx6_helper.h
)

target_compile_definitions(stdshader_dx6 PRIVATE
  STDSHADER_DX6_DLL_EXPORT
  FAST_MATERIALVAR_ACCESS
)
target_link_libraries(stdshader_dx6 PRIVATE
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
  target_include_directories(stdshader_dx6 PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/materialsystem/stdshaders/dx6>
  )
endif()
