# Converted from ivp/havana/havok/hk_math/hk_math.vpc (VPC). Platforms: win, linux, mac.

set(SE_PROJECT_DIR ${SE_ROOT_DIR}/ivp/havana/havok/hk_math)

se_add_static_library(hk_math )

target_sources(hk_math PRIVATE
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/densematrix.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/densematrix_util.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/eulerangles.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/gauss_elimination/gauss_elimination.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/incr_lu/incr_lu.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/lcp/lcp_solver.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/math.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/matrix3.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/odesolve.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/plane.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/quaternion/quaternion.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/quaternion/quaternion_util.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/rotation.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/spatial_matrix.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/spatial_vector.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/transform.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector3/vector3.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector3/vector3_util.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/base_math.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/dense_vector.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/dense_vector.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/densematrix.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/densematrix.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/densematrix_util.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/densematrix_util.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/eulerangles.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/gauss_elimination/gauss_elimination.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/incr_lu/incr_lu.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/interval.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/lcp/lcp_solver.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/math.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/matrix/matrix_inverter.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/matrix3.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/matrix3.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/odesolve.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/plane.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/plane.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/qtransform.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/qtransform.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/quaternion/quaternion.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/quaternion/quaternion.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/quaternion/quaternion_util.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/ray.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/ray.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/rotation.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/rotation.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/spatial_matrix.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/spatial_matrix.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/spatial_vector.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/spatial_vector.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/stdafx.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/transform.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/transform.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/types.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vecmath.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector3/vector3.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector3/vector3.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector3/vector3_util.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector3/vector3_util.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector4.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector4.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector_fpu/vector_fpu.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_math/vector_fpu/vector_fpu.inl
)

if (SE_OS_WIN)
  target_sources(hk_math PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(hk_math PRIVATE
  VPHYSICS_EXPORTS
  HAVANA_CONSTRAINTS
  HAVOK_MOPP
)
target_include_directories(hk_math PRIVATE
  ${SE_ROOT_DIR}/ivp/havana/havok
  ${SE_ROOT_DIR}/ivp/havana
  ${SE_ROOT_DIR}/ivp/ivp_utility
)
target_compile_definitions(hk_math PRIVATE
  $<$<CONFIG:Debug>:HK_DEBUG>
)

if (SE_OS_MACOS)
  target_compile_options(hk_math PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

if (SE_OS_POSIX)
  target_compile_definitions(hk_math PRIVATE
    $<$<CONFIG:Debug>:_LIB>
  )
endif()

se_target_precompile_header(hk_math hk_math/vecmath.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  TARGET_DIRECTORY hk_math
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
