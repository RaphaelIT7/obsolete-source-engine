# Converted from dmxloader/dmxloader.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(dmxloader )

target_sources(dmxloader PRIVATE
  dmxattribute.cpp
  dmxelement.cpp
  dmxloader.cpp
  dmxloadertext.cpp
  dmxserializationdictionary.cpp
  dmxserializationdictionary.h
  ${SE_ROOT_DIR}/public/dmxloader/dmxattribute.h
  ${SE_ROOT_DIR}/public/dmxloader/dmxelement.h
  ${SE_ROOT_DIR}/public/dmxloader/dmxloader.h
)

if (SE_OS_WIN)
  target_sources(dmxloader PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(dmxloader PRIVATE
  DMXLOADER_LIB
)

if (SE_OS_MACOS)
  target_compile_options(dmxloader PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
