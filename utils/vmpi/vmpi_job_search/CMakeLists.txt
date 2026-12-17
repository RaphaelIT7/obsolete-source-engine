# Converted from utils/vmpi/vmpi_job_search/vmpi_job_search.vpc (VPC). Platforms: win.

se_add_executable(vmpi_job_search WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vmpi_job_search.exe)

target_sources(vmpi_job_search PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/utils/vmpi/net_view_thread.cpp
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_browser_helpers.cpp
  JobSearchDlg.cpp
  StdAfx.cpp
  vmpi_browser_job_search.cpp
  vmpi_browser_job_search.rc
  ${SE_ROOT_DIR}/utils/vmpi/window_anchor_mgr.cpp
  ${SE_ROOT_DIR}/utils/vmpi/mysql_wrapper.h
  ${SE_ROOT_DIR}/utils/vmpi/net_view_thread.h
  ${SE_ROOT_DIR}/utils/vmpi/vmpi_browser_helpers.h
  JobSearchDlg.h
  resource.h
  StdAfx.h
  vmpi_browser_job_search.h
  ${SE_ROOT_DIR}/utils/vmpi/window_anchor_mgr.h
)

target_compile_definitions(vmpi_job_search PRIVATE
  EXENAME=vmpi_job_search
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  PROTECTED_THINGS_DISABLE
  WINVER=0x501
  NO_WARN_MBCS_MFC_DEPRECATION
)
target_include_directories(vmpi_job_search PRIVATE
  ${SE_ROOT_DIR}/utils/vmpi
  ${SE_ROOT_DIR}/utils/vmpi/mysql/include
)
target_link_libraries(vmpi_job_search PRIVATE
  tier0
  tier1
  vstdlib
)
target_link_libraries(vmpi_job_search PRIVATE
  $<$<CONFIG:Debug>:nafxcwd>
)
target_link_libraries(vmpi_job_search PRIVATE
  $<$<NOT:$<CONFIG:Debug>>:nafxcw>
  $<$<NOT:$<CONFIG:Debug>>:libcmt>
)

if (SE_OS_WIN)
  target_link_options(vmpi_job_search PRIVATE /NXCOMPAT $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:nafxcwd.lib> $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:libcmtd.lib> $<$<CONFIG:Debug>:/NODEFAULTLIB:nafxcw.lib> $<$<CONFIG:Debug>:/NODEFAULTLIB:libcmt.lib>)
endif()
