# Converted from utils/vmpi/vmpi.vpc (VPC). Platforms: win.

se_add_static_library(vmpi )

target_sources(vmpi PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/threads.cpp
  iphelpers.cpp
  loopback_channel.cpp
  messbuf.cpp
  ThreadedTCPSocket.cpp
  ThreadedTCPSocketEmu.cpp
  threadhelpers.cpp
  vmpi.cpp
  vmpi_distribute_tracker.cpp
  vmpi_distribute_work.cpp
  vmpi_distribute_work_default.cpp
  vmpi_distribute_work_sdk.cpp
  vmpi_filesystem.cpp
  vmpi_filesystem_master.cpp
  vmpi_filesystem_worker.cpp
  ${SE_ROOT_DIR}/utils/common/threads.h
  ichannel.h
  iphelpers.h
  IThreadedTCPSocket.h
  loopback_channel.h
  messbuf.h
  tcpsocket.h
  ThreadedTCPSocketEmu.h
  threadhelpers.h
  vmpi.h
  vmpi_defs.h
  vmpi_filesystem.h
  vmpi_filesystem_internal.h
)

target_compile_definitions(vmpi PRIVATE
  PROTECTED_THINGS_DISABLE
  MPI
)
target_include_directories(vmpi PRIVATE
  ${SE_ROOT_DIR}/utils/common
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/thirdparty/zlib
  ${SE_ROOT_DIR}/thirdparty/zlib/out
  ${SE_ROOT_DIR}/thirdparty/zlib/out/Release
)
target_link_libraries(vmpi PRIVATE
  ${SE_ROOT_DIR}/thirdparty/zlib/out/Release/libzs.lib
)
