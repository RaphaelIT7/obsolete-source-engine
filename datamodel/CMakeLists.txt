# Converted from datamodel/datamodel.vpc (VPC). Platforms: win.

se_add_static_library(datamodel )

target_sources(datamodel PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  clipboardmanager.cpp
  datamodel.cpp
  dependencygraph.cpp
  dmattribute.cpp
  dmelement.cpp
  dmelementdictionary.cpp
  dmelementfactoryhelper.cpp
  DmElementFramework.cpp
  dmserializerbinary.cpp
  dmserializerkeyvalues.cpp
  dmserializerkeyvalues2.cpp
  undomanager.cpp
  clipboardmanager.h
  datamodel.h
  dependencygraph.h
  dmattributeinternal.h
  dmelementdictionary.h
  DmElementFramework.h
  dmserializerbinary.h
  dmserializerkeyvalues.h
  dmserializerkeyvalues2.h
  undomanager.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/datamodel/attributeflags.h
  ${SE_ROOT_DIR}/public/datamodel/dmattributetypes.h
  ${SE_ROOT_DIR}/public/datamodel/dmattributevar.h
  ${SE_ROOT_DIR}/public/datamodel/dmehandle.h
  ${SE_ROOT_DIR}/public/datamodel/dmelement.h
  ${SE_ROOT_DIR}/public/datamodel/dmelementfactoryhelper.h
  ${SE_ROOT_DIR}/public/datamodel/dmelementhandle.h
  ${SE_ROOT_DIR}/public/datamodel/idatamodel.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
)

target_compile_definitions(datamodel PRIVATE
  DATAMODEL_LIB
)
