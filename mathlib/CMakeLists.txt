# Converted from mathlib/mathlib.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(mathlib )

target_sources(mathlib PRIVATE
  almostequal.cpp
  anorms.cpp
  bumpvects.cpp
  color_conversion.cpp
  halton.cpp
  IceKey.cpp
  imagequant.cpp
  lightdesc.cpp
  mathlib_base.cpp
  polyhedron.cpp
  powsse.cpp
  quantize.cpp
  randsse.cpp
  simdvectormatrix.cpp
  sparse_convolution_noise.cpp
  spherical.cpp
  sse.cpp
  sseconst.cpp
  ssenoise.cpp
  vector.cpp
  vmatrix.cpp
  3dnow.h
  noisedata.h
  sse.h
  ${SE_ROOT_DIR}/public/mathlib/anorms.h
  ${SE_ROOT_DIR}/public/mathlib/bumpvects.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_3d_unitvec.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_light_cube.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_vector.h
  ${SE_ROOT_DIR}/public/mathlib/halton.h
  ${SE_ROOT_DIR}/public/mathlib/IceKey.H
  ${SE_ROOT_DIR}/public/mathlib/lightdesc.h
  ${SE_ROOT_DIR}/public/mathlib/math_pfns.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/noise.h
  ${SE_ROOT_DIR}/public/mathlib/polyhedron.h
  ${SE_ROOT_DIR}/public/mathlib/quantize.h
  ${SE_ROOT_DIR}/public/mathlib/simdvectormatrix.h
  ${SE_ROOT_DIR}/public/mathlib/spherical_geometry.h
  ${SE_ROOT_DIR}/public/mathlib/ssemath.h
  ${SE_ROOT_DIR}/public/mathlib/ssequaternion.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/mathlib/vplane.h
)

if (NOT SE_OS_MACOS)
  target_sources(mathlib PRIVATE
    3dnow.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(mathlib PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(mathlib PRIVATE
  MATHLIB_LIB
)
target_include_directories(mathlib PRIVATE
  ${SE_ROOT_DIR}/public/mathlib
)

if (SE_OS_MACOS)
  target_compile_options(mathlib PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
