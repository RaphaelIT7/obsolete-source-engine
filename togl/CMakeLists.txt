# Converted from togl/togl.vpc (VPC). Platforms: linux, mac.

se_add_shared_library(togl OUTPUT LINUX bin/libtogl64.so MAC bin/libtogl.dylib)

target_sources(togl PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  linuxwin/cglmbuffer.cpp
  linuxwin/cglmfbo.cpp
  linuxwin/cglmprogram.cpp
  linuxwin/cglmquery.cpp
  linuxwin/cglmtex.cpp
  linuxwin/dx9asmtogl2.cpp
  linuxwin/dxabstract.cpp
  linuxwin/glentrypoints.cpp
  linuxwin/glmgr.cpp
  linuxwin/glmgrbasics.cpp
)

if (SE_OS_MACOS)
  target_sources(togl PRIVATE
    linuxwin/glmgrcocoa.mm
    linuxwin/intelglmallocworkaround.cpp
    linuxwin/mach_override.c
  )
endif()

target_compile_definitions(togl PRIVATE
  TOGL_DLL_EXPORT
)
target_include_directories(togl PRIVATE
  ${SE_ROOT_DIR}
)
target_link_libraries(togl PRIVATE
  tier1
  tier2
  mathlib
)

if (SE_OS_LINUX)
  target_compile_definitions(togl PRIVATE
    PROTECTED_THINGS_ENABLE
    strncpy=use_Q_strncpy_instead
    _snprintf=use_Q_snprintf_instead
  )
  target_compile_options(togl PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(togl PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(togl PRIVATE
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
  target_link_libraries(togl PRIVATE
    tier0
    vstdlib
    breakpad
    coroutine_osx
    "-framework Carbon"
    "-framework OpenGL"
    "-framework Quartz"
    "-framework Cocoa"
    "-framework IOKit"
  )
endif()
