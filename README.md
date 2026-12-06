<div align="center">

# Auto Disable USB Debugging (KernelSU / Magisk Module)

[![English](https://shields.io)](#english)
[![繁體中文](https://shields.io)](#繁體中文)
[![简体中文](https://shields.io)](#简体中文)

</div>

---

<a id="english"></a>
## 🇬🇧 English

### 📖 Overview
This KernelSU (and Magisk compatible) module automatically disables **USB Debugging (ADB)**, **Wireless Debugging**, and **Developer Options** upon system boot. It is specifically designed to resolve the issue on **OnePlus** (and related devices) where USB debugging automatically turns back on after unlocking the Bootloader (BL), preventing banking apps or games from detecting debugging status.

### ✨ Key Features
1. **Boot-Complete Detection**: Waits until the system is fully booted (`sys.boot_completed=1`) plus an extra 5-second delay to ensure vendor boot/charging scripts have finished executing.
2. **Global Settings Reset**: Automatically turns off `adb_enabled`, `adb_wifi_enabled`, and `development_settings_enabled`.
3. **USB Config & State Cleanup**: Strips `adb` flags from persistent USB properties (`persist.sys.usb.config`) and current USB states (`sys.usb.state`, such as `charging,adb`), preserving normal `mtp` or `none` states.
4. **Brand-Specific Property Hiding**:
   * **OnePlus / OPPO / Realme**: Resets `persist.sys.adb.engineermode` to `0` and `persist.sys.usbAdbEn` to `false`.
   * **vivo / iQOO**: Resets `persist.sys.adb.enable`, `persist.vivo.usb.adb`, and `persist.vivo.adb.enable` to `0`.
5. **Daemon Termination**: Stops the background `adbd` daemon process completely.

### 📱 Supported Devices & Frameworks
* **Supported Brands**: OnePlus, OPPO, Realme, vivo, iQOO (and general Android devices).
* **Root Frameworks**: KernelSU (Recommended), Magisk, APatch.

### 🚀 Installation
1. Download the module `.zip` file from the [Releases](../../releases) page.
2. Open **KernelSU** (or Magisk) Manager -> **Modules** -> **Install from storage**.
3. Select the downloaded `.zip` file and wait for the installation to complete.
4. **Reboot** your device for the changes to take effect.

> **⚠️ Note**: If you need to use ADB later, you will have to temporarily disable this module in your Root Manager and reboot, or manually re-enable Developer Options and USB Debugging after booting.

---

<a id="繁體中文"></a>
## 🇹🇼 繁體中文

[⬆️ 返回頂部 (Back to Top)](#english)

### 📖 模組簡介
這是一個基於 KernelSU（亦相容 Magisk）的系統模組，用於在手機開機完成後**自動關閉 USB 偵錯（調試）、無線偵錯與開發人員選項**。主要解決 **OnePlus（一加）** 等機型在解鎖 Bootloader（BL）後，系統會自動重新開啟 USB 偵錯，進而導致銀行 App 或遊戲環境偵測異常的問題。

### ✨ 核心功能
1. **智慧開機等待**：偵測系統完全啟動（`sys.boot_completed=1`）後額外延遲 5 秒，確保廠商自帶的開機腳本與充電服務已執行完畢，避免設定被系統覆蓋。
2. **關閉全域開發者設定**：自動將系統全域設定中的 `adb_enabled`、`adb_wifi_enabled` 與 `development_settings_enabled` 設為關閉（`0`）。
3. **清除持久化與當前 USB 狀態**：自動過濾並移除 `persist.sys.usb.config` 與當前系統狀態 `sys.usb.state`（例如充電時顯示 `charging,adb`）中的 `adb` 標記，僅保留正常的 `mtp` 或 `none` 狀態。
4. **品牌專屬隱藏與關閉規則**：
   * **一加 (OnePlus) / OPPO / 真我 (Realme)**：關閉工程模式 ADB（`persist.sys.adb.engineermode 0`）與 USB ADB 啟用狀態（`persist.sys.usbAdbEn false`）。
   * **vivo / iQOO**：關閉專屬 ADB 屬性（`persist.sys.adb.enable`、`persist.vivo.usb.adb`、`persist.vivo.adb.enable` 皆設為 `0`）。
5. **停止背景服務**：徹底停止背景運行的 `adbd` 守護進程。

### 📱 支援機型與環境
* **支援品牌**：OnePlus（一加）、OPPO、Realme（真我）、vivo、iQOO（其餘 Android 機型亦支援通用關閉邏輯）。
* **Root 環境**：KernelSU（推薦）、Magisk、APatch。

### 🚀 安裝步驟
1. 前往本專案的 [發布頁面 (Releases)](../../releases) 下載最新的模組 `.zip` 壓縮檔。
2. 開啟 **KernelSU**（或 Magisk）管理器 -> 切換至「**模組**」分頁 -> 點擊「**從本地安裝**」。
3. 選擇剛下載的 `.zip` 檔案，等待腳本自動設定權限並顯示安裝完成。
4. **重新啟動手機**即可生效。

> **⚠️ 注意事項**：安裝並啟用此模組後，每次開機都會自動關閉開發人員選項與 USB 偵錯。若日後需要使用電腦進行 ADB 除錯，請在開機後手動重新開啟，或暫時於管理器中停用此模組。

---

<a id="简体中文"></a>
## 🇨🇳 简体中文

[⬆️ 返回顶部 (Back to Top)](#english)

### 📖 模块简介
这是一个基于 KernelSU（同样兼容 Magisk）的系统模块，用于在手机开机完成后**自动关闭 USB 调试、无线调试与开发者选项**。主要解决 **OnePlus（一加）** 等机型在解锁 Bootloader（BL）后，系统会自动重新开启 USB 调试，从而导致银行类 App 或游戏环境检测异常的问题。

### ✨ 核心功能
1. **智能开机等待**：检测系统完全启动（`sys.boot_completed=1`）后额外延迟 5 秒，确保厂商自带的开机脚本与充电服务已执行完毕，防止设置被系统覆盖。
2. **关闭全局开发者设置**：自动将系统全局设置中的 `adb_enabled`、`adb_wifi_enabled` 与 `development_settings_enabled` 设为关闭（`0`）。
3. **抹除持久化与当前 USB 状态**：自动过滤并移除 `persist.sys.usb.config` 与当前系统状态 `sys.usb.state`（例如充电时显示 `charging,adb`）中的 `adb` 标记，仅保留正常的 `mtp` 或 `none` 状态。
4. **品牌专属隐藏与关闭规则**：
   * **一加 (OnePlus) / OPPO / 真我 (Realme)**：关闭工程模式 ADB（`persist.sys.adb.engineermode 0`）与 USB ADB 启用状态（`persist.sys.usbAdbEn false`）。
   * **vivo / iQOO**：关闭专属 ADB 属性（`persist.sys.adb.enable`、`persist.vivo.usb.adb`、`persist.vivo.adb.enable` 均设为 `0`）。
5. **停止后台进程**：彻底停止后台运行的 `adbd` 守护进程。

### 📱 支持机型与环境
* **支持品牌**：OnePlus（一加）、OPPO、Realme（真我）、vivo、iQOO（其他 Android 机型亦支持通用关闭逻辑）。
* **Root 环境**：KernelSU（推荐）、Magisk、APatch。

### 🚀 安装步骤
1. 前往本项目的 [发布页面 (Releases)](../../releases) 下载最新的模块 `.zip` 压缩包。
2. 打开 **KernelSU**（或 Magisk）管理器 -> 切换至“**模块**”选项卡 -> 点击“**从本地安装**”。
3. 选择刚下载的 `.zip` 文件，等待脚本自动设置权限并提示安装完成。
4. **重启手机**后即可生效。

> **⚠️ 注意事项**：安装并启用此模块后，每次开机都会自动关闭开发者选项与 USB 调试。若日后需要使用电脑进行 ADB 调试，请在开机后手动重新开启，或暂时在管理器中停用此模块。
