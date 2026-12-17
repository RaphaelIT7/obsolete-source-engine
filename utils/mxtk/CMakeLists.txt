# Converted from utils/mxtk/mxtoolkitwin32.vpc (VPC). Platforms: win.

se_add_static_library(mxtoolkitwin32 )

target_sources(mxtoolkitwin32 PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.cpp
  mx.cpp
  mxbmp.cpp
  mxbutton.cpp
  mxcheckbox.cpp
  mxchoice.cpp
  mxchoosecolor.cpp
  mxfiledialog.cpp
  mxglwindow.cpp
  mxgroupbox.cpp
  mxlabel.cpp
  mxlineedit.cpp
  mxlistbox.cpp
  mxlistview.cpp
  mxmatsyswindow.cpp
  mxmenu.cpp
  mxmenubar.cpp
  mxmessagebox.cpp
  mxpath.cpp
  mxpcx.cpp
  mxpopupmenu.cpp
  mxprogressbar.cpp
  mxradiobutton.cpp
  mxscrollbar.cpp
  mxslider.cpp
  mxstring.cpp
  mxtab.cpp
  mxtga.cpp
  mxtooltip.cpp
  mxtreeview.cpp
  mxwidget.cpp
  mxwindow.cpp
  stdafx.cpp
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.h
  ${SE_ROOT_DIR}/public/mxtk/gl.h
  ${SE_ROOT_DIR}/public/mxtk/mx.h
  ${SE_ROOT_DIR}/public/mxtk/mxbmp.h
  ${SE_ROOT_DIR}/public/mxtk/mxbutton.h
  ${SE_ROOT_DIR}/public/mxtk/mxcheckbox.h
  ${SE_ROOT_DIR}/public/mxtk/mxchoice.h
  ${SE_ROOT_DIR}/public/mxtk/mxchoosecolor.h
  ${SE_ROOT_DIR}/public/mxtk/mxevent.h
  ${SE_ROOT_DIR}/public/mxtk/mxfiledialog.h
  ${SE_ROOT_DIR}/public/mxtk/mxglwindow.h
  ${SE_ROOT_DIR}/public/mxtk/mxgroupbox.h
  ${SE_ROOT_DIR}/public/mxtk/mximage.h
  ${SE_ROOT_DIR}/public/mxtk/mxinit.h
  ${SE_ROOT_DIR}/public/mxtk/mxlabel.h
  ${SE_ROOT_DIR}/public/mxtk/mxlineedit.h
  ${SE_ROOT_DIR}/public/mxtk/mxlinkedlist.h
  ${SE_ROOT_DIR}/public/mxtk/mxlistbox.h
  ${SE_ROOT_DIR}/public/mxtk/mxlistview.h
  ${SE_ROOT_DIR}/public/mxtk/mxmatsyswindow.h
  ${SE_ROOT_DIR}/public/mxtk/mxmenu.h
  ${SE_ROOT_DIR}/public/mxtk/mxmenubar.h
  ${SE_ROOT_DIR}/public/mxtk/mxmessagebox.h
  ${SE_ROOT_DIR}/public/mxtk/mxpath.h
  ${SE_ROOT_DIR}/public/mxtk/mxpcx.h
  ${SE_ROOT_DIR}/public/mxtk/mxpopupmenu.h
  ${SE_ROOT_DIR}/public/mxtk/mxprogressbar.h
  ${SE_ROOT_DIR}/public/mxtk/mxradiobutton.h
  ${SE_ROOT_DIR}/public/mxtk/mxscrollbar.h
  ${SE_ROOT_DIR}/public/mxtk/mxslider.h
  ${SE_ROOT_DIR}/public/mxtk/mxstring.h
  ${SE_ROOT_DIR}/public/mxtk/mxtab.h
  ${SE_ROOT_DIR}/public/mxtk/mxtga.h
  ${SE_ROOT_DIR}/public/mxtk/mxtogglebutton.h
  ${SE_ROOT_DIR}/public/mxtk/mxtooltip.h
  ${SE_ROOT_DIR}/public/mxtk/mxtreeview.h
  ${SE_ROOT_DIR}/public/mxtk/mxwidget.h
  ${SE_ROOT_DIR}/public/mxtk/mxwindow.h
)

se_target_precompile_header(mxtoolkitwin32 stdafx.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  TARGET_DIRECTORY mxtoolkitwin32
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
