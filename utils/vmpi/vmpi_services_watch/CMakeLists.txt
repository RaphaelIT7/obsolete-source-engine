# Converted from utils/vmpi/vmpi_services_watch/vmpi_services_watch.vpc (VPC). Platforms: win.

se_add_executable(vmpi_services_watch WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vmpi_services_watch.exe)

target_sources(vmpi_services_watch PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/vmpi/idle_dialog.cpp
  ${SE_ROOT_DIR}/utils/vmpi/net_view_thread.cpp
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_browser_helpers.cpp
  PatchTimeout.cpp
  ServicesDlg.cpp
  SetPasswordDlg.cpp
  StdAfx.cpp
  vmpi_browser_services.cpp
  vmpi_browser_services.rc
  ${SE_ROOT_DIR}/utils/vmpi/win_idle.cpp
  ${SE_ROOT_DIR}/utils/vmpi/window_anchor_mgr.cpp
  ${SE_ROOT_DIR}/utils/vmpi/idle_dialog.h
  ${SE_ROOT_DIR}/utils/vmpi/net_view_thread.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_defs.h
  PatchTimeout.h
  resource.h
  ServicesDlg.h
  SetPasswordDlg.h
  StdAfx.h
  vmpi_browser_services.h
  ${SE_ROOT_DIR}/utils/vmpi/win_idle.h
  ${SE_ROOT_DIR}/utils/vmpi/window_anchor_mgr.h
)

target_compile_definitions(vmpi_services_watch PRIVATE
  EXENAME=vmpi_services_watch
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  PROTECTED_THINGS_DISABLE
  WINVER=0x501
  NO_WARN_MBCS_MFC_DEPRECATION
)
target_include_directories(vmpi_services_watch PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/utils/vmpi
)
target_link_libraries(vmpi_services_watch PRIVATE
  ws2_32
  tier0
  tier1
  vmpi
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vmpi_services_watch PRIVATE /NXCOMPAT)
endif()
