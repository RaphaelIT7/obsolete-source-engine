# Converted from materialsystem/materialsystem.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(materialsystem OUTPUT WIN bin/${SE_PLATSUBDIR}/materialsystem.dll LINUX bin/materialsystem64.so MAC bin/materialsystem.dylib)

target_sources(materialsystem PRIVATE
  CColorCorrection.cpp
  cmaterial.cpp
  cmaterial_queuefriendly.cpp
  cmaterialdict.cpp
  CMaterialSubRect.cpp
  cmaterialsystem.cpp
  cmaterialvar.cpp
  cmatlightmaps.cpp
  cmatnullrendercontext.cpp
  cmatqueuedrendercontext.cpp
  cmatrendercontext.cpp
  colorspace.cpp
  ctexture.cpp
  ctexturecompositor.cpp
  imagepacker.cpp
  mat_stub.cpp
  materialsystem_global.cpp
  morph.cpp
  occlusionquerymgr.cpp
  pch_materialsystem.cpp
  shadersystem.cpp
  texturemanager.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/common/cstringhash.h
  cmaterial_queuefriendly.h
  cmaterialdict.h
  cmaterialsystem.h
  cmatlightmaps.h
  cmatnullrendercontext.h
  cmatqueuedrendercontext.h
  cmatrendercontext.h
  colorspace.h
  ctexturecompositor.h
  IHardwareConfigInternal.h
  imagepacker.h
  imaterialinternal.h
  imaterialsysteminternal.h
  imatrendercontextinternal.h
  imorphinternal.h
  IShaderSystem.h
  itextureinternal.h
  materialsystem_global.h
  occlusionquerymgr.h
  shader_dll_verify.h
  shadersystem.h
  texturemanager.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/const.h
  ${SE_ROOT_DIR}/public/crtmemdebug.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/materialsystem/combineoperations.h
  ${SE_ROOT_DIR}/public/materialsystem/IColorCorrection.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterial.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialproxy.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialproxyfactory.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystemhardwareconfig.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystemstub.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialvar.h
  ${SE_ROOT_DIR}/public/materialsystem/imesh.h
  ${SE_ROOT_DIR}/public/materialsystem/imorph.h
  ${SE_ROOT_DIR}/public/materialsystem/IShader.h
  ${SE_ROOT_DIR}/public/materialsystem/ishaderapi.h
  ${SE_ROOT_DIR}/public/materialsystem/itexture.h
  ${SE_ROOT_DIR}/public/materialsystem/itexturecompositor.h
  ${SE_ROOT_DIR}/public/materialsystem/materialsystem_config.h
  ${SE_ROOT_DIR}/public/mathlib/bumpvects.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/mathlib/vplane.h
  ${SE_ROOT_DIR}/public/pixelwriter.h
  ${SE_ROOT_DIR}/public/renderparm.h
  ${SE_ROOT_DIR}/public/shaderapi/ishaderutil.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier1/convar.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/mempool.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/vtf/vtf.h
)

if (SE_OS_WIN)
  target_sources(materialsystem PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(materialsystem PRIVATE
  DEFINE_MATERIALSYSTEM_INTERFACE
  MATERIALSYSTEM_EXPORTS
  PROTECTED_THINGS_ENABLE
  strncpy=use_Q_strncpy_instead
  _snprintf=use_Q_snprintf_instead
)
target_link_libraries(materialsystem PRIVATE
  bitmap
  mathlib
  shaderlib
  tier1
  tier2
  vtf
)

if (NOT SE_OS_LINUX)
  target_link_libraries(materialsystem PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(materialsystem PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(materialsystem PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(materialsystem PRIVATE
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
  target_link_libraries(materialsystem PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(materialsystem PRIVATE
    fopen=dont_use_fopen
  )
endif()
