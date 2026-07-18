# Antigravity Customizer

一个面向 [Antigravity](https://antigravity.dev) 桌面客户端（Electron 架构）的开源无损定制插件包，实现极光毛玻璃主题、背景壁纸、界面汉化、透明度/模糊度记忆保存、快捷键缩放等功能，**一键安装，一键还原，不依赖任何 app.asar 版本**。

---

## ✨ 功能亮点

| 功能 | 说明 |
|---|---|
| 🌏 **全界面简体中文汉化** | 基于 `MutationObserver` 的动态汉化引擎，覆盖所有页面、动态文本、菜单栏 |
| 🖼️ **一键更换背景壁纸** | 外观设置中点击按钮，系统原生文件对话框选图，自动 Base64 内嵌，无需重启即时生效 |
| 🪟 **毛玻璃半透明主题** | 侧边栏、聊天区、面板全部升级为 `backdrop-filter` 磨砂玻璃效果，呈现极光氛围感 |
| 🎚️ **透明度 & 模糊度滑块记忆** | 拖动滑块松手即自动保存至 `custom.css`，重启后精准恢复，两滑块独立互不覆盖 |
| 🔍 **Ctrl + 鼠标滚轮缩放** | 劫持全局滚轮事件，0.5x ～ 3.0x 无级平滑缩放，随时精调字号 |
| 🔇 **代码层锁死自动更新** | 注释掉 `updater.js` 中的 `checkForUpdates()` 和 `setInterval`，彻底阻断静默后台更新 |
| ♻️ **自净化补丁引擎** | 每次安装前自动正则擦除历史注入，从原厂纯净包注入最新版，跨版本 100% 安全 |

---

## 📸 效果预览

**主界面（极光毛玻璃主题 + 简体中文汉化）**

![主界面效果](assets/screenshots/main-interface.jpg)

**设置 → 外观（透明度 / 模糊度滑块 + 壁纸选择）**

![设置面板效果](assets/screenshots/settings-panel.png)

---

## 📋 系统要求

- **操作系统**：Windows 10 / 11
- **依赖工具**（需提前安装）：
  - [Node.js](https://nodejs.org/) v18 或以上版本
  - 网络可访问 `npx`（用于自动调用 `asar` 工具）

---

## 🚀 安装方法

1. 前往 [Releases](https://github.com/uernamezzj/antigravity-skin/releases) 下载最新版本的 zip 包并解压
2. **关闭 Antigravity 客户端**
3. 双击运行 `install.bat`
4. 等待安装完成，客户端将自动重启
5. 打开 **设置 → 外观** 面板，即可看到透明度、模糊度滑块及壁纸选择按钮

> **安全提示**：`install.bat` 不会联网，不会修改注册表，所有变更均可通过 `uninstall.bat` 一键无痕还原。

---

## 🔄 卸载方法

双击运行 `uninstall.bat`，程序将自动：
- 从备份还原原厂 `app.asar`
- 删除 `custom.css` / `custom.js` 配置文件
- 重启客户端

---

## ⚠️ 常见问题与注意事项

### 问题 1：启动时弹出「sha512 checksum mismatch」报错
**原因**：Antigravity 自动更新模块在后台下载了新版安装包，但由于网络不稳定导致文件损坏，哈希校验失败。此外，即使更新成功，也会用官方包覆盖掉我们的定制 asar。

**解决方法（手动禁用更新）**：

将以下文件**重命名**（加个 `.bak` 后缀即可）：
```
%LOCALAPPDATA%\Programs\antigravity\resources\app-update.yml
→ 改为：
%LOCALAPPDATA%\Programs\antigravity\resources\app-update.yml.bak
```
> 路径说明：打开文件管理器，在地址栏粘贴 `%LOCALAPPDATA%\Programs\antigravity\resources\` 并回车即可找到该文件。重命名后，更新模块将因找不到配置文件而优雅放弃检测，不会再报错。

若希望恢复更新能力，将文件名改回去即可。

---

### 问题 2：安装后界面全白 / 闪退
**原因**：通常发生在客户端大版本升级后直接跑旧版 install.bat 的情况——官方升级更换了底层 API，导致与我们注入的代码冲突。

**解决方法**：
1. 先运行 `uninstall.bat` 彻底还原
2. 再重新运行最新版的 `install.bat`（补丁引擎会自动从你本机当前版本的 asar 提取并注入，天然免疫版本冲突）

---

### 问题 3：透明度 / 模糊度拖动后重启未恢复
**解决方法**：确认 `install.bat` 运行成功后重试。如果仍有问题，请打开开发者工具（`F12`）→ Console，拖动滑块后查看是否有红色报错。

---

### 问题 4：客户端更新后定制失效
**解决方法**：重新运行 `install.bat` 即可。补丁引擎会自动从新版本的 asar 备份中提取并重新注入最新代码。

---

## 🗂️ 仓库目录结构

```text
antigravity-skin/
├── config/
│   ├── custom.css        # 毛玻璃主题样式（含壁纸、透明度变量、UI 净化）
│   └── custom.js         # 汉化引擎 + 外观设置面板注入 + 滑块事件绑定
├── install.bat           # 一键无损补丁安装脚本（Base64 内嵌补丁，无外部依赖）
├── uninstall.bat         # 一键无痕还原脚本
└── README.md             # 本文件
```

---

## 🛠️ 技术架构

本项目采用**"本地原生解包无损 Patcher"**方案，彻底摒弃了直接分发 20MB `app.asar` 的传统覆盖思路：

```
install.bat 运行时：
  1. 备份本机原厂 app.asar → app.asar.bak
  2. 用 npx asar 解包 app.asar.bak 到临时目录
  3. 运行内嵌的 patch_local.js（Base64 解码还原）：
     - 自净化：正则擦除所有历史注入痕迹
     - 注入 preload.js：contextBridge 暴露 antigravitySkin 接口 + <script> 标签注入 custom.js 至 Renderer 主世界
     - 注入 ipcHandlers.js：注册 custom-skin:read / save-properties / select-image 等 IPC 通道
     - 注入 updater.js：注释掉 checkForUpdates() 和 setInterval 自动检查
  4. 重新打包为 app.asar 并覆盖安装目录
  5. 自动重启客户端
```

**分发包大小**：仅 `~30KB`（对比传统方案的 20MB+，压缩约 1000 倍）

---

## 📁 本地开发路径（开发者参考）

| 路径 | 说明 |
|---|---|
| `D:\Projects\AI\Antigravity\` | GitHub 仓库源目录 |
| `%LOCALAPPDATA%\Programs\antigravity\resources\app.asar` | 客户端核心包 |
| `%LOCALAPPDATA%\Programs\antigravity\resources\app.asar.bak` | 原厂备份（安装后自动生成） |
| `%LOCALAPPDATA%\Programs\antigravity\resources\app-update.yml` | 自动更新配置（手动重命名可禁用更新） |
| `%USERPROFILE%\.gemini\config\custom.css` | 外部主题样式（热插拔，修改即时生效） |
| `%USERPROFILE%\.gemini\config\custom.js` | 外部汉化与交互脚本（热插拔） |

---

## 📄 License

MIT License — 欢迎 Fork、二次开发与贡献 PR。
