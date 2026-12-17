# Converted from mdllib/mdllib.vpc (VPC). Platforms: win.

se_add_shared_library(mdllib OUTPUT WIN bin/${SE_PLATSUBDIR}/mdllib.dll)

target_sources(mdllib PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  mdllib.cpp
  mdllib_stripinfo.cpp
  mdllib_stripmodel.cpp
  mdllib_utils.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  mdllib_common.h
  mdllib_stripinfo.h
  mdllib_utils.h
  ${SE_ROOT_DIR}/public/mdllib/mdllib.h
)

target_link_libraries(mdllib PRIVATE
  tier0
  tier1
  vstdlib
)
