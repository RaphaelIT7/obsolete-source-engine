# Converted from utils/vmpi/vmpi_job_watch/vmpi_job_watch.vpc (VPC). Platforms: win.

se_add_executable(vmpi_job_watch WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vmpi_job_watch.exe)

target_sources(vmpi_job_watch PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/common/consolewnd.cpp
  ${SE_ROOT_DIR}/utils/vmpi/idle_dialog.cpp
  ${SE_ROOT_DIR}/utils/vmpi/mysql_async.cpp
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_browser_helpers.cpp
  GraphControl.cpp
  JobWatchDlg.cpp
  vmpi_browser_job_watch.cpp
  vmpi_browser_job_watch.rc
  ${SE_ROOT_DIR}/utils/vmpi/win_idle.cpp
  ${SE_ROOT_DIR}/utils/vmpi/window_anchor_mgr.cpp
  ${SE_ROOT_DIR}/utils/common/consolewnd.h
  ${SE_ROOT_DIR}/utils/vmpi/idle_dialog.h
  ${SE_ROOT_DIR}/utils/vmpi/mysql_async.h
  ${SE_ROOT_DIR}/utils/vmpi/mysql_wrapper.h
  GraphControl.h
  JobWatchDlg.h
  resource.h
  StdAfx.h
  vmpi_browser_job_watch.h
  ${SE_ROOT_DIR}/utils/vmpi/win_idle.h
)

target_compile_definitions(vmpi_job_watch PRIVATE
  EXENAME=vmpi_job_watch
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  PROTECTED_THINGS_DISABLE
  WINVER=0x501
  NO_WARN_MBCS_MFC_DEPRECATION
)
target_include_directories(vmpi_job_watch PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/utils/vmpi
  ${SE_ROOT_DIR}/utils/vmpi/mysql/include
)
target_link_libraries(vmpi_job_watch PRIVATE
  tier0
  tier1
  vstdlib
)
target_link_libraries(vmpi_job_watch PRIVATE
  $<$<CONFIG:Debug>:nafxcwd>
)
target_link_libraries(vmpi_job_watch PRIVATE
  $<$<NOT:$<CONFIG:Debug>>:nafxcw>
  $<$<NOT:$<CONFIG:Debug>>:libcmt>
)

if (SE_OS_WIN)
  target_link_options(vmpi_job_watch PRIVATE /NXCOMPAT $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:nafxcwd.lib> $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:libcmtd.lib> $<$<CONFIG:Debug>:/NODEFAULTLIB:nafxcw.lib> $<$<CONFIG:Debug>:/NODEFAULTLIB:libcmt.lib>)
endif()
