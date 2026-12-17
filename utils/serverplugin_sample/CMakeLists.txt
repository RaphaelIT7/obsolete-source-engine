# Converted from utils/serverplugin_sample/serverplugin_empty.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(serverplugin_empty OUTPUT WIN bin/${SE_PLATSUBDIR}/serverplugin_empty.dll LINUX bin/serverplugin_empty64.so MAC bin/serverplugin_empty.dylib)

target_sources(serverplugin_empty PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  serverplugin_bot.cpp
  serverplugin_empty.cpp
  ${SE_ROOT_DIR}/public/Color.h
  ${SE_ROOT_DIR}/public/eiface.h
  ${SE_ROOT_DIR}/public/engine/iserverplugin.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/game/server/iplayerinfo.h
  ${SE_ROOT_DIR}/public/igameevents.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/mem.h
  ${SE_ROOT_DIR}/public/tier0/memalloc.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (SE_OS_WIN)
  target_sources(serverplugin_empty PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(serverplugin_empty PRIVATE
  serverplugin_emptyONLY
  _MBCS
)
target_include_directories(serverplugin_empty PRIVATE
  ${SE_ROOT_DIR}/game/server
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(serverplugin_empty PRIVATE
  mathlib
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(serverplugin_empty PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(serverplugin_empty PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(serverplugin_empty PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(serverplugin_empty PRIVATE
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
  target_link_libraries(serverplugin_empty PRIVATE
    breakpad
    coroutine_osx
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(serverplugin_empty PRIVATE
    odbc32
    odbccp32
  )
endif()
