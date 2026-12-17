# Converted from ivp/ivp_compact_builder/ivp_compactbuilder.vpc (VPC). Platforms: win, linux, mac.

set(SE_PROJECT_DIR ${SE_ROOT_DIR}/ivp/ivp_compact_builder)

se_add_static_library(ivp_compactbuilder )

target_sources(ivp_compactbuilder PRIVATE
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/3dsimport_co.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_cutfac.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_cvdec3.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_drdec3.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_dsphdc.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_edght.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_initcb.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_insed3.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_insfac.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_insvr3.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_prime.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_ptpolg.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack_resedg.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_compact_ledge_gen.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_compact_modify.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_compact_recursive.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_convex_decompositor.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_halfspacesoup.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_i_fpoint_vhash.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_i_point_vhash.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_object_polygon_tetra.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_rot_inertia_solver.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_halfspacesoup.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_ledge_soup.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_pointsoup.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_polygon_convex.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_polyhdrn_cncv.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_q12.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_templates_intern.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_tetra_intrude.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivv_cluster_min_hash.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_geom.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_geom2.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_global.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_io.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_mem.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_merge.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_poly.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_poly2.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_qset.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_stat.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_user.cxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/3dsimport_load.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/geompack.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_compact_ledge_gen.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_compact_modify.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_compact_recursive.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_convex_decompositor.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_halfspacesoup.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_i_fpoint_vhash.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_i_point_vhash.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_object_polygon_tetra.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_rot_inertia_solver.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_3ds.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_halfspacesoup.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_ledge_soup.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_pointsoup.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_polygon_convex.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_polyhdrn_cncv.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_surbuild_q12.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_templates_intern.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_tetra_intrude.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivp_triangle_gen.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/ivv_cluster_min_hash.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_a.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_geom.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_io.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_mem.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_merge.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_poly.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_qset.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_stat.hxx
  ${SE_ROOT_DIR}/ivp/ivp_compact_builder/qhull_user.hxx
)

if (SE_OS_WIN)
  target_sources(ivp_compactbuilder PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(ivp_compactbuilder PRIVATE
  IVP_VERSION_SDK
  HAVOK_MOPP
)
target_include_directories(ivp_compactbuilder PRIVATE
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
  target_compile_options(ivp_compactbuilder PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

se_target_precompile_header(ivp_compactbuilder ivp_physics.hxx)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  TARGET_DIRECTORY ivp_compactbuilder
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
