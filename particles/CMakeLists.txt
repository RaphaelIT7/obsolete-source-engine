# Converted from particles/particles.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(particles )

target_sources(particles PRIVATE
  addbuiltin_ops.cpp
  builtin_constraints.cpp
  builtin_initializers.cpp
  builtin_particle_emitters.cpp
  builtin_particle_forces.cpp
  builtin_particle_ops.cpp
  builtin_particle_render_ops.cpp
  particle_sort.cpp
  particles.cpp
  psheet.cpp
  particles_internal.h
  random_floats.h
  ${SE_ROOT_DIR}/public/particles/particles.h
)

if (SE_OS_WIN)
  target_sources(particles PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(particles PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
