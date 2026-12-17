# Converted from utils/studiomdl/studiomdl.vpc (VPC). Platforms: win.

se_add_executable(studiomdl CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/studiomdl.exe)

target_sources(studiomdl PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/common/studiobyteswap.cpp
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/mdlobjects/mdlobjects.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects_compiletools.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/physdll.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  checkuv.cpp
  collisionmodel.cpp
  dmxsupport.cpp
  hardwarematrixstate.cpp
  hardwarevertexcache.cpp
  mrmsupport.cpp
  objsupport.cpp
  optimize.cpp
  perfstats.cpp
  simplify.cpp
  studiomdl.cpp
  UnifyLODs.cpp
  v1support.cpp
  write.cpp
  ${SE_ROOT_DIR}/common/studiobyteswap.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/basehandle.h
  ${SE_ROOT_DIR}/public/bitvec.h
  ${SE_ROOT_DIR}/public/bone_accessor.h
  ${SE_ROOT_DIR}/public/bone_setup.h
  ${SE_ROOT_DIR}/public/bspflags.h
  ${SE_ROOT_DIR}/public/cmodel.h
  ${SE_ROOT_DIR}/public/collisionutils.h
  ${SE_ROOT_DIR}/public/const.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/gametrace.h
  ${SE_ROOT_DIR}/public/ihandleentity.h
  ${SE_ROOT_DIR}/public/istudiorender.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterial.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialvar.h
  ${SE_ROOT_DIR}/public/materialsystem/materialsystem_config.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_vector.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/mathlib/vplane.h
  ${SE_ROOT_DIR}/public/optimize.h
  ${SE_ROOT_DIR}/public/phyfile.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/studio.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/memdbgoff.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier0/vprof.h
  ${SE_ROOT_DIR}/public/tier1/byteswap.h
  ${SE_ROOT_DIR}/public/tier1/characterset.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/tier3/tier3.h
  ${SE_ROOT_DIR}/public/vcollide.h
  ${SE_ROOT_DIR}/public/vcollide_parse.h
  ${SE_ROOT_DIR}/public/vphysics/constraints.h
  ${SE_ROOT_DIR}/public/vphysics_interface.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/thirdparty/nvtristrip/NvTriStrip.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/physdll.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  checkuv.h
  collisionmodel.h
  filebuffer.h
  hardwarematrixstate.h
  hardwarevertexcache.h
  perfstats.h
  studiomdl.h
)

target_compile_definitions(studiomdl PRIVATE
  EXENAME=studiomdl
  PROTECTED_THINGS_DISABLE
)
target_include_directories(studiomdl PRIVATE
  ${SE_ROOT_DIR}/thirdparty/nvtristrip
)
target_link_libraries(studiomdl PRIVATE
  WinMM
  User32
  appframework
  datamodel
  dmserializers
  mathlib
  mdlobjects
  movieobjects
  tier0
  tier1
  tier2
  tier3
  vstdlib
)
target_link_libraries(studiomdl PRIVATE
  $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/nvtristrip/out/Debug/nvTriStrip.lib>
)
target_link_libraries(studiomdl PRIVATE
  $<$<NOT:$<CONFIG:Debug>>:${SE_ROOT_DIR}/thirdparty/nvtristrip/out/Release/nvTriStrip.lib>
)

if (SE_OS_WIN)
  target_link_options(studiomdl PRIVATE /NXCOMPAT)
endif()
