# Converted from dedicated_main/dedicated_main.vpc (VPC). Platforms: win, linux.

se_add_executable(dedicated_main WIN32 OUTPUT WIN srcds_win64.exe LINUX srcds_linux)

target_sources(dedicated_main PRIVATE
  ${SE_ROOT_DIR}/common/scoped_dll.h
  ${SE_ROOT_DIR}/common/windows/scoped_process_error_mode.h
)

if (SE_OS_LINUX)
  target_sources(dedicated_main PRIVATE
    main_posix.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(dedicated_main PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
    main_win.cpp
  )
endif()

target_compile_definitions(dedicated_main PRIVATE
  BINK_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)

if (SE_OS_LINUX)
  target_compile_definitions(dedicated_main PRIVATE
    EXENAME=srcds_linux
    GL_GLEXT_PROTOTYPES
    DX_TO_GL_ABSTRACTION
    USE_SDL
  )
  target_include_directories(dedicated_main PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL
  )
  target_link_libraries(dedicated_main PRIVATE
    -L../thirdparty/gperftools-2.0/.libs
    -ltcmalloc_minimal
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(dedicated_main PRIVATE
    EXENAME=srcds_win64
    AVI_VIDEO
    WMV_VIDEO
  )
  target_link_libraries(dedicated_main PRIVATE
    delayimp
    User32
  )
endif()

if (SE_OS_WIN)
  target_link_options(dedicated_main PRIVATE /NXCOMPAT /DELAYLOAD:User32.dll)
  target_link_libraries(dedicated_main PRIVATE delayimp)
endif()
