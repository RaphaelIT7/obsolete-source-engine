# Converted from materialsystem/shaderlib/shaderlib.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(shaderlib )

target_sources(shaderlib PRIVATE
  BaseShader.cpp
  ShaderDLL.cpp
  shaderlib_cvar.cpp
  ${SE_ROOT_DIR}/materialsystem/IShaderSystem.h
  shaderDLL_Global.h
  shaderlib_cvar.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/icvar.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterial.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystem.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialsystemhardwareconfig.h
  ${SE_ROOT_DIR}/public/materialsystem/imaterialvar.h
  ${SE_ROOT_DIR}/public/materialsystem/imesh.h
  ${SE_ROOT_DIR}/public/materialsystem/IShader.h
  ${SE_ROOT_DIR}/public/materialsystem/ishaderapi.h
  ${SE_ROOT_DIR}/public/materialsystem/itexture.h
  ${SE_ROOT_DIR}/public/materialsystem/materialsystem_config.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/mathlib/vmatrix.h
  ${SE_ROOT_DIR}/public/mathlib/vplane.h
  ${SE_ROOT_DIR}/public/shaderlib/BaseShader.h
  ${SE_ROOT_DIR}/public/shaderlib/cshader.h
  ${SE_ROOT_DIR}/public/shaderlib/ShaderDLL.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/memdbgoff.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (SE_OS_WIN)
  target_sources(shaderlib PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(shaderlib PRIVATE
  FAST_MATERIALVAR_ACCESS
)
target_include_directories(shaderlib PRIVATE
  ${SE_ROOT_DIR}/materialsystem
)

if (SE_OS_MACOS)
  target_compile_options(shaderlib PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(shaderlib PRIVATE
    fopen=dont_use_fopen
  )
endif()
