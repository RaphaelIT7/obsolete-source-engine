# Converted from utils/vvis/vvis_dll.vpc (VPC). Platforms: win.

se_add_shared_library(vvis_dll OUTPUT WIN bin/${SE_PLATSUBDIR}/vvis_dll.dll)

target_sources(vvis_dll PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/loadcmdline.cpp
  ${SE_ROOT_DIR}/public/lumpfiles.cpp
  ${SE_ROOT_DIR}/public/scratchpad3d.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  ${SE_ROOT_DIR}/utils/common/bsplib.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/MySqlDatabase.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  ${SE_ROOT_DIR}/utils/common/scratchpad_helpers.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/utils/common/threads.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  flow.cpp
  vvis.cpp
  WaterDist.cpp
  ${SE_ROOT_DIR}/public/bspfile.h
  ${SE_ROOT_DIR}/public/bspflags.h
  ${SE_ROOT_DIR}/public/bsptreedata.h
  ${SE_ROOT_DIR}/public/cmodel.h
  ${SE_ROOT_DIR}/public/gamebspfile.h
  ${SE_ROOT_DIR}/public/mathlib/bumpvects.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier1/byteswap.h
  ${SE_ROOT_DIR}/public/tier1/checksum_crc.h
  ${SE_ROOT_DIR}/public/tier1/checksum_md5.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vcollide.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/wadtypes.h
  ${SE_ROOT_DIR}/utils/common/bsplib.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/ISQLDBReplyTarget.h
  ${SE_ROOT_DIR}/utils/common/MySqlDatabase.h
  ${SE_ROOT_DIR}/utils/common/pacifier.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  ${SE_ROOT_DIR}/utils/common/threads.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  ${SE_ROOT_DIR}/utils/common/vmpi_tools_shared.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_distribute_work.h
  mpivis.h
  vis.h
)

target_compile_definitions(vvis_dll PRIVATE
  PROTECTED_THINGS_DISABLE
)
target_include_directories(vvis_dll PRIVATE
  ${SE_ROOT_DIR}/utils/common
  ${SE_ROOT_DIR}/utils/vmpi
  ${SE_ROOT_DIR}/utils/vmpi/mysql/include
)
target_link_libraries(vvis_dll PRIVATE
  odbc32
  odbccp32
  ws2_32
  user32
  gdi32
  lzma
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)
