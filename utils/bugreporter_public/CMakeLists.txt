# Converted from utils/bugreporter_public/bugreporter_public.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(bugreporter_public OUTPUT WIN bin/${SE_PLATSUBDIR}/bugreporter_public.dll LINUX bin/bugreporter_public64.so MAC bin/bugreporter_public.dylib)

target_sources(bugreporter_public PRIVATE
  ${SE_ROOT_DIR}/public/blockingudpsocket.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  bugreporter_public.cpp
  bugreporter_upload.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/blockingudpsocket.h
  ${SE_ROOT_DIR}/public/Color.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/mathlib/IceKey.H
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/mem.h
  ${SE_ROOT_DIR}/public/tier0/memdbgoff.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/vstdlib/IKeyValuesSystem.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (SE_OS_WIN)
  target_sources(bugreporter_public PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(bugreporter_public PRIVATE
  bugreporter_public_EXPORTS
)
target_include_directories(bugreporter_public PRIVATE
  ${SE_ROOT_DIR}/utils/common
)
target_link_libraries(bugreporter_public PRIVATE
  mathlib
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(bugreporter_public PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(bugreporter_public PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(bugreporter_public PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(bugreporter_public PRIVATE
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
  target_link_libraries(bugreporter_public PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(bugreporter_public PRIVATE
    Ws2_32
    odbc32
    odbccp32
  )
endif()
