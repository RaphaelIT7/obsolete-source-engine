# Converted from utils/glview/glview.vpc (VPC). Platforms: win.

se_add_executable(glview WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/glview.exe)

target_sources(glview PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/physdll.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  glview.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/filesystem_init.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  glos.h
)

target_compile_definitions(glview PRIVATE
  EXENAME=glview
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  PROTECTED_THINGS_DISABLE
)
target_link_libraries(glview PRIVATE
  glu32
  opengl32
  user32
  gdi32
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(glview PRIVATE /NXCOMPAT)
endif()
