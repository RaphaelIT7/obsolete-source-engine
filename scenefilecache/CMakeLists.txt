# Converted from scenefilecache/scenefilecache.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(scenefilecache OUTPUT WIN bin/${SE_PLATSUBDIR}/scenefilecache.dll LINUX bin/scenefilecache64.so MAC bin/scenefilecache.dylib)

target_sources(scenefilecache PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  SceneFileCache.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/scenefilecache/ISceneFileCache.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (SE_OS_WIN)
  target_sources(scenefilecache PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(scenefilecache PRIVATE
  PROTECTED_THINGS_ENABLE
)
target_include_directories(scenefilecache PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(scenefilecache PRIVATE
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(scenefilecache PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(scenefilecache PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(scenefilecache PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(scenefilecache PRIVATE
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
  target_link_libraries(scenefilecache PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_compile_definitions(scenefilecache PRIVATE
    _WINDOWS
  )
endif()
