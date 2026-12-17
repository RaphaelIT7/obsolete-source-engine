# Converted from launcher_main/launcher_main.vpc (VPC). Platforms: win, linux.

se_add_executable(launcher_main WIN32 OUTPUT WIN hl2_win64.exe LINUX hl2_linux)

target_sources(launcher_main PRIVATE
  ${SE_ROOT_DIR}/common/scoped_dll.h
  ${SE_ROOT_DIR}/common/windows/scoped_process_error_mode.h
)

if (SE_OS_LINUX)
  target_sources(launcher_main PRIVATE
    main_posix.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(launcher_main PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
    main_win.cpp
  )
endif()

target_compile_definitions(launcher_main PRIVATE
  BINK_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)

if (SE_OS_LINUX)
  target_compile_definitions(launcher_main PRIVATE
    EXENAME=hl2_linux
    GL_GLEXT_PROTOTYPES
    DX_TO_GL_ABSTRACTION
    USE_SDL
  )
  target_include_directories(launcher_main PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL
  )
  target_link_libraries(launcher_main PRIVATE
    -L../thirdparty/gperftools-2.0/.libs
    -ltcmalloc_minimal
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(launcher_main PRIVATE
    EXENAME=hl2_win64
    AVI_VIDEO
    WMV_VIDEO
  )
  target_link_libraries(launcher_main PRIVATE
    User32
  )
endif()

if (SE_OS_WIN)
  target_link_options(launcher_main PRIVATE /NXCOMPAT)
endif()
