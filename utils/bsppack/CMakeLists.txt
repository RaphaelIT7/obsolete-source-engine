# Converted from utils/bsppack/bsppack.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(bsppack OUTPUT WIN bin/${SE_PLATSUBDIR}/bsppack.dll LINUX bin/bsppack64.so MAC bin/bsppack.dylib)

target_sources(bsppack PRIVATE
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/lumpfiles.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  bsppack.cpp
  ${SE_ROOT_DIR}/utils/common/bsplib.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/public/bspfile.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/ibsppack.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
)

if (SE_OS_POSIX)
  target_sources(bsppack PRIVATE
    ${SE_ROOT_DIR}/filesystem/linux_support.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(bsppack PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(bsppack PRIVATE
  BSPPACK_EXPORTS
  ZIP_SUPPORT_LZMA_ENCODE
)
target_include_directories(bsppack PRIVATE
  ${SE_ROOT_DIR}/utils/common
)
target_link_libraries(bsppack PRIVATE
  lzma
  mathlib
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(bsppack PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(bsppack PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(bsppack PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(bsppack PRIVATE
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
  target_link_libraries(bsppack PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(bsppack PRIVATE
    WIN_ERROR
  )
endif()
