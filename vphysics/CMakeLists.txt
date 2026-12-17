# Converted from vphysics/vphysics.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vphysics OUTPUT WIN bin/${SE_PLATSUBDIR}/vphysics.dll LINUX bin/vphysics64.so MAC bin/vphysics.dylib)

target_sources(vphysics PRIVATE
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  convert.cpp
  dll_main.cpp
  ledgewriter.cpp
  main.cpp
  physics_airboat.cpp
  physics_collide.cpp
  physics_constraint.cpp
  physics_controller_raycast_vehicle.cpp
  physics_environment.cpp
  physics_fluid.cpp
  physics_friction.cpp
  physics_material.cpp
  physics_motioncontroller.cpp
  physics_object.cpp
  physics_shadow.cpp
  physics_spring.cpp
  physics_vehicle.cpp
  physics_virtualmesh.cpp
  stdafx.cpp
  trace.cpp
  vcollide_parse.cpp
  vphysics_saverestore.cpp
  ${SE_ROOT_DIR}/public/datamap.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/vcollide.h
  ${SE_ROOT_DIR}/public/vcollide_parse.h
  ${SE_ROOT_DIR}/public/vphysics/collision_set.h
  ${SE_ROOT_DIR}/public/vphysics/constraints.h
  ${SE_ROOT_DIR}/public/vphysics/friction.h
  ${SE_ROOT_DIR}/public/vphysics/object_hash.h
  ${SE_ROOT_DIR}/public/vphysics/performance.h
  ${SE_ROOT_DIR}/public/vphysics/player_controller.h
  ${SE_ROOT_DIR}/public/vphysics/stats.h
  ${SE_ROOT_DIR}/public/vphysics/vehicles.h
  ${SE_ROOT_DIR}/public/vphysics_interface.h
  cbase.h
  convert.h
  linear_solver.h
  physics_airboat.h
  physics_constraint.h
  physics_controller_raycast_vehicle.h
  physics_environment.h
  physics_fluid.h
  physics_friction.h
  physics_material.h
  physics_motioncontroller.h
  physics_object.h
  physics_shadow.h
  physics_spring.h
  physics_trace.h
  physics_vehicle.h
  vcollide_parse_private.h
  vphysics_internal.h
  vphysics_saverestore.h
)

if (SE_OS_WIN)
  target_sources(vphysics PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(vphysics PRIVATE
  VPHYSICS_EXPORTS
  HAVANA_CONSTRAINTS
  HAVOK_MOPP
)
target_include_directories(vphysics PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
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
target_link_libraries(vphysics PRIVATE
  havana_constraints
  hk_base
  hk_math
  ivp_compactbuilder
  ivp_physics
  mathlib
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vphysics PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vphysics PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vphysics PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(vphysics PRIVATE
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

if (SE_OS_MACOS)
  target_link_libraries(vphysics PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_compile_options(vphysics PRIVATE /GR-)
endif()

se_target_precompile_header(vphysics cbase.h)
set_source_files_properties(
  convert.cpp
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  TARGET_DIRECTORY vphysics
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
