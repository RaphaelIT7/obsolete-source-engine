# Converted from datacache/datacache.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(datacache OUTPUT WIN bin/${SE_PLATSUBDIR}/datacache.dll LINUX bin/datacache64.so MAC bin/datacache.dylib)

target_sources(datacache PRIVATE
  ${SE_ROOT_DIR}/common/studiobyteswap.cpp
  datacache.cpp
  mdlcache.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/studio_virtualmodel.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/common/studiobyteswap.h
  datacache.h
  datacache_common.h
  ${SE_ROOT_DIR}/public/datacache/idatacache.h
  ${SE_ROOT_DIR}/public/datacache/imdlcache.h
  ${SE_ROOT_DIR}/public/studio.h
)

if (SE_OS_WIN)
  target_sources(datacache PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(datacache PRIVATE
  MDLCACHE_DLL_EXPORT
)
target_link_libraries(datacache PRIVATE
  tier1
  tier2
  tier3
)

if (NOT SE_OS_LINUX)
  target_link_libraries(datacache PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(datacache PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(datacache PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(datacache PRIVATE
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
  target_link_libraries(datacache PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()
