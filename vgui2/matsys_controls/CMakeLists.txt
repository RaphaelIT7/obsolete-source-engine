# Converted from vgui2/matsys_controls/matsys_controls.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(matsys_controls )

target_sources(matsys_controls PRIVATE
  assetpicker.cpp
  baseassetpicker.cpp
  colorpickerpanel.cpp
  curveeditorpanel.cpp
  gamefiletreeview.cpp
  manipulator.cpp
  matsyscontrols.cpp
  mdlpanel.cpp
  mdlpicker.cpp
  mdlsequencepicker.cpp
  picker.cpp
  potterywheelpanel.cpp
  proceduraltexturepanel.cpp
  QCGenerator.cpp
  sequencepicker.cpp
  tgapreviewpanel.cpp
  vmtpanel.cpp
  vmtpicker.cpp
  vmtpreviewpanel.cpp
  vtfpicker.cpp
  vtfpreviewpanel.cpp
  ${SE_ROOT_DIR}/public/matsys_controls/assetpicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/baseassetpicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/colorpickerpanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/gamefiletreeview.h
  ${SE_ROOT_DIR}/public/matsys_controls/manipulator.h
  ${SE_ROOT_DIR}/public/matsys_controls/matsyscontrols.h
  ${SE_ROOT_DIR}/public/matsys_controls/mdlpanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/mdlpicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/mdlsequencepicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/picker.h
  ${SE_ROOT_DIR}/public/matsys_controls/potterywheelpanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/proceduraltexturepanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/QCGenerator.h
  ${SE_ROOT_DIR}/public/matsys_controls/sequencepicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/tgapreviewpanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/vmtpanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/vmtpicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/vmtpreviewpanel.h
  ${SE_ROOT_DIR}/public/matsys_controls/vtfpicker.h
  ${SE_ROOT_DIR}/public/matsys_controls/vtfpreviewpanel.h
)

if (SE_OS_WIN)
  target_sources(matsys_controls PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(matsys_controls PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(matsys_controls PRIVATE
    bitmap
  )
endif()
