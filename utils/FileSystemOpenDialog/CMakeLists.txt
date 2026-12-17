# Converted from utils/FileSystemOpenDialog/filesystemopendialog.vpc (VPC). Platforms: win.

se_add_shared_library(filesystemopendialog OUTPUT WIN bin/${SE_PLATSUBDIR}/filesystemopendialog.dll)

target_sources(filesystemopendialog PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/common/windows/base_dlg.cpp
  ${SE_ROOT_DIR}/common/windows/bitmap_scale.cpp
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.cpp
  ${SE_ROOT_DIR}/public/tier0/afxmem_override.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  FileSystemOpenDialog.rc
  FileSystemOpenDlg.cpp
  StdAfx.cpp
  ${SE_ROOT_DIR}/common/IFileSystemOpenDialog.h
  ${SE_ROOT_DIR}/common/windows/base_dlg.h
  ${SE_ROOT_DIR}/common/windows/bitmap_scale.h
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.h
  FileSystemOpenDlg.h
  resource.h
  StdAfx.h
)

target_include_directories(filesystemopendialog PRIVATE
  ${SE_ROOT_DIR}/utils/common
  ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo
  ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo/out
)
target_link_libraries(filesystemopendialog PRIVATE
  ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo/out/Release/jpeg-static.lib
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  set_source_files_properties(${SE_ROOT_DIR}/public/tier0/memoverride.cpp
    TARGET_DIRECTORY filesystemopendialog
    PROPERTIES COMPILE_DEFINITIONS NO_MEMOVERRIDE_NEW_DELETE
  )
endif()
