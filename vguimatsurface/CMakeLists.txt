# Converted from vguimatsurface/vguimatsurface.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vguimatsurface OUTPUT WIN bin/${SE_PLATSUBDIR}/vguimatsurface.dll LINUX bin/vguimatsurface64.so MAC bin/vguimatsurface.dylib)

target_sources(vguimatsurface PRIVATE
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  ${SE_ROOT_DIR}/vgui2/src/vgui_key_translation.cpp
  Clip2D.cpp
  Cursor.cpp
  FontTextureCache.cpp
  Input.cpp
  MatSystemSurface.cpp
  TextureDictionary.cpp
  ${SE_ROOT_DIR}/common/vgui_surfacelib/FontAmalgam.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/FontManager.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/Win32Font.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterial.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialvar.h
  ${SE_ROOT_DIR}/public/materialsystem/imesh.h
  ${SE_ROOT_DIR}/public/materialsystem/itexture.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/pixelwriter.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier1/characterset.h
  ${SE_ROOT_DIR}/public/tier1/checksum_crc.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/VGuiMatSurface/IMatSystemSurface.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/vtf/vtf.h
  ${SE_ROOT_DIR}/vgui2/src/vgui_key_translation.h
  Clip2D.h
  Cursor.h
  FontTextureCache.h
  Input.h
  MatSystemSurface.h
  memorybitmap.h
  TextureDictionary.h
  vguimatsurface.h
)

if (SE_OS_WIN)
  target_sources(vguimatsurface PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    memorybitmap.cpp
  )
endif()

target_compile_definitions(vguimatsurface PRIVATE
  BENCHMARK
  VGUIMATSURFACE_DLL_EXPORT
  GAMEUI_EXPORTS
  DONT_PROTECT_FILEIO_FUNCTIONS
  PROTECTED_THINGS_ENABLE
)
target_link_libraries(vguimatsurface PRIVATE
  vgui_surfacelib
  bitmap
  mathlib
  tier1
  tier2
  tier3
  vgui_controls
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vguimatsurface PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vguimatsurface PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vguimatsurface PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
    fontconfig
    freetype
  )
  target_link_options(vguimatsurface PRIVATE
    -L/usr/lib/i386-linux-gnu
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(vguimatsurface PRIVATE
    breakpad
    coroutine_osx
    "-framework Carbon"
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(vguimatsurface PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(vguimatsurface PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/out/Release/SDL3.a
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(vguimatsurface PRIVATE
    fopen=dont_use_fopen
  )
  target_link_libraries(vguimatsurface PRIVATE
    Gdi32
    Shell32
    User32
  )
endif()
