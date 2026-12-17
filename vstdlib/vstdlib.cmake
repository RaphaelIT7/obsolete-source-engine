# Converted from vstdlib/vstdlib.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vstdlib OUTPUT WIN bin/${SE_PLATSUBDIR}/vstdlib.dll LINUX bin/libvstdlib64.so MAC bin/libvstdlib.dylib)

target_sources(vstdlib PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  cvar.cpp
  jobthread.cpp
  KeyValuesSystem.cpp
  osversion.cpp
  random.cpp
  vcover.cpp
  ${SE_ROOT_DIR}/public/tier1/mempool.h
  ${SE_ROOT_DIR}/public/vstdlib/coroutine.h
  ${SE_ROOT_DIR}/public/vstdlib/cvar.h
  ${SE_ROOT_DIR}/public/vstdlib/IKeyValuesSystem.h
  ${SE_ROOT_DIR}/public/vstdlib/iprocessutils.h
  ${SE_ROOT_DIR}/public/vstdlib/jobthread.h
  ${SE_ROOT_DIR}/public/vstdlib/osversion.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vcover.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (NOT SE_OS_MACOS)
  target_sources(vstdlib PRIVATE
    coroutine.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(vstdlib PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    processutils.cpp
  )
endif()

target_compile_definitions(vstdlib PRIVATE
  VSTDLIB_DLL_EXPORT
)
target_link_libraries(vstdlib PRIVATE
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vstdlib PRIVATE
    tier0
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vstdlib PRIVATE
    -U_FORTIFY_SOURCE
  )
  target_link_libraries(vstdlib PRIVATE
    -L../lib/public/linux64
    -ltier064
  )
  target_link_options(vstdlib PRIVATE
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
  target_link_libraries(vstdlib PRIVATE
    breakpad
    coroutine_osx
    "-framework CoreServices"
    iconv
  )
  target_link_options(vstdlib PRIVATE
    -all_load
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(vstdlib PRIVATE
    odbc32
    odbccp32
  )
endif()

if (SE_OS_WIN)
  target_link_options(vstdlib PRIVATE /ignore:4217)
endif()

if (SE_OS_WIN)
  set_source_files_properties(coroutine.cpp
    TARGET_DIRECTORY vstdlib
    PROPERTIES COMPILE_OPTIONS $<$<CONFIG:Debug>:/RTC->
  )
endif()


if (SE_OS_WIN)
  # ml64, VPC custom build step
  set_source_files_properties(coroutine_win64.masm getstackptr64.masm
    TARGET_DIRECTORY vstdlib
    PROPERTIES LANGUAGE ASM_MASM)
  target_sources(vstdlib PRIVATE coroutine_win64.masm getstackptr64.masm)
endif()
if (SE_CLANG_CL)
  # coroutine.cpp refuses to build with stack protection
  set_source_files_properties(coroutine.cpp TARGET_DIRECTORY vstdlib PROPERTIES COMPILE_OPTIONS /GS-)
endif()
