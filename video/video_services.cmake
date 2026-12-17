# Converted from video/video_services.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(video_services OUTPUT WIN bin/${SE_PLATSUBDIR}/video_services.dll LINUX bin/video_services64.so MAC bin/video_services.dylib)

target_sources(video_services PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  videoservices.cpp
  ${SE_ROOT_DIR}/public/video/ivideoservices.h
  video_macros.h
  videoservices.h
  videosubsystem.h
)

if (SE_OS_WIN)
  target_sources(video_services PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_link_libraries(video_services PRIVATE
  tier1
  tier2
  tier3
)

if (NOT SE_OS_LINUX)
  target_link_libraries(video_services PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(video_services PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(video_services PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(video_services PRIVATE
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
  target_link_libraries(video_services PRIVATE
    breakpad
    coroutine_osx
    "-framework Carbon"
    iconv
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(video_services PRIVATE
    User32
  )
endif()
