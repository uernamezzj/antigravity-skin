# Antigravity Customizer (极光定制与全量汉化包)

一个面向 [Antigravity](https://antigravity.dev) 桌面客户端（Electron 架构）的开源无损定制增强包。实现全景极光毛玻璃主题、原生背景壁纸、全量简体中文汉化（580+ 词条深度覆盖）、透明度/模糊度独立滑块记忆、Ctrl+滚轮无级缩放等功能。**一键安装，一键还原，不依赖任何特定 app.asar 版本**。

---

## ✨ 核心特性

| 功能 | 说明 |
|---|---|
| 🌏 **全界面深度简体中文汉化** | 基于 `MutationObserver` 动态汉化引擎，内置 **582 项核心词条**，深度覆盖 2.30+ 全新权限系统（全局权限、权限预设、工具授权、规划审查、语音模式）与 84 项快捷键操作 |
| 🖼️ **原生更换自定义背景壁纸** | 外观设置中直接弹出系统原生文件对话框选图，自动 Base64 内嵌保存至 `custom.css`，无需重启即时生效 |
| 🪟 **全景毛玻璃半透明主题** | 彻底穿透 2.30+ 重构的 `.agy-shell`、`.agy-inset-shell` 与 `.browser-hole-opaque` 遮罩层，侧边栏、聊天区、设置面板全升级为 `backdrop-filter` 磨砂玻璃效果 |
| 🎚️ **透明度 & 模糊度滑块记忆** | 拖动滑块松手即自动持久化保存至 `custom.css`，重启客户端精准还原，两滑块独立互不干扰 |
| 🔍 **Ctrl + 鼠标滚轮缩放** | 全局监听滚轮事件，0.5x ～ 3.0x 无级平滑缩放界面字号与比例 |
| 🔇 **底层阻断后台静默更新** | 自动在 `updater.js` 中禁用 `checkForUpdates()` 与后台定时器，防止官方静默升级覆盖定制 |
| ♻️ **原生自净化补丁引擎** | 每次安装前自动正则擦除历史注入代码，从原厂纯净备份直接注入，跨版本升级 100% 安全 |

---

## 📸 效果预览

**主界面（极光毛玻璃主题 + 简体中文汉化）**

![主界面效果](assets/screenshots/main-interface.jpg)

**设置 → 外观（透明度 / 模糊度滑块 + 壁纸选择）**

![设置面板效果](assets/screenshots/settings-panel.png)

---

## 📋 系统要求

- **操作系统**：Windows 10 / Windows 11
- **环境依赖**（需提前安装）：
  - [Node.js](https://nodejs.org/) v18 或以上版本（需支持 `npx`）

---

## 🚀 极速一键安装

1. 克隆或下载本项目至本地任意目录
2. **关闭 Antigravity 客户端**
3. 双击运行 **`install.bat`**
4. 程序将自动备份原厂文件、执行自净化无损注入并重新打包
5. 安装完成后客户端将自动启动，即刻享受全量汉化与毛玻璃壁纸！

> **安全提示**：`install.bat` 严格遵循 GBK 编码与 CRLF 换行规范，全程本地运行，不修改任何系统注册表。所有变更均可通过 `uninstall.bat` 一键无痕还原。

---

## 🔄 一键还原原厂

如果想彻底恢复官方原版：
- 双击运行 **`uninstall.bat`**
- 脚本将自动从 `.bak` 备份恢复最初的官方 `app.asar`，并清理外部配置文件。

---

## 🗂️ 仓库目录结构

```text
antigravity-skin/
├── config/
│   ├── custom.css        # 毛玻璃主题样式（含壁纸、透明度变量、UI 穿透净化）
│   └── custom.js         # 汉化引擎 (582+ 词条) + 外观设置面板注入 + 滑块事件绑定
├── install.bat           # 一键无损补丁安装脚本（ANSI/GBK + CRLF，带自净化与广播修复）
├── patch.js              # 注入皮肤与汉化所需的 IPC，并迁移旧的外观配置
├── uninstall.bat         # 一键无痕还原原厂脚本
├── .gitignore            # Git 忽略配置
└── README.md             # 项目完整说明文档
```

---

## 🛠️ 技术实现原理

本项目采用**"本地原生解包无损 Patcher"**方案，彻底摒弃了直接分发 20MB+ 预编译 `app.asar` 的传统覆盖做法：

```text
install.bat 运行时：
  1. 安全检测 Antigravity 运行状态并终止
  2. 备份本机原厂 app.asar → app.asar.bak
  3. 用 npx asar 解包 app.asar.bak 到系统临时目录 %TEMP%
  4. 运行本地核心补丁脚本：
     - 自净化：正则擦除一切历史注入标记，保证幂等性
     - 注入 preload.js：向 Renderer 主世界暴露 antigravitySkin，注入 <script> 与 <style> 标签，绑定 Ctrl+滚轮缩放
     - 注入 ipcHandlers.js：注册读取/保存壁纸与透明度的 IPC 通道，并使用 webContents.getAllWebContents() 向所有活动视图广播热更新
     - 注入 updater.js：关闭 checkForUpdates()，阻断静默后台下载覆盖
  5. 重新打包为 app.asar 并带上 --unpack **/chrome-devtools-mcp/** 保护原生依赖
  6. 自动重新拉起客户端
```

---

## 📄 开源许可

[MIT License](LICENSE) — 欢迎 Fork、提交 PR 与 Star 支持！
