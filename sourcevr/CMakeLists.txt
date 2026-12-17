# Converted from sourcevr/sourcevr.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(sourcevr OUTPUT WIN bin/${SE_PLATSUBDIR}/sourcevr.dll LINUX bin/sourcevr64.so MAC bin/sourcevr.dylib)

target_sources(sourcevr PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  sourcevirtualreality.cpp
  stdafx.cpp
  ${SE_ROOT_DIR}/public/sourcevr/isourcevirtualreality.h
  cbase.h
  sourcevirtualreality.h
  ${SE_ROOT_DIR}/thirdparty/openvr/headers/openvr.h
)

if (SE_OS_WIN)
  target_sources(sourcevr PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(sourcevr PRIVATE
  SOURCEVR_DLL
  VERSION_SAFE_STEAM_API_INTERFACES
)
target_link_libraries(sourcevr PRIVATE
  appframework
  mathlib
  tier1
  tier2
  tier3
)

if (NOT SE_OS_LINUX)
  target_link_libraries(sourcevr PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(sourcevr PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(sourcevr PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(sourcevr PRIVATE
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
  target_link_libraries(sourcevr PRIVATE
    breakpad
    coroutine_osx
    filesystem_stdio
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(sourcevr PRIVATE
    ${SE_ROOT_DIR}/thirdparty
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(sourcevr PRIVATE
    ${SE_ROOT_DIR}/thirdparty/openvr/lib/win64/openvr_api.lib
  )
endif()

se_target_precompile_header(sourcevr cbase.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  TARGET_DIRECTORY sourcevr
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)


if (SE_OS_WIN)
  se_copy_after_build(sourcevr DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES
    ${SE_ROOT_DIR}/thirdparty/openvr/bin/win64/openvr_api.dll
    ${SE_ROOT_DIR}/thirdparty/openvr/bin/win64/openvr_api.pdb)
endif()
