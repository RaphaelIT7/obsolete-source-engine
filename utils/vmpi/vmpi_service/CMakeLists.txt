# Converted from utils/vmpi/vmpi_service/vmpi_service.vpc (VPC). Platforms: win.

se_add_executable(vmpi_service WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vmpi_service.exe)

target_sources(vmpi_service PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/vmpi/iphelpers.cpp
  ${SE_ROOT_DIR}/utils/vmpi/tcpsocket_helpers.cpp
  ${SE_ROOT_DIR}/utils/vmpi/ThreadedTCPSocket.cpp
  ${SE_ROOT_DIR}/utils/vmpi/ThreadedTCPSocketEmu.cpp
  ${SE_ROOT_DIR}/utils/vmpi/threadhelpers.cpp
  perf_counters.cpp
  service_conn_mgr.cpp
  service_helpers.cpp
  StdAfx.cpp
  vmpi_service.cpp
  vmpi_service.rc
  perf_counters.h
  resource.h
  service_conn_mgr.h
  service_helpers.h
  StdAfx.h
  vmpi_service.h
)

target_compile_definitions(vmpi_service PRIVATE
  EXENAME=vmpi_service
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  PROTECTED_THINGS_DISABLE
)
target_include_directories(vmpi_service PRIVATE
  ${SE_ROOT_DIR}/utils/vmpi
)
target_link_libraries(vmpi_service PRIVATE
  pdh
  ws2_32
  odbc32
  odbccp32
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vmpi_service PRIVATE /NXCOMPAT)
endif()
