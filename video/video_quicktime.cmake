# Converted from video/video_quicktime.vpc (VPC). Platforms: mac.

se_add_shared_library(video_quicktime OUTPUT MAC bin/video_quicktime.dylib)

target_sources(video_quicktime PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  quicktime_material.cpp
  quicktime_recorder.cpp
  quicktime_video.cpp
)

target_link_libraries(video_quicktime PRIVATE
  tier0
  vstdlib
  breakpad
  coroutine_osx
  tier2
  tier1
  "-framework Quicktime"
  "-framework Carbon"
  iconv
)
