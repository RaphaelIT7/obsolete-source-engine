# Converted from materialsystem/stdshaders/stdshader_dx8.vpc (VPC). Platforms: win.

se_add_shared_library(stdshader_dx8 OUTPUT WIN bin/${SE_PLATSUBDIR}/stdshader_dx8.dll)

target_sources(stdshader_dx8 PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.cpp
  BaseVSShader.cpp
  bik_dx80.cpp
  bik_dx81.cpp
  BlurFilterX_dx80.cpp
  BlurFilterY_dx80.cpp
  BufferClearObeyStencil_dx8.cpp
  cable_dx8.cpp
  cloak_blended_pass_dx8_helper.cpp
  cloud_dx8.cpp
  core_dx8.cpp
  DecalBaseTimesLightmapAlphaBlendSelfIllum_dx8.cpp
  detail.cpp
  downsample_nohdr_dx80.cpp
  dx8fallbacks.cpp
  emissive_scroll_blended_pass_dx8_helper.cpp
  eyes.cpp
  eyes_dx8_dx9_helper.cpp
  filmdust_dx8_dx9.cpp
  filmgrain_dx8_dx9.cpp
  flesh_interior_blended_pass_dx8_helper.cpp
  gooinglass.cpp
  introscreenspaceeffect_dx80.cpp
  lightmappedgeneric_decal.cpp
  lightmappedgeneric_dx8.cpp
  modulate_dx8.cpp
  MonitorScreen_dx8.cpp
  occlusion_dx8.cpp
  overlay_fit.cpp
  particlesphere_dx8.cpp
  portal_dx80.cpp
  portal_refract_dx8.cpp
  portal_refract_dx8_helper.cpp
  portalstaticoverlay_dx80.cpp
  predator.cpp
  refract_dx80.cpp
  screenspace_general_dx8.cpp
  shadow_dx8.cpp
  shadowbuild_dx8.cpp
  shadowmodel_dx8.cpp
  shatteredglass_dx8.cpp
  sprite.cpp
  spritecard.cpp
  teeth_dx8.cpp
  unlitgeneric_dx8.cpp
  unlittwotexture_dx8.cpp
  vertexlitgeneric_dx8.cpp
  vortwarp_dx8.cpp
  water_dx80.cpp
  water_dx81.cpp
  windowimposter_dx80.cpp
  wireframe_dx8.cpp
  worldtwotextureblend_dx8.cpp
  worldvertexalpha_dx8.cpp
  WorldVertexTransition_dx8.cpp
  worldvertextransition_dx8_helper.cpp
  writestencil_dx8.cpp
  writez_dx8.cpp
  yuv.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.h
  BaseVSShader.h
  eyes_dx8_dx9_helper.h
  worldvertextransition_dx8_helper.h
)

target_compile_definitions(stdshader_dx8 PRIVATE
  STDSHADER_DX8_DLL_EXPORT
  FAST_MATERIALVAR_ACCESS
)
target_include_directories(stdshader_dx8 PRIVATE
  include
)
target_link_libraries(stdshader_dx8 PRIVATE
  version
  WinMM
  mathlib
  shaderlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_include_directories(stdshader_dx8 PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/materialsystem/stdshaders/dx8>
  )
endif()
