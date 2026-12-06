#!/system/bin/sh
# 等待系統完全啟動
while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 2
done

# 額外延遲 5 秒，確保系統服務（如廠商開機腳本或充電服務）已執行完畢
sleep 5

# 1. 關閉全域系統設定中的 USB 調試、無線調試與開發者選項
settings put global adb_enabled 0
settings put global adb_wifi_enabled 0
settings put global development_settings_enabled 0

# 2. 重置持久化的 USB 屬性（移除 adb，僅保留 mtp 或 none）
CURRENT_USB=$(getprop persist.sys.usb.config)
case "$CURRENT_USB" in
    *adb*)
        NEW_USB=$(echo "$CURRENT_USB" | sed -e 's/,adb//g' -e 's/adb,//g' -e 's/^adb$/none/g')
        resetprop -p persist.sys.usb.config "$NEW_USB"
        ;;
esac

# 3. 抹除當前系統狀態中夾帶的 adb 標記（針對充電時顯示 charging,adb 的情況）
USB_STATE=$(getprop sys.usb.state)
case "$USB_STATE" in
    *adb*)
        NEW_STATE=$(echo "$USB_STATE" | sed -e 's/,adb//g' -e 's/adb,//g' -e 's/^adb$/none/g')
        resetprop sys.usb.state "$NEW_STATE"
        ;;
esac

# 4. 自動偵測設備品牌並執行專屬隱藏/關閉規則
BRAND=$(getprop ro.product.brand | tr 'A-Z' 'a-z')
MANUFACTURER=$(getprop ro.product.manufacturer | tr 'A-Z' 'a-z')

case "$BRAND $MANUFACTURER" in
    *oneplus*|*oppo*|*realme*)
        # 一加 / OPPO / 真我 專屬屬性關閉
        resetprop -p persist.sys.adb.engineermode 0
        resetprop -p persist.sys.usbAdbEn false
        ;;
    *vivo*|*iqoo*)
        # vivo / iQOO 專屬屬性關閉
        resetprop -p persist.sys.adb.enable 0
        resetprop -p persist.vivo.usb.adb 0
        resetprop -p persist.vivo.adb.enable 0
        ;;
esac

# 5. 停止背景 adbd 守護進程
stop adbd
