# Converted from materialsystem/stdshaders/stdshader_dx9.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(stdshader_dx9 OUTPUT WIN bin/${SE_PLATSUBDIR}/stdshader_dx9.dll LINUX bin/stdshader_dx964.so MAC bin/stdshader_dx9.dylib)

target_sources(stdshader_dx9 PRIVATE
  AccumBuff4Sample.cpp
  accumbuff5sample.cpp
  aftershock.cpp
  aftershock_helper.cpp
  BaseVSShader.cpp
  bik_dx90.cpp
  Bloom.cpp
  BlurFilterX.cpp
  BlurFilterY.cpp
  BufferClearObeyStencil_dx9.cpp
  cable_dx9.cpp
  cloak.cpp
  cloak_blended_pass_helper.cpp
  cloak_dx9_helper.cpp
  cloud_dx9.cpp
  color_projection.cpp
  colorcorrection.cpp
  compositor.cpp
  core_dx9.cpp
  debugmrttexture.cpp
  DebugTextureView.cpp
  DecalBaseTimesLightmapAlphaBlendSelfIllum_dx9.cpp
  DecalModulate_dx9.cpp
  depthwrite.cpp
  Downsample.cpp
  downsample_nohdr.cpp
  emissive_scroll_blended_pass_helper.cpp
  Engine_Post_dx9.cpp
  eye_refract.cpp
  eye_refract_helper.cpp
  eyeglint_dx9.cpp
  eyes_dx8_dx9_helper.cpp
  eyes_dx9.cpp
  filmdust_dx8_dx9.cpp
  filmgrain_dx8_dx9.cpp
  flesh_interior_blended_pass_helper.cpp
  floatcombine.cpp
  floatcombine_autoexpose.cpp
  floattoscreen.cpp
  floattoscreen_vanilla.cpp
  HDRCombineTo16Bit.cpp
  HDRSelectRange.cpp
  hsl_filmgrain_pass1.cpp
  hsl_filmgrain_pass2.cpp
  hsv.cpp
  introscreenspaceeffect.cpp
  lightmappedgeneric_dx9.cpp
  lightmappedgeneric_dx9_helper.cpp
  lightmappedreflective.cpp
  modulate_dx9.cpp
  MonitorScreen_dx9.cpp
  motion_blur_dx9.cpp
  occlusion_dx9.cpp
  particlelitgeneric_dx9.cpp
  particlelitgeneric_dx9_helper.cpp
  particlesphere_dx9.cpp
  portal.cpp
  portal_refract.cpp
  portal_refract_helper.cpp
  portalstaticoverlay.cpp
  pyro_vision.cpp
  refract.cpp
  refract_dx9_helper.cpp
  sample4x4.cpp
  sample4x4_blend.cpp
  screenspace_general.cpp
  sfm_blurfilterx.cpp
  sfm_blurfiltery.cpp
  sfm_downsample.cpp
  sfm_integercombine.cpp
  shadow.cpp
  shadowbuild_dx9.cpp
  shadowmodel_dx9.cpp
  shatteredglass.cpp
  showz.cpp
  skin_dx9_helper.cpp
  sky_dx9.cpp
  sky_hdr_dx9.cpp
  sprite_dx9.cpp
  spritecard.cpp
  teeth.cpp
  TreeLeaf.cpp
  unlitgeneric_dx9.cpp
  unlittwotexture_dx9.cpp
  vertexlitgeneric_dx9.cpp
  vertexlitgeneric_dx9_helper.cpp
  volume_clouds.cpp
  volume_clouds_helper.cpp
  vortwarp_dx9.cpp
  vr_distort_hud.cpp
  vr_distort_texture.cpp
  warp.cpp
  water.cpp
  weapon_sheen_pass_helper.cpp
  windowimposter_dx90.cpp
  wireframe_dx9.cpp
  worldtwotextureblend.cpp
  worldvertexalpha.cpp
  worldvertextransition.cpp
  worldvertextransition_dx8_helper.cpp
  writestencil_dx9.cpp
  writez_dx9.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.h
  BaseVSShader.h
  cloak_dx9_helper.h
  common_fxc.h
  common_hlsl_cpp_consts.h
  common_ps_fxc.h
  common_vertexlitgeneric_dx9.h
  common_vs_fxc.h
  lightmappedgeneric_dx9_helper.h
  lightmappedgeneric_ps2_3_x.h
  particlelitgeneric_dx9_helper.h
  refract_dx9_helper.h
  shader_constant_register_map.h
  skin_dx9_helper.h
  vertexlitgeneric_dx95_helper.h
  vortwarp_vs20_helper.h
  water_ps2x_helper.h
  worldvertextransition_dx8_helper.h
)

if (SE_OS_WIN)
  target_sources(stdshader_dx9 PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.cpp
    debugmorphaccumulator_dx9.cpp
    morphaccumulate_dx9.cpp
    morphweight_dx9.cpp
    ${SE_ROOT_DIR}/tier1/checksum_crc.cpp
    ${SE_ROOT_DIR}/tier1/checksum_md5.cpp
  )
endif()

target_compile_definitions(stdshader_dx9 PRIVATE
  STDSHADER_DX9_DLL_EXPORT
  FAST_MATERIALVAR_ACCESS
)
target_include_directories(stdshader_dx9 PRIVATE
  include
)
target_link_libraries(stdshader_dx9 PRIVATE
  mathlib
  shaderlib
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(stdshader_dx9 PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(stdshader_dx9 PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(stdshader_dx9 PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(stdshader_dx9 PRIVATE
    -Wl,--wrap=freopen
    -Wl,--wrap=fopen
    -Wl,--wrap=fopen64
    -Wl,--wrap=open
    -Wl,--wrap=open64
    -Wl,--wrap=creat
    -Wl,--wrap=access
    -Wl,--wrap=stat
    -Wl,--wrap=lstat
    -Wl,--wrap=scandir
    -Wl,--wrap=opendir
    -Wl,--wrap=__xstat
    -Wl,--wrap=__lxstat
    -Wl,--wrap=__xstat64
    -Wl,--wrap=__lxstat64
    -Wl,--wrap=chmod
    -Wl,--wrap=chown
    -Wl,--wrap=lchown
    -Wl,--wrap=symlink
    -Wl,--wrap=link
    -Wl,--wrap=mknod
    -Wl,--wrap=mount
    -Wl,--wrap=unlink
    -Wl,--wrap=mkfifo
    -Wl,--wrap=rename
    -Wl,--wrap=utime
    -Wl,--wrap=utimes
    -Wl,--wrap=realpath
    -Wl,--wrap=mkdir
    -Wl,--wrap=rmdir
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(stdshader_dx9 PRIVATE
    breakpad
    coroutine_osx
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(stdshader_dx9 PRIVATE
    dx9
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(stdshader_dx9 PRIVATE
    USE_ACTUAL_DX
  )
  target_link_libraries(stdshader_dx9 PRIVATE
    version
    WinMM
  )
endif()

if (SE_OS_WIN)
  target_include_directories(stdshader_dx9 PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/materialsystem/stdshaders/dx9>
  )
endif()
