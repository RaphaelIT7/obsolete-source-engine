# Converted from ivp/havana/havok/hk_base/hk_base.vpc (VPC). Platforms: win, linux, mac.

set(SE_PROJECT_DIR ${SE_ROOT_DIR}/ivp/havana/havok/hk_base)

se_add_static_library(hk_base )

target_sources(hk_base PRIVATE
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/array/array.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/base_types.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/console.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/hash/hash.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/memory/memory.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/memory/memory_util.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/stopwatch/stopwatch.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/string/string.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/array/array.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/array/array.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/array/pre_allocated_array.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/base.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/base_types.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/console.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/hash/hash.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/hash/hash.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/memory/memory.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/memory/memory.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/memory/memory_managed_virtual_class.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/memory/memory_util.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/stdafx.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/stopwatch/stopwatch.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/stopwatch/stopwatch_qpt.inl
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_base/string/string.h
)

if (SE_OS_WIN)
  target_sources(hk_base PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(hk_base PRIVATE
  VPHYSICS_EXPORTS
  HAVANA_CONSTRAINTS
  HAVOK_MOPP
)
target_include_directories(hk_base PRIVATE
  ${SE_ROOT_DIR}/ivp/havana/havok
  ${SE_ROOT_DIR}/ivp/havana
)

if (SE_OS_MACOS)
  target_compile_options(hk_base PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

se_target_precompile_header(hk_base hk_base/base.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  TARGET_DIRECTORY hk_base
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
