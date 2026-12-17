# Converted from materialsystem/shaderapiempty/shaderapiempty.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(shaderapiempty OUTPUT WIN bin/${SE_PLATSUBDIR}/shaderapiempty.dll LINUX bin/shaderapiempty64.so MAC bin/shaderapiempty.dylib)

target_sources(shaderapiempty PRIVATE
  shaderapiempty.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/tier0/platform.h
)

if (SE_OS_WIN)
  target_sources(shaderapiempty PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(shaderapiempty PRIVATE
  SHADER_DLL_EXPORT
  PROTECTED_THINGS_ENABLE
)
target_include_directories(shaderapiempty PRIVATE
  ${SE_ROOT_DIR}/materialsystem
)
target_link_libraries(shaderapiempty PRIVATE
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(shaderapiempty PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(shaderapiempty PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(shaderapiempty PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(shaderapiempty PRIVATE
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
  target_link_libraries(shaderapiempty PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(shaderapiempty PRIVATE
    odbc32
    odbccp32
  )
endif()
