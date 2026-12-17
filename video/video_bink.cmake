# Converted from video/video_bink.vpc (VPC). Platforms: win, linux.

se_add_shared_library(video_bink OUTPUT WIN bin/${SE_PLATSUBDIR}/video_bink.dll LINUX bin/video_bink64.so)

target_sources(video_bink PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  bink_common.h
  bink_video.h
  video_macros.h
  videosubsystem.h
)

if (SE_OS_WIN)
  target_sources(video_bink PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    bink_material.cpp
    bink_video.cpp
  )
endif()

target_include_directories(video_bink PRIVATE
  ${SE_ROOT_DIR}/thirdparty/bink/include
)
target_link_libraries(video_bink PRIVATE
  tier1
  tier2
)

if (SE_OS_LINUX)
  target_compile_options(video_bink PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(video_bink PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(video_bink PRIVATE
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

if (SE_OS_WIN)
  target_link_libraries(video_bink PRIVATE
    Ole32
    ${SE_ROOT_DIR}/thirdparty/bink/bin/win64/bink2w64.lib
    tier0
    vstdlib
  )
endif()


if (SE_OS_WIN)
  se_copy_after_build(video_bink DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES ${SE_ROOT_DIR}/thirdparty/bink/bin/win64/bink2w64.dll)
endif()
