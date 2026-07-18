@echo off
title Antigravity Customizer Uninstaller
echo ====================================================
echo   Antigravity Customizer - One-click Uninstaller
echo ====================================================

set "TARGET_DIR=%LOCALAPPDATA%\Programs\antigravity\resources"
set "CONFIG_DIR=%USERPROFILE%\.gemini\config"

echo Terminating running Antigravity instances...
taskkill /f /im Antigravity.exe >nul 2>&1
timeout /t 2 /nobreak >nul

:: Restore original app.asar
if exist "%TARGET_DIR%\app.asar.bak" (
    echo Restoring original app.asar from backup...
    copy /y "%TARGET_DIR%\app.asar.bak" "%TARGET_DIR%\app.asar"
    del "%TARGET_DIR%\app.asar.bak"
) else (
    echo [WARNING] Backup app.asar.bak not found, skipped.
)

:: Clean configs
echo Cleaning up custom files...
if exist "%CONFIG_DIR%\custom.css" del "%CONFIG_DIR%\custom.css"
if exist "%CONFIG_DIR%\custom.js" del "%CONFIG_DIR%\custom.js"
if exist "%TARGET_DIR%\apply_skin_patch.bat" del "%TARGET_DIR%\apply_skin_patch.bat"

echo Relaunching Antigravity...
start "" "%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe"

echo ====================================================
echo   Uninstallation completed. Client reset to factory.
echo ====================================================
pause
