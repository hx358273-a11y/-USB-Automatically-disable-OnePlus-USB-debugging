#!/system/bin/sh
ui_print "****************************************"
ui_print "   OPPO/一加以及vivo/iqoo开机自动关闭 USB 调试 (KSU 模组)   "
ui_print "****************************************"
ui_print "- 正在设定脚本权限..."
set_perm_recursive "$MODPATH" 0 0 0755 0755
ui_print "- 安装完成，重启手机后生效！"
