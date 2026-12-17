# Converted from vgui2/vgui_surfacelib/vgui_surfacelib.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(vgui_surfacelib )

target_sources(vgui_surfacelib PRIVATE
  BitmapFont.cpp
  FontAmalgam.cpp
  FontEffects.cpp
  FontManager.cpp
  ${SE_ROOT_DIR}/common/vgui_surfacelib/BitmapFont.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/FontAmalgam.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/FontManager.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/osxfont.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/vguifont.h
  ${SE_ROOT_DIR}/common/vgui_surfacelib/Win32Font.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  FontEffects.h
)

if (SE_OS_LINUX)
  target_sources(vgui_surfacelib PRIVATE
    linuxfont.cpp
  )
endif()

if (SE_OS_MACOS)
  target_sources(vgui_surfacelib PRIVATE
    osxfont.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(vgui_surfacelib PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
    Win32Font.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(vgui_surfacelib PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
