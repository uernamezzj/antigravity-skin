@echo off
chcp 936 >nul
title Antigravity 定制与汉化包一键还原卸载程序
cd /d "%~dp0"

echo ====================================================
echo   Antigravity 定制与汉化包 一键还原原厂程序
echo ====================================================
echo.

set "TARGET_DIR=%LOCALAPPDATA%\Programs\antigravity\resources"
set "CONFIG_DIR=%USERPROFILE%\.gemini\config"

echo 正在检测并关闭正在运行的 Antigravity 进程...
taskkill /f /t /im Antigravity.exe >nul 2>&1
taskkill /f /t /im antigravity.exe >nul 2>&1
ping 127.0.0.1 -n 4 >nul

:: 1. 还原原生核心 app.asar
if exist "%TARGET_DIR%\app.asar.bak" (
    echo 正在从原厂备份还原 app.asar...
    copy /y "%TARGET_DIR%\app.asar.bak" "%TARGET_DIR%\app.asar" >nul
    del "%TARGET_DIR%\app.asar.bak" >nul 2>&1
    echo 原厂核心文件还原成功！
) else (
    echo [提示] 未发现 app.asar.bak 备份文件，可能已是原厂状态。
)

:: 2. 还原 unpacked 模块
if exist "%TARGET_DIR%\app.asar.bak.unpacked" (
    echo 正在从原厂备份还原 app.asar.unpacked...
    if exist "%TARGET_DIR%\app.asar.unpacked" rd /s /q "%TARGET_DIR%\app.asar.unpacked" >nul 2>&1
    move "%TARGET_DIR%\app.asar.bak.unpacked" "%TARGET_DIR%\app.asar.unpacked" >nul 2>&1
)

:: 3. 清理定制配置文件
echo 正在清理外部注入配置...
if exist "%CONFIG_DIR%\custom.css" del "%CONFIG_DIR%\custom.css" >nul 2>&1
if exist "%CONFIG_DIR%\custom.js"  del "%CONFIG_DIR%\custom.js"  >nul 2>&1
if exist "%TARGET_DIR%\apply_skin_patch.bat" del "%TARGET_DIR%\apply_skin_patch.bat" >nul 2>&1

echo.
echo ====================================================
echo   卸载还原已完成！Antigravity 客户端已恢复至官方原厂纯净状态。
echo ====================================================
echo.
echo 正在为您重新启动 Antigravity 客户端...
start "" "%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe"
ping 127.0.0.1 -n 4 >nul
