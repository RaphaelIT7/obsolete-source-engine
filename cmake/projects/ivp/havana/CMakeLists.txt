# Converted from ivp/havana/havana_constraints.vpc (VPC). Platforms: win, linux, mac.

set(SE_PROJECT_DIR ${SE_ROOT_DIR}/ivp/havana)

se_add_static_library(havana_constraints )

target_sources(havana_constraints PRIVATE
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ball_socket/ball_socket_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/fixed/fixed_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/hinge/hinge_bp_builder.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/hinge/hinge_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/prismatic/prismatic_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/pulley/pulley_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp_builder.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_constraint.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/core/rigid_body_core.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/effector/rigid_body_binary_effector.cpp
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ball_socket/ball_socket_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ball_socket/ball_socket_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/constraint_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/constraint_limit.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/fixed/fixed_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/fixed/fixed_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/hinge/hinge_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/hinge/hinge_bp_builder.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/hinge/hinge_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/prismatic/prismatic_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/prismatic/prismatic_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/pulley/pulley_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/pulley/pulley_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp_builder.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_bp.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_constraint.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/constraint/util/constraint_limit_util.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/core/vm_query_builder/mass_relative_vector3.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/core/vm_query_builder/vm_query_builder.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/physics.h
  ${SE_ROOT_DIR}/ivp/havana/havok/hk_physics/simunit/psi_info.h
)

if (SE_OS_WIN)
  target_sources(havana_constraints PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(havana_constraints PRIVATE
  VPHYSICS_EXPORTS
  HAVANA_CONSTRAINTS
  HAVOK_MOPP
  IVP_VERSION_SDK
)
target_include_directories(havana_constraints PRIVATE
  ${SE_ROOT_DIR}/ivp/ivp_intern
  ${SE_ROOT_DIR}/ivp/ivp_collision
  ${SE_ROOT_DIR}/ivp/ivp_physics
  ${SE_ROOT_DIR}/ivp/ivp_surface_manager
  ${SE_ROOT_DIR}/ivp/ivp_utility
  ${SE_ROOT_DIR}/ivp/ivp_controller
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder
  ${SE_ROOT_DIR}/ivp/havana/havok
  ${SE_ROOT_DIR}/ivp/havana
)

if (SE_OS_MACOS)
  target_compile_options(havana_constraints PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
