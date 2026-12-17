# Converted from choreoobjects/choreoobjects.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(choreoobjects )

target_sources(choreoobjects PRIVATE
  ${SE_ROOT_DIR}/game/shared/choreoactor.cpp
  ${SE_ROOT_DIR}/game/shared/choreochannel.cpp
  ${SE_ROOT_DIR}/game/shared/choreoevent.cpp
  ${SE_ROOT_DIR}/game/shared/choreoscene.cpp
  ${SE_ROOT_DIR}/game/shared/sceneimage.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/game/shared/choreoactor.h
  ${SE_ROOT_DIR}/game/shared/choreochannel.h
  ${SE_ROOT_DIR}/game/shared/choreoevent.h
  ${SE_ROOT_DIR}/game/shared/choreoscene.h
  ${SE_ROOT_DIR}/game/shared/ichoreoeventcallback.h
  ${SE_ROOT_DIR}/game/shared/sceneimage.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
)

if (SE_OS_WIN)
  target_sources(choreoobjects PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_include_directories(choreoobjects PRIVATE
  ${SE_ROOT_DIR}/game/shared
  ${SE_ROOT_DIR}/utils/common
)

if (SE_OS_MACOS)
  target_compile_options(choreoobjects PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
