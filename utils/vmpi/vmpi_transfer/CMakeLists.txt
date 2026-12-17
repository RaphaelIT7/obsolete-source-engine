# Converted from utils/vmpi/vmpi_transfer/vmpi_transfer.vpc (VPC). Platforms: win.

se_add_executable(vmpi_transfer CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vmpi_transfer.exe)

target_sources(vmpi_transfer PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  ${SE_ROOT_DIR}/utils/common/threads.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  ${SE_ROOT_DIR}/utils/common/vmpi_tools_shared.cpp
  vmpi_transfer.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/basehandle.h
  ${SE_ROOT_DIR}/public/bitvec.h
  ${SE_ROOT_DIR}/public/bspfile.h
  ${SE_ROOT_DIR}/public/bspflags.h
  ${SE_ROOT_DIR}/public/bsptreedata.h
  ${SE_ROOT_DIR}/public/builddisp.h
  ${SE_ROOT_DIR}/public/chunkfile.h
  ${SE_ROOT_DIR}/public/cmodel.h
  ${SE_ROOT_DIR}/public/collisionutils.h
  ${SE_ROOT_DIR}/public/const.h
  ${SE_ROOT_DIR}/public/coordsize.h
  ${SE_ROOT_DIR}/public/disp_common.h
  ${SE_ROOT_DIR}/public/disp_powerinfo.h
  ${SE_ROOT_DIR}/public/disp_vertindex.h
  ${SE_ROOT_DIR}/public/dispcoll_common.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/gamebspfile.h
  ${SE_ROOT_DIR}/public/gametrace.h
  ${SE_ROOT_DIR}/public/ihandleentity.h
  ${SE_ROOT_DIR}/public/iscratchpad3d.h
  ${SE_ROOT_DIR}/public/ivraddll.h
  ${SE_ROOT_DIR}/public/materialsystem/hardwareverts.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterial.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialvar.h
  ${SE_ROOT_DIR}/public/materialsystem/materialsystem_config.h
  ${SE_ROOT_DIR}/public/mathlib/anorms.h
  ${SE_ROOT_DIR}/public/mathlib/bumpvects.h
  ${SE_ROOT_DIR}/public/mathlib/compressed_vector.h
  ${SE_ROOT_DIR}/public/mathlib/halton.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/mathlib/vplane.h
  ${SE_ROOT_DIR}/public/optimize.h
  ${SE_ROOT_DIR}/public/scratchpad3d.h
  ${SE_ROOT_DIR}/public/ScratchPadUtils.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/studio.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier0/vprof.h
  ${SE_ROOT_DIR}/public/tier1/bitbuf.h
  ${SE_ROOT_DIR}/public/tier1/byteswap.h
  ${SE_ROOT_DIR}/public/tier1/characterset.h
  ${SE_ROOT_DIR}/public/tier1/checksum_crc.h
  ${SE_ROOT_DIR}/public/tier1/checksum_md5.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/tokenreader.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utlhash.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/trace.h
  ${SE_ROOT_DIR}/public/vcollide.h
  ${SE_ROOT_DIR}/public/vphysics_interface.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/vtf/vtf.h
  ${SE_ROOT_DIR}/public/wadtypes.h
  ${SE_ROOT_DIR}/public/worldsize.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  ${SE_ROOT_DIR}/utils/common/vmpi_tools_shared.h
  ${SE_ROOT_DIR}/utils/vmpi/iphelpers.h
  ${SE_ROOT_DIR}/utils/vmpi/messbuf.h
  ${SE_ROOT_DIR}/utils/vmpi/mysql_wrapper.h
  ${SE_ROOT_DIR}/utils/vmpi/threadhelpers.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_defs.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_dispatch.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_distribute_work.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_filesystem.h
  vmpi_transfer.h
)

target_compile_definitions(vmpi_transfer PRIVATE
  EXENAME=vmpi_transfer
  MPI
  PROTECTED_THINGS_DISABLE
)
target_include_directories(vmpi_transfer PRIVATE
  ${SE_ROOT_DIR}/utils/vmpi
)
target_link_libraries(vmpi_transfer PRIVATE
  ws2_32
  tier0
  tier1
  tier2
  vmpi
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vmpi_transfer PRIVATE /NXCOMPAT)
endif()
