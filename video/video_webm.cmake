# Converted from video/video_webm.vpc (VPC). Platforms: linux.

se_add_shared_library(video_webm OUTPUT LINUX bin/video_webm64.so)

target_sources(video_webm PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  webm_recorder.cpp
  webm_video.cpp
)

target_include_directories(video_webm PRIVATE
  ${SE_ROOT_DIR}/thirdparty/libvpx-v1.1.0
  ${SE_ROOT_DIR}/thirdparty/libvorbis-1.3.2/include
  ${SE_ROOT_DIR}/thirdparty/libwebm
  ${SE_ROOT_DIR}/thirdparty/libogg-1.2.2/include
)
target_compile_options(video_webm PRIVATE
  -mcx16
  -fno-strict-aliasing
)
target_link_libraries(video_webm PRIVATE
  tier1
  tier2
  ${SE_ROOT_DIR}/lib/common/linux64/libvorbis64.a
  ${SE_ROOT_DIR}/lib/common/linux64/libvpx64.a
  ${SE_ROOT_DIR}/lib/common/linux64/libwebm64.a
  ${SE_ROOT_DIR}/lib/common/linux64/libvorbisenc64.a
  ${SE_ROOT_DIR}/lib/common/linux64/libogg64.a
  -L../lib/public/linux64
  -ltier064
  -lvstdlib64
)
target_link_options(video_webm PRIVATE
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
