# Converted from replay/common/replay_common.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(replay_common )

target_sources(replay_common PRIVATE
  basereplayserializeable.cpp
  performance.cpp
  replay.cpp
  replaylib.cpp
  replaytime.cpp
  replayutils.cpp
  screenshot.cpp
  ${SE_ROOT_DIR}/common/replay/performance.h
  ${SE_ROOT_DIR}/common/replay/replay.h
  ${SE_ROOT_DIR}/common/replay/replaylib.h
  ${SE_ROOT_DIR}/common/replay/replaytime.h
  ${SE_ROOT_DIR}/common/replay/replayutils.h
  ${SE_ROOT_DIR}/common/replay/screenshot.h
  ${SE_ROOT_DIR}/common/replay/shared_defs.h
)

if (SE_OS_WIN)
  target_sources(replay_common PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(replay_common PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
