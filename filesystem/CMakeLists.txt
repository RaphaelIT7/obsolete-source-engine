# Converted from filesystem/filesystem_stdio.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(filesystem_stdio OUTPUT WIN bin/${SE_PLATSUBDIR}/filesystem_stdio.dll LINUX bin/filesystem_stdio64.so MAC bin/filesystem_stdio.dylib)

target_sources(filesystem_stdio PRIVATE
  ${SE_ROOT_DIR}/common/crypto.cpp
  basefilesystem.cpp
  filesystem_async.cpp
  filesystem_stdio.cpp
  filetracker.cpp
  packfile.cpp
  QueuedLoader.cpp
  ${SE_ROOT_DIR}/public/kevvaluescompiler.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  basefilesystem.h
  filetracker.h
  packfile.h
  threadsaferefcountedobject.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/bspfile.h
  ${SE_ROOT_DIR}/public/bspflags.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/filesystem/IQueuedLoader.h
  ${SE_ROOT_DIR}/public/ifilelist.h
  ${SE_ROOT_DIR}/public/keyvaluescompiler.h
  ${SE_ROOT_DIR}/public/mathlib/bumpvects.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier1/characterset.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (SE_OS_POSIX)
  target_sources(filesystem_stdio PRIVATE
    linux_support.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(filesystem_stdio PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(filesystem_stdio PRIVATE
  SUPPORT_PACKED_STORE
)
target_link_libraries(filesystem_stdio PRIVATE
  tier1
  tier2
  vpklib
)

if (NOT SE_OS_LINUX)
  target_link_libraries(filesystem_stdio PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(filesystem_stdio PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(filesystem_stdio PRIVATE
    ${SE_ROOT_DIR}/thirdparty/linux64/libcryptopp.a
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(filesystem_stdio PRIVATE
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
  target_link_libraries(filesystem_stdio PRIVATE
    ${SE_ROOT_DIR}/thirdparty/libcryptopp.a
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_compile_definitions(filesystem_stdio PRIVATE
    _USE_32BIT_TIME_T
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(filesystem_stdio PRIVATE
    FILESYSTEM_STDIO_EXPORTS
    DONT_PROTECT_FILEIO_FUNCTIONS
    PROTECTED_THINGS_ENABLE
  )
  target_link_libraries(filesystem_stdio PRIVATE
    Shell32
  )
  target_link_libraries(filesystem_stdio PRIVATE
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Debug/cryptlib.lib>
  )
  target_link_libraries(filesystem_stdio PRIVATE
    $<$<NOT:$<CONFIG:Debug>>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Release/cryptlib.lib>
  )
endif()
