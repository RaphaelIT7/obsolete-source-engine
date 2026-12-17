# Converted from studiorender/studiorender.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(studiorender OUTPUT WIN bin/${SE_PLATSUBDIR}/studiorender.dll LINUX bin/studiorender64.so MAC bin/studiorender.dylib)

target_sources(studiorender PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  flexrenderdata.cpp
  r_studio.cpp
  r_studiodecal.cpp
  r_studiodraw.cpp
  r_studiodraw_computeflexedvertex.cpp
  r_studioflex.cpp
  r_studiogettriangles.cpp
  r_studiolight.cpp
  r_studiostats.cpp
  studiorender.cpp
  studiorendercontext.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/basehandle.h
  ${SE_ROOT_DIR}/public/bspflags.h
  ${SE_ROOT_DIR}/public/clientstats.h
  ${SE_ROOT_DIR}/public/cmodel.h
  ${SE_ROOT_DIR}/public/const.h
  ${SE_ROOT_DIR}/public/gametrace.h
  ${SE_ROOT_DIR}/public/ihandleentity.h
  ${SE_ROOT_DIR}/public/istudiorender.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterial.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystemhardwareconfig.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialvar.h
  ${SE_ROOT_DIR}/public/materialsystem/imesh.h
  ${SE_ROOT_DIR}/public/materialsystem/itexture.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_vector.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/mathlib/vplane.h
  ${SE_ROOT_DIR}/public/measure_section.h
  ${SE_ROOT_DIR}/public/model_types.h
  ${SE_ROOT_DIR}/public/optimize.h
  ${SE_ROOT_DIR}/public/pixelwriter.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/studio.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/mem.h
  ${SE_ROOT_DIR}/public/tier0/memalloc.h
  ${SE_ROOT_DIR}/public/tier0/memdbgoff.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier0/vprof.h
  ${SE_ROOT_DIR}/public/tier1/convar.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/UtlStringMap.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vcollide.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/vtf/vtf.h
  flexrenderdata.h
  r_studiolight.h
  studiorender.h
  studiorendercontext.h
)

if (SE_OS_WIN)
  target_sources(studiorender PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(studiorender PRIVATE
  STUDIORENDER_EXPORTS
  PROTECTED_THINGS_ENABLE
)
target_link_libraries(studiorender PRIVATE
  bitmap
  mathlib
  tier1
  tier2
  tier3
)

if (NOT SE_OS_LINUX)
  target_link_libraries(studiorender PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(studiorender PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(studiorender PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(studiorender PRIVATE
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
  target_link_libraries(studiorender PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(studiorender PRIVATE
    fopen=dont_use_fopen
  )
endif()
