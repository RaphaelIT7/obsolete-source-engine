# Converted from vstdlib/coroutine_osx.vpc (VPC). Platforms: mac.

se_add_static_library(coroutine_osx )

target_sources(coroutine_osx PRIVATE
  coroutine.cpp
)

target_compile_definitions(coroutine_osx PRIVATE
  VSTDLIB_DLL_EXPORT
)
target_compile_options(coroutine_osx PRIVATE
  -fno-stack-protector
)
