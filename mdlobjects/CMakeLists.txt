# Converted from mdlobjects/mdlobjects.vpc (VPC). Platforms: win.

se_add_static_library(mdlobjects )

target_sources(mdlobjects PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  dmeblankbodypart.cpp
  dmebodygroup.cpp
  dmebodygrouplist.cpp
  dmebodypart.cpp
  dmeboneflexdriver.cpp
  dmebonemask.cpp
  dmebonemasklist.cpp
  dmeboneweight.cpp
  dmecollisionmodel.cpp
  dmehitbox.cpp
  dmehitboxset.cpp
  dmelod.cpp
  dmelodlist.cpp
  dmemdllist.cpp
  dmesequence.cpp
  dmesequencelist.cpp
  ${SE_ROOT_DIR}/public/mdlobjects/dmeblankbodypart.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmebodygroup.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmebodygrouplist.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmebodypart.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmeboneflexdriver.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmebonemask.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmebonemasklist.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmeboneweight.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmecollisionmodel.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmehitbox.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmehitboxset.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmelod.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmelodlist.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmemdllist.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmesequence.h
  ${SE_ROOT_DIR}/public/mdlobjects/dmesequencelist.h
  ${SE_ROOT_DIR}/public/mdlobjects/mdlobjects.h
)

target_compile_definitions(mdlobjects PRIVATE
  MDLOBJECTS_LIB
)
