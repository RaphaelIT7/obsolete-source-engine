# Converted from vgui2/src/vgui_dll.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vgui_dll OUTPUT WIN bin/${SE_PLATSUBDIR}/vgui2.dll LINUX bin/vgui264.so MAC bin/vgui2.dylib)

target_sources(vgui_dll PRIVATE
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/UnicodeFileHelpers.cpp
  Bitmap.cpp
  Border.cpp
  fileimage.cpp
  ImageBorder.cpp
  InputWin32.cpp
  keyrepeat.cpp
  LocalizedStringTable.cpp
  MemoryBitmap.cpp
  MessageListener.cpp
  ScalableImageBorder.cpp
  Scheme.cpp
  vgui.cpp
  vgui_internal.cpp
  vgui_key_translation.cpp
  VPanel.cpp
  VPanelWrapper.cpp
  ${SE_ROOT_DIR}/common/SteamBootStrapper.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/FontAmalgam.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/FontManager.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/Win32Font.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/Color.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlpriorityqueue.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/UnicodeFileHelpers.h
  ${SE_ROOT_DIR}/public/vgui/Cursor.h
  ${SE_ROOT_DIR}/public/vgui/IBorder.h
  ${SE_ROOT_DIR}/public/vgui/IClientPanel.h
  ${SE_ROOT_DIR}/public/vgui/IHTML.h
  ${SE_ROOT_DIR}/public/vgui/IImage.h
  ${SE_ROOT_DIR}/public/vgui/IInput.h
  ${SE_ROOT_DIR}/public/vgui/ILocalize.h
  ${SE_ROOT_DIR}/public/vgui/IPanel.h
  ${SE_ROOT_DIR}/public/vgui/IScheme.h
  ${SE_ROOT_DIR}/public/vgui/ISurface.h
  ${SE_ROOT_DIR}/public/vgui/ISystem.h
  ${SE_ROOT_DIR}/public/vgui/IVGui.h
  ${SE_ROOT_DIR}/public/vgui/IVguiMatInfo.h
  ${SE_ROOT_DIR}/public/vgui/IVguiMatInfoVar.h
  ${SE_ROOT_DIR}/public/vgui/KeyCode.h
  ${SE_ROOT_DIR}/public/vgui/keyrepeat.h
  ${SE_ROOT_DIR}/public/vgui/VGUI.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  bitmap.h
  fileimage.h
  ImageBorder.h
  IMessageListener.h
  Memorybitmap.h
  ScalableImageBorder.h
  VGUI_Border.h
  vgui_internal.h
  vgui_key_translation.h
  VPanel.h
)

if (SE_OS_POSIX)
  target_sources(vgui_dll PRIVATE
    system_posix.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(vgui_dll PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    Surface.cpp
    System.cpp
  )
endif()

target_compile_definitions(vgui_dll PRIVATE
  DONT_PROTECT_FILEIO_FUNCTIONS
)
target_include_directories(vgui_dll PRIVATE
  ${SE_ROOT_DIR}/vgui2/include
)
target_link_libraries(vgui_dll PRIVATE
  tier1
  tier2
  tier3
  vgui_surfacelib
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vgui_dll PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vgui_dll PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vgui_dll PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(vgui_dll PRIVATE
    -Wl,--wrap=freopen
    -Wl,--wrap=fopen
    -Wl,--wrap=fopen64
    -Wl,--wrap=open
    -Wl,--wrap=open64
    -Wl,--wrap=creat
    -Wl,--wrap=access
    -Wl,--wrap=stat
    -Wl,--wrap=lstat
    -Wl,--wrap=scandir
    -Wl,--wrap=opendir
    -Wl,--wrap=__xstat
    -Wl,--wrap=__lxstat
    -Wl,--wrap=__xstat64
    -Wl,--wrap=__lxstat64
    -Wl,--wrap=chmod
    -Wl,--wrap=chown
    -Wl,--wrap=lchown
    -Wl,--wrap=symlink
    -Wl,--wrap=link
    -Wl,--wrap=mknod
    -Wl,--wrap=mount
    -Wl,--wrap=unlink
    -Wl,--wrap=mkfifo
    -Wl,--wrap=rename
    -Wl,--wrap=utime
    -Wl,--wrap=utimes
    -Wl,--wrap=realpath
    -Wl,--wrap=mkdir
    -Wl,--wrap=rmdir
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(vgui_dll PRIVATE
    breakpad
    coroutine_osx
    "-framework Carbon"
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(vgui_dll PRIVATE
    ${SE_ROOT_DIR}/thirdparty
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(vgui_dll PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/out/Release/SDL3.a
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(vgui_dll PRIVATE
    Gdi32
    Imm32
    Ole32
    Shell32
    Shlwapi
    WinMM
    User32
  )
endif()
