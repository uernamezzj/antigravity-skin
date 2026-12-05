@echo off
chcp 936 >nul
title Antigravity 定制与汉化增强包一键安装程序
cd /d "%~dp0"

echo ====================================================
echo   Antigravity 极光毛玻璃主题与全量汉化包 一键安装程序
echo ====================================================
echo.

set "TARGET_DIR=%LOCALAPPDATA%\Programs\antigravity\resources"
set "CONFIG_DIR=%USERPROFILE%\.gemini\config"
set "TEMP_DIR=%TEMP%\antigravity_patch_%RANDOM%"

echo 目标程序目录: %TARGET_DIR%
echo 用户配置目录: %CONFIG_DIR%
echo.

:: 1. 检查运行环境
if not exist "%TARGET_DIR%\app.asar" (
    echo [错误] 未检测到 Antigravity 客户端！
    echo 请确认 Antigravity 是否安装在默认路径:
    echo %LOCALAPPDATA%\Programs\antigravity
    echo.
    pause
    exit /b 1
)

where node >nul 2>&1
if errorlevel 1 (
    echo [错误] 未检测到 Node.js 环境！
    echo 本安装程序需要 Node.js [含 npx/asar] 来执行无损注入与重打包。
    echo 请先前往 https://nodejs.org 安装 Node.js 后再次运行本程序。
    echo.
    pause
    exit /b 1
)

if not exist "%~dp0patch.js" (
    echo [错误] 未找到 patch.js，请解压完整项目后再次运行。
    pause
    exit /b 1
)

:: 2. 终止运行中的 Antigravity 实例
echo 正在检测并关闭正在运行的 Antigravity 进程...
taskkill /f /t /im Antigravity.exe >nul 2>&1
taskkill /f /t /im antigravity.exe >nul 2>&1
ping 127.0.0.1 -n 4 >nul

:: 3. 清理待安装的官方静默更新缓存，防止重启被强制覆盖
if exist "%LOCALAPPDATA%\antigravity-updater\pending" (
    echo 正在清理已下载的官方静默更新包...
    del /f /q "%LOCALAPPDATA%\antigravity-updater\pending\*" >nul 2>&1
)

:: 4. 部署用户自定义配置文件 (热插拔)
if not exist "%CONFIG_DIR%" mkdir "%CONFIG_DIR%"
echo 正在部署最新主题样式与全量汉化脚本至配置目录...
if not exist "%CONFIG_DIR%\custom.css" copy /y "config\custom.css" "%CONFIG_DIR%\custom.css" >nul
if exist "config\custom.js"  copy /y "config\custom.js"  "%CONFIG_DIR%\custom.js" >nul

:: 5. 安全备份原厂 app.asar
if not exist "%TARGET_DIR%\app.asar.bak" (
    echo 正在创建原厂 app.asar 初始备份...
    copy /y "%TARGET_DIR%\app.asar" "%TARGET_DIR%\app.asar.bak" >nul
)

if not exist "%TARGET_DIR%\app.asar.bak.unpacked" (
    if exist "%TARGET_DIR%\app.asar.unpacked" (
        echo 正在创建 app.asar.unpacked 模块备份...
        mkdir "%TARGET_DIR%\app.asar.bak.unpacked" >nul 2>&1
        xcopy /e /y "%TARGET_DIR%\app.asar.unpacked" "%TARGET_DIR%\app.asar.bak.unpacked" >nul
    )
)

:: 6. 准备临时解包工作区
if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
mkdir "%TEMP_DIR%"
mkdir "%TEMP_DIR%\app_extracted"

echo 正在解包原生核心组件 (asar extract)...
call npx --yes asar extract "%TARGET_DIR%\app.asar.bak" "%TEMP_DIR%\app_extracted"
if errorlevel 1 (
    echo [错误] 解包 app.asar 失败！请检查系统权限或 Node.js 环境。
    if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
    pause
    exit /b 1
)

echo 正在执行核心注入...
node "%~dp0patch.js" "%TEMP_DIR%\app_extracted" "%CONFIG_DIR%\custom.css"
if errorlevel 1 (
    echo [错误] 补丁注入脚本执行失败！
    if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
    pause
    exit /b 1
)

echo 正在重新打包并安装核心 (asar pack --unpack **/chrome-devtools-mcp/**)...
call npx --yes asar pack "%TEMP_DIR%\app_extracted" "%TARGET_DIR%\app.asar" --unpack **/chrome-devtools-mcp/**
if errorlevel 1 (
    echo [错误] 重新打包 app.asar 失败！可能程序正在运行或文件被占用。
    if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
    pause
    exit /b 1
)

echo 正在清理临时安装文件...
if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1

echo.
echo ====================================================
echo   恭喜！Antigravity 定制与全量汉化包安装成功！
echo   - 极光毛玻璃主题与背景壁纸已激活
echo   - 582 项全量中文汉化已生效
echo   - Ctrl + 滚轮缩放与滑块记忆已启用
echo   - 如需还原，随时双击运行 uninstall.bat 即可一键恢复原厂
echo ====================================================
echo.
echo 正在为您重新启动 Antigravity 客户端...
start "" "%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe"
ping 127.0.0.1 -n 4 >nul
