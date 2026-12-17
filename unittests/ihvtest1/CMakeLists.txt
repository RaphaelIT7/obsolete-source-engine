# Converted from unittests/ihvtest1/ihvtest1.vpc (VPC). Platforms: win.

se_add_executable(ihvtest1 WIN32 OUTPUT WIN bin/unittests/${SE_PLATSUBDIR}/ihvtest1.exe)

target_sources(ihvtest1 PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ihvtest1.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/basehandle.h
  ${SE_ROOT_DIR}/public/bitvec.h
  ${SE_ROOT_DIR}/public/bone_accessor.h
  ${SE_ROOT_DIR}/public/bone_setup.h
  ${SE_ROOT_DIR}/public/bspflags.h
  ${SE_ROOT_DIR}/public/clientstats.h
  ${SE_ROOT_DIR}/public/cmodel.h
  ${SE_ROOT_DIR}/public/collisionutils.h
  ${SE_ROOT_DIR}/public/const.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/gametrace.h
  ${SE_ROOT_DIR}/public/ihandleentity.h
  ${SE_ROOT_DIR}/public/istudiorender.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialproxyfactory.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystemhardwareconfig.h
  ${SE_ROOT_DIR}/public/materialsystem/materialsystem_config.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_vector.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/studio.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/mem.h
  ${SE_ROOT_DIR}/public/tier0/memalloc.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier0/vprof.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vcollide.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

target_compile_definitions(ihvtest1 PRIVATE
  EXENAME=ihvtest1
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  IHVTEST
)
target_include_directories(ihvtest1 PRIVATE
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(ihvtest1 PRIVATE
  appframework
  mathlib
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(ihvtest1 PRIVATE /NXCOMPAT)
endif()
