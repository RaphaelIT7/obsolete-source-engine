# Converted from utils/scratchpad3dviewer/scratchpad3dviewer.vpc (VPC). Platforms: win.

se_add_executable(scratchpad3dviewer WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/scratchpad3dviewer.exe)

target_sources(scratchpad3dviewer PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/scratchpad3d.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  d3dapp.cpp
  scratchpad3dviewer.cpp
  stdafx.cpp
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/iscratchpad3d.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/scratchpad3d.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  d3dapp.h
  resource.h
  stdafx.h
)

target_compile_definitions(scratchpad3dviewer PRIVATE
  EXENAME=scratchpad3dviewer
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
  NO_MATHLIB_FTOL
)
target_include_directories(scratchpad3dviewer PRIVATE
  ${SE_ROOT_DIR}/dx9sdk/include
)
target_link_libraries(scratchpad3dviewer PRIVATE
  odbc32
  odbccp32
  mathlib
  tier0
  tier1
  vstdlib
)
# not in the repo, VPC cant link these either
target_link_options(scratchpad3dviewer PRIVATE
  ${SE_ROOT_DIR}/dx9sdk/lib/dxerr8.lib
  ${SE_ROOT_DIR}/dx9sdk/lib/d3d8.lib
  ${SE_ROOT_DIR}/dx9sdk/lib/d3dx.lib
)

if (SE_OS_WIN)
  target_link_options(scratchpad3dviewer PRIVATE /NXCOMPAT)
endif()
