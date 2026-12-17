# Converted from utils/vmpi/vmpi_service_ui/vmpi_service_ui.vpc (VPC). Platforms: win.

se_add_executable(vmpi_service_ui WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vmpi_service_ui.exe)

target_sources(vmpi_service_ui PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/consolewnd.cpp
  ${SE_ROOT_DIR}/utils/vmpi/iphelpers.cpp
  ${SE_ROOT_DIR}/utils/vmpi/tcpsocket_helpers.cpp
  ${SE_ROOT_DIR}/utils/vmpi/ThreadedTCPSocket.cpp
  ${SE_ROOT_DIR}/utils/vmpi/ThreadedTCPSocketEmu.cpp
  ${SE_ROOT_DIR}/utils/vmpi/threadhelpers.cpp
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_service/service_conn_mgr.cpp
  shell_icon_mgr.cpp
  StdAfx.cpp
  vmpi_service_ui.cpp
  vmpi_service_ui.rc
  resource.h
  shell_icon_mgr.h
  StdAfx.h
)

target_compile_definitions(vmpi_service_ui PRIVATE
  EXENAME=vmpi_service_ui
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  PROTECTED_THINGS_DISABLE
)
target_include_directories(vmpi_service_ui PRIVATE
  ${SE_ROOT_DIR}/utils/vmpi
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_service
)
target_link_libraries(vmpi_service_ui PRIVATE
  ws2_32
  odbc32
  odbccp32
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vmpi_service_ui PRIVATE /NXCOMPAT)
endif()
