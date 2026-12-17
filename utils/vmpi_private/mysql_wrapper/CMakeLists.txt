# Converted from utils/vmpi_private/mysql_wrapper/mysql_wrapper.vpc (VPC). Platforms: win.

se_add_shared_library(mysql_wrapper OUTPUT WIN bin/${SE_PLATSUBDIR}/mysql_wrapper.dll)

target_sources(mysql_wrapper PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  mysql_wrapper.cpp
  StdAfx.cpp
  ${SE_ROOT_DIR}/utils/vmpi/imysqlwrapper.h
  StdAfx.h
)

target_compile_definitions(mysql_wrapper PRIVATE
  MYSQL_WRAPPER_EXPORTS
)
target_include_directories(mysql_wrapper PRIVATE
  ${SE_ROOT_DIR}/utils/vmpi_private
  ${SE_ROOT_DIR}/utils/vmpi_private/mysql/include
  ${SE_ROOT_DIR}/utils/vmpi
)
target_link_libraries(mysql_wrapper PRIVATE
  ${SE_ROOT_DIR}/utils/vmpi_private/mysql/lib/opt/libmySQL.lib
  tier0
  tier1
  vstdlib
  ${SE_ROOT_DIR}/utils/vmpi_private/mysql/lib/opt/zlib.lib
)
