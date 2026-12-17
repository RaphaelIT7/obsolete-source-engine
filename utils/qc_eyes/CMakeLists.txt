# Converted from utils/qc_eyes/qc_eyes.vpc (VPC). Platforms: win.

se_add_executable(qc_eyes WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/qc_eyes.exe)

target_sources(qc_eyes PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/common/windows/base_dlg.cpp
  ${SE_ROOT_DIR}/common/windows/bitmap_scale.cpp
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  QC_Eyes.cpp
  QC_Eyes.rc
  QC_EyesDlg.cpp
  StdAfx.cpp
  ${SE_ROOT_DIR}/common/windows/base_dlg.h
  ${SE_ROOT_DIR}/common/windows/bitmap_scale.h
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  QC_Eyes.h
  QC_EyesDlg.h
  resource.h
  StdAfx.h
)

target_compile_definitions(qc_eyes PRIVATE
  EXENAME=qc_eyes
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  NO_WARN_MBCS_MFC_DEPRECATION
)
target_include_directories(qc_eyes PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
)
target_link_libraries(qc_eyes PRIVATE
  windowscodecs
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_compile_options(qc_eyes PRIVATE /FIstdafx.h)
  target_link_options(qc_eyes PRIVATE /NXCOMPAT)
endif()
