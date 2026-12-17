# Converted from appframework/appframework.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(appframework )

target_sources(appframework PRIVATE
  AppSystemGroup.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/appframework/AppFramework.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystemGroup.h
  ${SE_ROOT_DIR}/public/appframework/ilaunchermgr.h
  ${SE_ROOT_DIR}/public/appframework/tier2app.h
  ${SE_ROOT_DIR}/public/appframework/tier3app.h
  ${SE_ROOT_DIR}/public/appframework/VguiMatSysApp.h
)

if (SE_OS_MACOS)
  target_sources(appframework PRIVATE
    glmrendererinfo_osx.mm
  )
endif()

if (SE_OS_POSIX)
  target_sources(appframework PRIVATE
    posixapp.cpp
    sdlmgr.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(appframework PRIVATE
    VguiMatSysApp.cpp
    WinApp.cpp
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(appframework PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(appframework PRIVATE
    "-framework Carbon"
    "-framework OpenGL"
    "-framework Quartz"
    "-framework Cocoa"
    "-framework IOKit"
  )
endif()
