# Converted from utils/vtex_dll/vtex_dll.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vtex_dll OUTPUT WIN bin/${SE_PLATSUBDIR}/vtex_dll.dll LINUX bin/vtex_dll64.so MAC bin/vtex_dll.dylib)

target_sources(vtex_dll PRIVATE
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  vtex.cpp
  ${SE_ROOT_DIR}/public/ivtex.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

if (SE_OS_WIN)
  target_sources(vtex_dll PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(vtex_dll PRIVATE
  VTEX_DLL
  VTEX_DLL_EXPORTS
  PROTECTED_THINGS_DISABLE
)
target_include_directories(vtex_dll PRIVATE
  ${SE_ROOT_DIR}/utils/common
)
target_link_libraries(vtex_dll PRIVATE
  bitmap
  mathlib
  tier1
  tier2
  vtf
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vtex_dll PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vtex_dll PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vtex_dll PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(vtex_dll PRIVATE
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
  target_link_libraries(vtex_dll PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()
