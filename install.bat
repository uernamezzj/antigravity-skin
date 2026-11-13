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
if exist "config\custom.css" copy /y "config\custom.css" "%CONFIG_DIR%\custom.css" >nul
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

echo 正在生成本地注入补丁...
echo -----BEGIN CERTIFICATE----- > "%TEMP_DIR%\patch.b64"
echo Y29uc3QgZnMgPSByZXF1aXJlKCdmcycpOwpjb25zdCBwYXRoID0gcmVxdWlyZSgn>> "%TEMP_DIR%\patch.b64"
echo cGF0aCcpOwoKY29uc3QgZXh0cmFjdGVkRGlyID0gcGF0aC5qb2luKHByb2Nlc3Mu>> "%TEMP_DIR%\patch.b64"
echo Y3dkKCksICdhcHBfZXh0cmFjdGVkJyk7CmNvbnN0IHByZWxvYWRQYXRoID0gcGF0>> "%TEMP_DIR%\patch.b64"
echo aC5qb2luKGV4dHJhY3RlZERpciwgJ2Rpc3QnLCAncHJlbG9hZC5qcycpOwpjb25z>> "%TEMP_DIR%\patch.b64"
echo dCBpcGNQYXRoID0gcGF0aC5qb2luKGV4dHJhY3RlZERpciwgJ2Rpc3QnLCAnaXBj>> "%TEMP_DIR%\patch.b64"
echo SGFuZGxlcnMuanMnKTsKY29uc3QgdXBkYXRlclBhdGggPSBwYXRoLmpvaW4oZXh0>> "%TEMP_DIR%\patch.b64"
echo cmFjdGVkRGlyLCAnZGlzdCcsICd1cGRhdGVyLmpzJyk7CgppZiAoIWZzLmV4aXN0>> "%TEMP_DIR%\patch.b64"
echo c1N5bmMocHJlbG9hZFBhdGgpIHx8ICFmcy5leGlzdHNTeW5jKGlwY1BhdGgpKSB7>> "%TEMP_DIR%\patch.b64"
echo CiAgICBjb25zb2xlLmVycm9yKCdbRVJST1JdIEV4dHJhY3RlZCBzb3VyY2UgZmls>> "%TEMP_DIR%\patch.b64"
echo ZXMgbm90IGZvdW5kIScpOwogICAgcHJvY2Vzcy5leGl0KDEpOwp9CgovLyA9PT09>> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLy8gMS4gcHJl>> "%TEMP_DIR%\patch.b64"
echo bG9hZC5qcyAtIFNlbGYtUHVyZ2UgKyBDU1AgQnlwYXNzICsgU2NyaXB0IFRhZyBJ>> "%TEMP_DIR%\patch.b64"
echo bmplY3Rpb24KLy8gPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09>> "%TEMP_DIR%\patch.b64"
echo PT09PT09CmNvbnNvbGUubG9nKCdBcHBseWluZyBwYXRjaGVzIHRvIHByZWxvYWQu>> "%TEMP_DIR%\patch.b64"
echo anMuLi4nKTsKbGV0IHByZWxvYWRDb250ZW50ID0gZnMucmVhZEZpbGVTeW5jKHBy>> "%TEMP_DIR%\patch.b64"
echo ZWxvYWRQYXRoLCAndXRmLTgnKTsKCnByZWxvYWRDb250ZW50ID0gcHJlbG9hZENv>> "%TEMP_DIR%\patch.b64"
echo bnRlbnQKICAgIC5yZXBsYWNlKC9ccypcL1wvIC0tLSBDdXN0b20gU2tpbiBjb250>> "%TEMP_DIR%\patch.b64"
echo ZXh0QnJpZGdlIEV4cG9zdXJlIC0tLVtcc1xTXSokLywgJycpCiAgICAucmVwbGFj>> "%TEMP_DIR%\patch.b64"
echo ZSgvXHMqXC9cLyAtLS0gQ3VzdG9tIEphdmFTY3JpcHQgRHluYW1pYyBMb2FkZXIg>> "%TEMP_DIR%\patch.b64"
echo LS0tW1xzXFNdKiQvLCAnJyk7Cgpjb25zdCBvbGREdXBsaWNhdGVkQnJpZGdlID0g>> "%TEMP_DIR%\patch.b64"
echo YHNlbGVjdEJnSW1hZ2U6ICgpID0+IGVsZWN0cm9uXzEuaXBjUmVuZGVyZXIuaW52>> "%TEMP_DIR%\patch.b64"
echo b2tlKCdjdXN0b20tc2tpbjpzZWxlY3QtaW1hZ2UnKSxcbiAgICAgICAgc2F2ZVBy>> "%TEMP_DIR%\patch.b64"
echo b3BlcnRpZXM6IChvcGFjaXR5LCBibHVyLCBsYW5nKSA9PiBlbGVjdHJvbl8xLmlw>> "%TEMP_DIR%\patch.b64"
echo Y1JlbmRlcmVyLmludm9rZSgnY3VzdG9tLXNraW46c2F2ZS1wcm9wZXJ0aWVzJywg>> "%TEMP_DIR%\patch.b64"
echo b3BhY2l0eSwgYmx1ciwgbGFuZylgOwppZiAocHJlbG9hZENvbnRlbnQuaW5jbHVk>> "%TEMP_DIR%\patch.b64"
echo ZXMob2xkRHVwbGljYXRlZEJyaWRnZSkpIHsKICAgIHByZWxvYWRDb250ZW50ID0g>> "%TEMP_DIR%\patch.b64"
echo cHJlbG9hZENvbnRlbnQucmVwbGFjZShvbGREdXBsaWNhdGVkQnJpZGdlLCBgc2Vs>> "%TEMP_DIR%\patch.b64"
echo ZWN0QmdJbWFnZTogKCkgPT4gZWxlY3Ryb25fMS5pcGNSZW5kZXJlci5pbnZva2Uo>> "%TEMP_DIR%\patch.b64"
echo J2N1c3RvbS1za2luOnNlbGVjdC1pbWFnZScpYCk7Cn0KCmNvbnN0IGN1c3RvbUxv>> "%TEMP_DIR%\patch.b64"
echo YWRlckNvZGUgPSBgCi8vIC0tLSBDdXN0b20gU2tpbiBjb250ZXh0QnJpZGdlIEV4>> "%TEMP_DIR%\patch.b64"
echo cG9zdXJlIC0tLQp0cnkgewogICAgZWxlY3Ryb25fMS5jb250ZXh0QnJpZGdlLmV4>> "%TEMP_DIR%\patch.b64"
echo cG9zZUluTWFpbldvcmxkKCdhbnRpZ3Jhdml0eVNraW4nLCB7CiAgICAgICAgc2Vs>> "%TEMP_DIR%\patch.b64"
echo ZWN0QmdJbWFnZTogKCkgPT4gZWxlY3Ryb25fMS5pcGNSZW5kZXJlci5pbnZva2Uo>> "%TEMP_DIR%\patch.b64"
echo J2N1c3RvbS1za2luOnNlbGVjdC1pbWFnZScpLAogICAgICAgIHNhdmVQcm9wZXJ0>> "%TEMP_DIR%\patch.b64"
echo aWVzOiAob3BhY2l0eSwgYmx1ciwgbGFuZykgPT4gZWxlY3Ryb25fMS5pcGNSZW5k>> "%TEMP_DIR%\patch.b64"
echo ZXJlci5pbnZva2UoJ2N1c3RvbS1za2luOnNhdmUtcHJvcGVydGllcycsIG9wYWNp>> "%TEMP_DIR%\patch.b64"
echo dHksIGJsdXIsIGxhbmcpCiAgICB9KTsKICAgIGNvbnNvbGUubG9nKCdbQW50R3Jh>> "%TEMP_DIR%\patch.b64"
echo dl0gYW50aWdyYXZpdHlTa2luIGJyaWRnZSBleHBvc2VkLicpOwp9IGNhdGNoIChl>> "%TEMP_DIR%\patch.b64"
echo KSB7CiAgICBjb25zb2xlLmVycm9yKCdbQW50R3Jhdl0gRmFpbGVkIHRvIGV4cG9z>> "%TEMP_DIR%\patch.b64"
echo ZSBhbnRpZ3Jhdml0eVNraW4gYnJpZGdlOicsIGUpOwp9CgovLyAtLS0gQ3VzdG9t>> "%TEMP_DIR%\patch.b64"
echo IEphdmFTY3JpcHQgRHluYW1pYyBMb2FkZXIgKENTUCBCeXBhc3MgdmlhIHdlYkZy>> "%TEMP_DIR%\patch.b64"
echo YW1lLmV4ZWN1dGVKYXZhU2NyaXB0KSAtLS0KdHJ5IHsKICAgIGVsZWN0cm9uXzEu>> "%TEMP_DIR%\patch.b64"
echo aXBjUmVuZGVyZXIuaW52b2tlKCdjdXN0b20tc2tpbjpyZWFkLWpzJykKICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAudGhlbigoanNDb250ZW50KSA9PiB7CiAgICAgICAgICAgIGlmIChqc0NvbnRl>> "%TEMP_DIR%\patch.b64"
echo bnQpIHsKICAgICAgICAgICAgICAgIGNvbnN0IGluamVjdFNjcmlwdCA9ICgpID0+>> "%TEMP_DIR%\patch.b64"
echo IHsKICAgICAgICAgICAgICAgICAgICBsZXQgZXhlY3V0ZWQgPSBmYWxzZTsKICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICB0cnkgewogICAgICAgICAgICAgICAgICAgICAgICBp>> "%TEMP_DIR%\patch.b64"
echo ZiAoZWxlY3Ryb25fMS53ZWJGcmFtZSAmJiBlbGVjdHJvbl8xLndlYkZyYW1lLmV4>> "%TEMP_DIR%\patch.b64"
echo ZWN1dGVKYXZhU2NyaXB0KSB7CiAgICAgICAgICAgICAgICAgICAgICAgICAgICBl>> "%TEMP_DIR%\patch.b64"
echo bGVjdHJvbl8xLndlYkZyYW1lLmV4ZWN1dGVKYXZhU2NyaXB0KGpzQ29udGVudCku>> "%TEMP_DIR%\patch.b64"
echo dGhlbigoKSA9PiB7CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29u>> "%TEMP_DIR%\patch.b64"
echo c29sZS5sb2coJ1tBbnRHcmF2XSBJbmplY3RlZCBjdXN0b20uanMgdmlhIHdlYkZy>> "%TEMP_DIR%\patch.b64"
echo YW1lLmV4ZWN1dGVKYXZhU2NyaXB0LicpOwogICAgICAgICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgfSkuY2F0Y2goKCkgPT4ge30pOwogICAgICAgICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgZXhlY3V0ZWQgPSB0cnVlOwogICAgICAgICAgICAgICAgICAgICAgICB9>> "%TEMP_DIR%\patch.b64"
echo CiAgICAgICAgICAgICAgICAgICAgfSBjYXRjaCAoZXJyKSB7fQogICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgIGlmICghZXhlY3V0ZWQpIHsKICAgICAgICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgdHJ5IHsKICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnN0IHNjcmlw>> "%TEMP_DIR%\patch.b64"
echo dEVsID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgnc2NyaXB0Jyk7CiAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICBzY3JpcHRFbC50ZXh0Q29udGVudCA9IGpzQ29u>> "%TEMP_DIR%\patch.b64"
echo dGVudDsKICAgICAgICAgICAgICAgICAgICAgICAgICAgIChkb2N1bWVudC5oZWFk>> "%TEMP_DIR%\patch.b64"
echo IHx8IGRvY3VtZW50LmRvY3VtZW50RWxlbWVudCkuYXBwZW5kQ2hpbGQoc2NyaXB0>> "%TEMP_DIR%\patch.b64"
echo RWwpOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgY29uc29sZS5sb2coJ1tB>> "%TEMP_DIR%\patch.b64"
echo bnRHcmF2XSBJbmplY3RlZCBjdXN0b20uanMgaW50byBET00gdmlhIDxzY3JpcHQ+>> "%TEMP_DIR%\patch.b64"
echo IHRhZy4nKTsKICAgICAgICAgICAgICAgICAgICAgICAgfSBjYXRjaCAoZSkge30K>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICB9CiAgICAgICAgICAgICAgICB9OwogICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgaWYgKGRvY3VtZW50LmhlYWQgfHwgZG9jdW1lbnQuZG9jdW1lbnRF>> "%TEMP_DIR%\patch.b64"
echo bGVtZW50KSB7CiAgICAgICAgICAgICAgICAgICAgaW5qZWN0U2NyaXB0KCk7CiAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICB9IGVsc2UgewogICAgICAgICAgICAgICAgICAgIGRvY3Vt>> "%TEMP_DIR%\patch.b64"
echo ZW50LmFkZEV2ZW50TGlzdGVuZXIoJ0RPTUNvbnRlbnRMb2FkZWQnLCBpbmplY3RT>> "%TEMP_DIR%\patch.b64"
echo Y3JpcHQsIHsgb25jZTogdHJ1ZSB9KTsKICAgICAgICAgICAgICAgIH0KICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgfQogICAgICAgIH0pCiAgICAgICAgLmNhdGNoKGVyciA9PiB7CiAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgIGNvbnNvbGUuZXJyb3IoJ1tBbnRHcmF2XSBGYWlsZWQgdG8gbG9hZCBj>> "%TEMP_DIR%\patch.b64"
echo dXN0b20uanM6JywgZXJyKTsKICAgICAgICB9KTsKfSBjYXRjaCAoZSkgewogICAg>> "%TEMP_DIR%\patch.b64"
echo Y29uc29sZS5lcnJvcignW0FudEdyYXZdIEVycm9yIGluIGN1c3RvbS5qcyBsb2Fk>> "%TEMP_DIR%\patch.b64"
echo ZXI6JywgZSk7Cn0KCi8vIC0tLSBDdHJsICsgV2hlZWwgWm9vbSBIYW5kbGVyIC0t>> "%TEMP_DIR%\patch.b64"
echo LQp0cnkgewogICAgd2luZG93LmFkZEV2ZW50TGlzdGVuZXIoJ3doZWVsJywgKGUp>> "%TEMP_DIR%\patch.b64"
echo ID0+IHsKICAgICAgICBpZiAoZS5jdHJsS2V5KSB7CiAgICAgICAgICAgIGUucHJl>> "%TEMP_DIR%\patch.b64"
echo dmVudERlZmF1bHQoKTsKICAgICAgICAgICAgY29uc3QgeiA9IGVsZWN0cm9uXzEu>> "%TEMP_DIR%\patch.b64"
echo d2ViRnJhbWUuZ2V0Wm9vbUZhY3RvcigpOwogICAgICAgICAgICBlbGVjdHJvbl8x>> "%TEMP_DIR%\patch.b64"
echo LndlYkZyYW1lLnNldFpvb21GYWN0b3IoZS5kZWx0YVkgPCAwID8gTWF0aC5taW4o>> "%TEMP_DIR%\patch.b64"
echo eiArIDAuMSwgMy4wKSA6IE1hdGgubWF4KHogLSAwLjEsIDAuNSkpOwogICAgICAg>> "%TEMP_DIR%\patch.b64"
echo IH0KICAgIH0sIHsgcGFzc2l2ZTogZmFsc2UgfSk7Cn0gY2F0Y2ggKGUpIHt9Cgov>> "%TEMP_DIR%\patch.b64"
echo LyAtLS0gQ3VzdG9tIFNraW4gQ1NTIEluamVjdGlvbiAtLS0KdHJ5IHsKICAgIGNv>> "%TEMP_DIR%\patch.b64"
echo bnN0IHRyeUluamVjdFNraW4gPSAoY3NzKSA9PiB7CiAgICAgICAgaWYgKCFjc3Mp>> "%TEMP_DIR%\patch.b64"
echo IHJldHVybiBmYWxzZTsKICAgICAgICBjb25zdCB0YXJnZXQgPSBkb2N1bWVudC5o>> "%TEMP_DIR%\patch.b64"
echo ZWFkIHx8IGRvY3VtZW50LmRvY3VtZW50RWxlbWVudDsKICAgICAgICBpZiAoIXRh>> "%TEMP_DIR%\patch.b64"
echo cmdldCkgcmV0dXJuIGZhbHNlOwogICAgICAgIGxldCBlbCA9IGRvY3VtZW50Lmdl>> "%TEMP_DIR%\patch.b64"
echo dEVsZW1lbnRCeUlkKCdhbnRpZ3Jhdml0eS1jdXN0b20tc2tpbicpOwogICAgICAg>> "%TEMP_DIR%\patch.b64"
echo IGlmIChlbCkgZWwucmVtb3ZlKCk7CiAgICAgICAgZWwgPSBkb2N1bWVudC5jcmVh>> "%TEMP_DIR%\patch.b64"
echo dGVFbGVtZW50KCdzdHlsZScpOwogICAgICAgIGVsLmlkID0gJ2FudGlncmF2aXR5>> "%TEMP_DIR%\patch.b64"
echo LWN1c3RvbS1za2luJzsKICAgICAgICBlbC50ZXh0Q29udGVudCA9IGNzczsKICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICB0YXJnZXQuYXBwZW5kQ2hpbGQoZWwpOwogICAgICAgIHJldHVybiB0cnVl>> "%TEMP_DIR%\patch.b64"
echo OwogICAgfTsKICAgIGVsZWN0cm9uXzEuaXBjUmVuZGVyZXIuaW52b2tlKCdjdXN0>> "%TEMP_DIR%\patch.b64"
echo b20tc2tpbjpyZWFkJykudGhlbigoY3NzKSA9PiB7CiAgICAgICAgaWYgKCFjc3Mp>> "%TEMP_DIR%\patch.b64"
echo IHJldHVybjsKICAgICAgICBpZiAoIXRyeUluamVjdFNraW4oY3NzKSkgewogICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICBjb25zdCBpZCA9IHNldEludGVydmFsKCgpID0+IHsgaWYgKHRyeUlu>> "%TEMP_DIR%\patch.b64"
echo amVjdFNraW4oY3NzKSkgY2xlYXJJbnRlcnZhbChpZCk7IH0sIDEwKTsKICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgc2V0VGltZW91dCgoKSA9PiBjbGVhckludGVydmFsKGlkKSwgMTAwMDAp>> "%TEMP_DIR%\patch.b64"
echo OwogICAgICAgIH0KICAgIH0pOwogICAgZWxlY3Ryb25fMS5pcGNSZW5kZXJlci5v>> "%TEMP_DIR%\patch.b64"
echo bignY3VzdG9tLXNraW46dXBkYXRlZCcsIChfZSwgY3NzKSA9PiB7IHRyeUluamVj>> "%TEMP_DIR%\patch.b64"
echo dFNraW4oY3NzKTsgfSk7Cn0gY2F0Y2ggKGUpIHt9CmA7CgpwcmVsb2FkQ29udGVu>> "%TEMP_DIR%\patch.b64"
echo dCArPSAnXG4nICsgY3VzdG9tTG9hZGVyQ29kZTsKZnMud3JpdGVGaWxlU3luYyhw>> "%TEMP_DIR%\patch.b64"
echo cmVsb2FkUGF0aCwgcHJlbG9hZENvbnRlbnQsICd1dGYtOCcpOwpjb25zb2xlLmxv>> "%TEMP_DIR%\patch.b64"
echo ZygnW1NVQ0NFU1NdIHByZWxvYWQuanMgcGF0Y2hlZC4nKTsKCi8vID09PT09PT09>> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQovLyAyLiBpcGNIYW5k>> "%TEMP_DIR%\patch.b64"
echo bGVycy5qcyAtIFNlbGYtUHVyZ2UgKyBDdXN0b20gSVBDIEhhbmRsZXJzICsgd2Vi>> "%TEMP_DIR%\patch.b64"
echo Q29udGVudHMuZ2V0QWxsV2ViQ29udGVudHMgQnJvYWRjYXN0Ci8vID09PT09PT09>> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQpjb25zb2xlLmxvZygn>> "%TEMP_DIR%\patch.b64"
echo QXBwbHlpbmcgcGF0Y2hlcyB0byBpcGNIYW5kbGVycy5qcy4uLicpOwpsZXQgaXBj>> "%TEMP_DIR%\patch.b64"
echo Q29udGVudCA9IGZzLnJlYWRGaWxlU3luYyhpcGNQYXRoLCAndXRmLTgnKTsKCmlw>> "%TEMP_DIR%\patch.b64"
echo Y0NvbnRlbnQgPSBpcGNDb250ZW50LnJlcGxhY2UoL1xzKlwvXC8gQ3VzdG9tIEph>> "%TEMP_DIR%\patch.b64"
echo dmFTY3JpcHQgTG9hZGVyIElQQyBcJiBXYXRjaGVyW1xzXFNdKiQvLCAnXG59Jyk7>> "%TEMP_DIR%\patch.b64"
echo Cgpjb25zdCBjdXN0b21JcGNDb2RlID0gYAogICAgLy8gQ3VzdG9tIEphdmFTY3Jp>> "%TEMP_DIR%\patch.b64"
echo cHQgTG9hZGVyIElQQyAmIFdhdGNoZXIKICAgIGVsZWN0cm9uXzEuaXBjTWFpbi5o>> "%TEMP_DIR%\patch.b64"
echo YW5kbGUoJ2N1c3RvbS1za2luOnJlYWQtanMnLCBhc3luYyAoKSA9PiB7CiAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgY29uc3QgcGF0aCA9IHJlcXVpcmUoJ3BhdGgnKTsKICAgICAgICBjb25zdCBm>> "%TEMP_DIR%\patch.b64"
echo c04gPSByZXF1aXJlKCdmcycpOwogICAgICAgIGNvbnN0IHAgPSBwYXRoLmpvaW4o>> "%TEMP_DIR%\patch.b64"
echo cHJvY2Vzcy5lbnYuVVNFUlBST0ZJTEUgfHwgcHJvY2Vzcy5lbnYuSE9NRSB8fCAn>> "%TEMP_DIR%\patch.b64"
echo JywgJy5nZW1pbmknLCAnY29uZmlnJywgJ2N1c3RvbS5qcycpOwogICAgICAgIHRy>> "%TEMP_DIR%\patch.b64"
echo eSB7IGlmIChmc04uZXhpc3RzU3luYyhwKSkgcmV0dXJuIGZzTi5yZWFkRmlsZVN5>> "%TEMP_DIR%\patch.b64"
echo bmMocCwgJ3V0Zi04Jyk7IH0gY2F0Y2ggKGUpIHt9CiAgICAgICAgcmV0dXJuICcn>> "%TEMP_DIR%\patch.b64"
echo OwogICAgfSk7CgogICAgZWxlY3Ryb25fMS5pcGNNYWluLmhhbmRsZSgnY3VzdG9t>> "%TEMP_DIR%\patch.b64"
echo LXNraW46cmVhZCcsIGFzeW5jICgpID0+IHsKICAgICAgICBjb25zdCBwYXRoID0g>> "%TEMP_DIR%\patch.b64"
echo cmVxdWlyZSgncGF0aCcpOwogICAgICAgIGNvbnN0IGZzTiA9IHJlcXVpcmUoJ2Zz>> "%TEMP_DIR%\patch.b64"
echo Jyk7CiAgICAgICAgY29uc3QgcCA9IHBhdGguam9pbihwcm9jZXNzLmVudi5VU0VS>> "%TEMP_DIR%\patch.b64"
echo UFJPRklMRSB8fCBwcm9jZXNzLmVudi5IT01FIHx8ICcnLCAnLmdlbWluaScsICdj>> "%TEMP_DIR%\patch.b64"
echo b25maWcnLCAnY3VzdG9tLmNzcycpOwogICAgICAgIHRyeSB7IGlmIChmc04uZXhp>> "%TEMP_DIR%\patch.b64"
echo c3RzU3luYyhwKSkgcmV0dXJuIGZzTi5yZWFkRmlsZVN5bmMocCwgJ3V0Zi04Jyk7>> "%TEMP_DIR%\patch.b64"
echo IH0gY2F0Y2ggKGUpIHt9CiAgICAgICAgcmV0dXJuICcnOwogICAgfSk7CgogICAg>> "%TEMP_DIR%\patch.b64"
echo ZWxlY3Ryb25fMS5pcGNNYWluLmhhbmRsZSgnY3VzdG9tLXNraW46c2VsZWN0LWlt>> "%TEMP_DIR%\patch.b64"
echo YWdlJywgYXN5bmMgKCkgPT4gewogICAgICAgIGNvbnN0IHsgZGlhbG9nIH0gPSBy>> "%TEMP_DIR%\patch.b64"
echo ZXF1aXJlKCdlbGVjdHJvbicpOwogICAgICAgIGNvbnN0IGZzTiA9IHJlcXVpcmUo>> "%TEMP_DIR%\patch.b64"
echo J2ZzJyk7CiAgICAgICAgY29uc3QgcGF0aCA9IHJlcXVpcmUoJ3BhdGgnKTsKICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICBjb25zdCB3aW4gPSBlbGVjdHJvbl8xLkJyb3dzZXJXaW5kb3cuZ2V0Rm9j>> "%TEMP_DIR%\patch.b64"
echo dXNlZFdpbmRvdygpIHx8IGVsZWN0cm9uXzEuQnJvd3NlcldpbmRvdy5nZXRBbGxX>> "%TEMP_DIR%\patch.b64"
echo aW5kb3dzKClbMF07CiAgICAgICAgY29uc3QgcmVzID0gYXdhaXQgZGlhbG9nLnNo>> "%TEMP_DIR%\patch.b64"
echo b3dPcGVuRGlhbG9nKHdpbiwgewogICAgICAgICAgICB0aXRsZTogJ+mAieaLqeiD>> "%TEMP_DIR%\patch.b64"
echo jOaZr+Wjgee6uCcsCiAgICAgICAgICAgIGZpbHRlcnM6IFt7IG5hbWU6ICflm77n>> "%TEMP_DIR%\patch.b64"
echo iYfmlofku7YnLCBleHRlbnNpb25zOiBbJ2pwZycsICdqcGVnJywgJ3BuZycsICd3>> "%TEMP_DIR%\patch.b64"
echo ZWJwJywgJ2JtcCcsICdnaWYnXSB9XSwKICAgICAgICAgICAgcHJvcGVydGllczog>> "%TEMP_DIR%\patch.b64"
echo WydvcGVuRmlsZSddCiAgICAgICAgfSk7CiAgICAgICAgaWYgKCFyZXMuY2FuY2Vs>> "%TEMP_DIR%\patch.b64"
echo ZWQgJiYgcmVzLmZpbGVQYXRocy5sZW5ndGggPiAwKSB7CiAgICAgICAgICAgIGNv>> "%TEMP_DIR%\patch.b64"
echo bnN0IGZpbGVQYXRoID0gcmVzLmZpbGVQYXRoc1swXTsKICAgICAgICAgICAgY29u>> "%TEMP_DIR%\patch.b64"
echo c3QgZXh0ID0gcGF0aC5leHRuYW1lKGZpbGVQYXRoKS5zbGljZSgxKS50b0xvd2Vy>> "%TEMP_DIR%\patch.b64"
echo Q2FzZSgpOwogICAgICAgICAgICBjb25zdCBtaW1lID0gZXh0ID09PSAnanBnJyA/>> "%TEMP_DIR%\patch.b64"
echo ICdqcGVnJyA6IGV4dDsKICAgICAgICAgICAgY29uc3QgYjY0ID0gZnNOLnJlYWRG>> "%TEMP_DIR%\patch.b64"
echo aWxlU3luYyhmaWxlUGF0aCkudG9TdHJpbmcoJ2Jhc2U2NCcpOwogICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICBjb25zdCBkYXRhVXJsID0gXGBkYXRhOmltYWdlL1wke21pbWV9O2Jhc2U2NCxc>> "%TEMP_DIR%\patch.b64"
echo JHtiNjR9XGA7CiAgICAgICAgICAgIAogICAgICAgICAgICBjb25zdCBjb25maWdQ>> "%TEMP_DIR%\patch.b64"
echo YXRoID0gcGF0aC5qb2luKHByb2Nlc3MuZW52LlVTRVJQUk9GSUxFIHx8IHByb2Nl>> "%TEMP_DIR%\patch.b64"
echo c3MuZW52LkhPTUUgfHwgJycsICcuZ2VtaW5pJywgJ2NvbmZpZycsICdjdXN0b20u>> "%TEMP_DIR%\patch.b64"
echo Y3NzJyk7CiAgICAgICAgICAgIHRyeSB7CiAgICAgICAgICAgICAgICBsZXQgY3Nz>> "%TEMP_DIR%\patch.b64"
echo ID0gZnNOLmV4aXN0c1N5bmMoY29uZmlnUGF0aCkgPyBmc04ucmVhZEZpbGVTeW5j>> "%TEMP_DIR%\patch.b64"
echo KGNvbmZpZ1BhdGgsICd1dGYtOCcpIDogJyc7CiAgICAgICAgICAgICAgICBpZiAo>> "%TEMP_DIR%\patch.b64"
echo Y3NzLmluY2x1ZGVzKCctLWN1c3RvbS1iZzonKSkgewogICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgIGNzcyA9IGNzcy5yZXBsYWNlKC8tLWN1c3RvbS1iZzpccyp1cmxcKFteKV0r>> "%TEMP_DIR%\patch.b64"
echo XCk7LywgXGAtLWN1c3RvbS1iZzogdXJsKCdcJHtkYXRhVXJsfScpO1xgKTsKICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgIH0gZWxzZSB7CiAgICAgICAgICAgICAgICAgICAgY3NzID0g>> "%TEMP_DIR%\patch.b64"
echo XGA6cm9vdCB7XFxuICAtLWN1c3RvbS1iZzogdXJsKCdcJHtkYXRhVXJsfScpO1xc>> "%TEMP_DIR%\patch.b64"
echo bn1cXG5cYCArIGNzczsKICAgICAgICAgICAgICAgIH0KICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo IGZzTi53cml0ZUZpbGVTeW5jKGNvbmZpZ1BhdGgsIGNzcywgJ3V0Zi04Jyk7CiAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAKICAgICAgICAgICAgICAgIC8vIEJyb2FkY2FzdCB0byBh>> "%TEMP_DIR%\patch.b64"
echo bGwgd2ViQ29udGVudHMKICAgICAgICAgICAgICAgIGVsZWN0cm9uXzEud2ViQ29u>> "%TEMP_DIR%\patch.b64"
echo dGVudHMuZ2V0QWxsV2ViQ29udGVudHMoKS5mb3JFYWNoKHdjID0+IHsKICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICB0cnkgeyB3Yy5zZW5kKCdjdXN0b20tc2tpbjp1cGRhdGVk>> "%TEMP_DIR%\patch.b64"
echo JywgY3NzKTsgfSBjYXRjaCAoZSkge30KICAgICAgICAgICAgICAgIH0pOwogICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgcmV0dXJuIHsgc3VjY2VzczogdHJ1ZSB9OwogICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICB9IGNhdGNoIChlcnIpIHsKICAgICAgICAgICAgICAgIHJldHVybiB7IHN1Y2Nl>> "%TEMP_DIR%\patch.b64"
echo c3M6IGZhbHNlLCBlcnJvcjogZXJyLm1lc3NhZ2UgfTsKICAgICAgICAgICAgfQog>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgIH0KICAgICAgICByZXR1cm4geyBjYW5jZWxlZDogdHJ1ZSB9OwogICAg>> "%TEMP_DIR%\patch.b64"
echo fSk7CgogICAgZWxlY3Ryb25fMS5pcGNNYWluLmhhbmRsZSgnY3VzdG9tLXNraW46>> "%TEMP_DIR%\patch.b64"
echo c2F2ZS1wcm9wZXJ0aWVzJywgYXN5bmMgKF9ldmVudCwgb3BhY2l0eSwgYmx1ciwg>> "%TEMP_DIR%\patch.b64"
echo bGFuZykgPT4gewogICAgICAgIGNvbnN0IHBhdGggPSByZXF1aXJlKCdwYXRoJyk7>> "%TEMP_DIR%\patch.b64"
echo CiAgICAgICAgY29uc3QgZnNOID0gcmVxdWlyZSgnZnMnKTsKICAgICAgICBjb25z>> "%TEMP_DIR%\patch.b64"
echo dCBjb25maWdQYXRoID0gcGF0aC5qb2luKHByb2Nlc3MuZW52LlVTRVJQUk9GSUxF>> "%TEMP_DIR%\patch.b64"
echo IHx8IHByb2Nlc3MuZW52LkhPTUUgfHwgJycsICcuZ2VtaW5pJywgJ2NvbmZpZycs>> "%TEMP_DIR%\patch.b64"
echo ICdjdXN0b20uY3NzJyk7CiAgICAgICAgdHJ5IHsKICAgICAgICAgICAgbGV0IGNz>> "%TEMP_DIR%\patch.b64"
echo cyA9IGZzTi5leGlzdHNTeW5jKGNvbmZpZ1BhdGgpID8gZnNOLnJlYWRGaWxlU3lu>> "%TEMP_DIR%\patch.b64"
echo Yyhjb25maWdQYXRoLCAndXRmLTgnKSA6ICcnOwogICAgICAgICAgICBpZiAob3Bh>> "%TEMP_DIR%\patch.b64"
echo Y2l0eSAhPT0gdW5kZWZpbmVkKSB7CiAgICAgICAgICAgICAgICBpZiAoY3NzLmlu>> "%TEMP_DIR%\patch.b64"
echo Y2x1ZGVzKCctLWdsYXNzLW9wYWNpdHk6JykpIHsKICAgICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICBjc3MgPSBjc3MucmVwbGFjZSgvLS1nbGFzcy1vcGFjaXR5OlxzKlteO10rOy8s>> "%TEMP_DIR%\patch.b64"
echo IFxgLS1nbGFzcy1vcGFjaXR5OiBcJHtvcGFjaXR5fTtcYCk7CiAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICB9IGVsc2UgewogICAgICAgICAgICAgICAgICAgIGNzcyA9IFxgOnJvb3Qg>> "%TEMP_DIR%\patch.b64"
echo eyAtLWdsYXNzLW9wYWNpdHk6IFwke29wYWNpdHl9OyB9XFxuXGAgKyBjc3M7CiAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICB9CiAgICAgICAgICAgIH0KICAgICAgICAgICAgaWYgKGJs>> "%TEMP_DIR%\patch.b64"
echo dXIgIT09IHVuZGVmaW5lZCkgewogICAgICAgICAgICAgICAgaWYgKGNzcy5pbmNs>> "%TEMP_DIR%\patch.b64"
echo dWRlcygnLS1nbGFzcy1ibHVyOicpKSB7CiAgICAgICAgICAgICAgICAgICAgY3Nz>> "%TEMP_DIR%\patch.b64"
echo ID0gY3NzLnJlcGxhY2UoLy0tZ2xhc3MtYmx1cjpccypbXjtdKzsvLCBcYC0tZ2xh>> "%TEMP_DIR%\patch.b64"
echo c3MtYmx1cjogXCR7Ymx1cn1weDtcYCk7CiAgICAgICAgICAgICAgICB9IGVsc2Ug>> "%TEMP_DIR%\patch.b64"
echo ewogICAgICAgICAgICAgICAgICAgIGNzcyA9IFxgOnJvb3QgeyAtLWdsYXNzLWJs>> "%TEMP_DIR%\patch.b64"
echo dXI6IFwke2JsdXJ9cHg7IH1cXG5cYCArIGNzczsKICAgICAgICAgICAgICAgIH0K>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgfQogICAgICAgICAgICBpZiAobGFuZyAhPT0gdW5kZWZpbmVk>> "%TEMP_DIR%\patch.b64"
echo KSB7CiAgICAgICAgICAgICAgICBpZiAoY3NzLmluY2x1ZGVzKCctLWdsYXNzLWxh>> "%TEMP_DIR%\patch.b64"
echo bmc6JykpIHsKICAgICAgICAgICAgICAgICAgICBjc3MgPSBjc3MucmVwbGFjZSgv>> "%TEMP_DIR%\patch.b64"
echo LS1nbGFzcy1sYW5nOlxzKlteO10rOy8sIFxgLS1nbGFzcy1sYW5nOiAiXCR7bGFu>> "%TEMP_DIR%\patch.b64"
echo Z30iO1xgKTsKICAgICAgICAgICAgICAgIH0gZWxzZSB7CiAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgY3NzID0gXGA6cm9vdCB7IC0tZ2xhc3MtbGFuZzogIlwke2xhbmd9Ijsg>> "%TEMP_DIR%\patch.b64"
echo fVxcblxgICsgY3NzOwogICAgICAgICAgICAgICAgfQogICAgICAgICAgICB9CiAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgIGZzTi53cml0ZUZpbGVTeW5jKGNvbmZpZ1BhdGgsIGNzcywgJ3V0>> "%TEMP_DIR%\patch.b64"
echo Zi04Jyk7CiAgICAgICAgICAgIAogICAgICAgICAgICBlbGVjdHJvbl8xLndlYkNv>> "%TEMP_DIR%\patch.b64"
echo bnRlbnRzLmdldEFsbFdlYkNvbnRlbnRzKCkuZm9yRWFjaCh3YyA9PiB7CiAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICB0cnkgeyB3Yy5zZW5kKCdjdXN0b20tc2tpbjp1cGRhdGVkJywg>> "%TEMP_DIR%\patch.b64"
echo Y3NzKTsgfSBjYXRjaCAoZSkge30KICAgICAgICAgICAgfSk7CiAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo IHJldHVybiB7IHN1Y2Nlc3M6IHRydWUgfTsKICAgICAgICB9IGNhdGNoIChlcnIp>> "%TEMP_DIR%\patch.b64"
echo IHsKICAgICAgICAgICAgcmV0dXJuIHsgc3VjY2VzczogZmFsc2UsIGVycm9yOiBl>> "%TEMP_DIR%\patch.b64"
echo cnIubWVzc2FnZSB9OwogICAgICAgIH0KICAgIH0pOwoKICAgIC8vIEF1dG8td2F0>> "%TEMP_DIR%\patch.b64"
echo Y2ggY3VzdG9tLmNzcyBhbmQgY3VzdG9tLmpzIGNoYW5nZXMKICAgIHRyeSB7CiAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgY29uc3QgcGF0aCA9IHJlcXVpcmUoJ3BhdGgnKTsKICAgICAgICBjb25z>> "%TEMP_DIR%\patch.b64"
echo dCBmc04gPSByZXF1aXJlKCdmcycpOwogICAgICAgIGNvbnN0IGNvbmZpZ0RpciA9>> "%TEMP_DIR%\patch.b64"
echo IHBhdGguam9pbihwcm9jZXNzLmVudi5VU0VSUFJPRklMRSB8fCBwcm9jZXNzLmVu>> "%TEMP_DIR%\patch.b64"
echo di5IT01FIHx8ICcnLCAnLmdlbWluaScsICdjb25maWcnKTsKICAgICAgICBpZiAo>> "%TEMP_DIR%\patch.b64"
echo ZnNOLmV4aXN0c1N5bmMoY29uZmlnRGlyKSkgewogICAgICAgICAgICBsZXQgZGVi>> "%TEMP_DIR%\patch.b64"
echo b3VuY2VUaW1lciA9IG51bGw7CiAgICAgICAgICAgIGZzTi53YXRjaChjb25maWdE>> "%TEMP_DIR%\patch.b64"
echo aXIsIChldmVudFR5cGUsIGZpbGVuYW1lKSA9PiB7CiAgICAgICAgICAgICAgICBp>> "%TEMP_DIR%\patch.b64"
echo ZiAoZmlsZW5hbWUgPT09ICdjdXN0b20uY3NzJyB8fCBmaWxlbmFtZSA9PT0gJ2N1>> "%TEMP_DIR%\patch.b64"
echo c3RvbS5qcycpIHsKICAgICAgICAgICAgICAgICAgICBpZiAoZGVib3VuY2VUaW1l>> "%TEMP_DIR%\patch.b64"
echo cikgY2xlYXJUaW1lb3V0KGRlYm91bmNlVGltZXIpOwogICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgIGRlYm91bmNlVGltZXIgPSBzZXRUaW1lb3V0KCgpID0+IHsKICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgY29uc3QgY3NzUCA9IHBhdGguam9pbihjb25maWdEaXIs>> "%TEMP_DIR%\patch.b64"
echo ICdjdXN0b20uY3NzJyk7CiAgICAgICAgICAgICAgICAgICAgICAgIHRyeSB7CiAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICAgICAgICBpZiAoZnNOLmV4aXN0c1N5bmMoY3Nz>> "%TEMP_DIR%\patch.b64"
echo UCkpIHsKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb25zdCBuZXdD>> "%TEMP_DIR%\patch.b64"
echo c3MgPSBmc04ucmVhZEZpbGVTeW5jKGNzc1AsICd1dGYtOCcpOwogICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICAgIGVsZWN0cm9uXzEud2ViQ29udGVudHMuZ2V0>> "%TEMP_DIR%\patch.b64"
echo QWxsV2ViQ29udGVudHMoKS5mb3JFYWNoKHdjID0+IHsKICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICAgdHJ5IHsgd2Muc2VuZCgnY3VzdG9tLXNraW46>> "%TEMP_DIR%\patch.b64"
echo dXBkYXRlZCcsIG5ld0Nzcyk7IH0gY2F0Y2ggKGUpIHt9CiAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgfSk7CiAgICAgICAgICAgICAgICAgICAgICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICB9CiAgICAgICAgICAgICAgICAgICAgICAgIH0gY2F0Y2ggKGUpIHt9CiAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgfSwgMjAwKTsKICAgICAgICAgICAgICAgIH0KICAgICAg>> "%TEMP_DIR%\patch.b64"
echo ICAgICAgfSk7CiAgICAgICAgfQogICAgfSBjYXRjaCAoZSkge30KfQpgOwoKY29u>> "%TEMP_DIR%\patch.b64"
echo c3QgbGFzdEJyYWNlSWR4ID0gaXBjQ29udGVudC5sYXN0SW5kZXhPZignfScpOwpp>> "%TEMP_DIR%\patch.b64"
echo ZiAobGFzdEJyYWNlSWR4ICE9PSAtMSkgewogICAgaXBjQ29udGVudCA9IGlwY0Nv>> "%TEMP_DIR%\patch.b64"
echo bnRlbnQuc2xpY2UoMCwgbGFzdEJyYWNlSWR4KSArIGN1c3RvbUlwY0NvZGUgKyAn>> "%TEMP_DIR%\patch.b64"
echo XG4nOwogICAgZnMud3JpdGVGaWxlU3luYyhpcGNQYXRoLCBpcGNDb250ZW50LCAn>> "%TEMP_DIR%\patch.b64"
echo dXRmLTgnKTsKICAgIGNvbnNvbGUubG9nKCdbU1VDQ0VTU10gaXBjSGFuZGxlcnMu>> "%TEMP_DIR%\patch.b64"
echo anMgcGF0Y2hlZC4nKTsKfSBlbHNlIHsKICAgIGNvbnNvbGUuZXJyb3IoJ1tFUlJP>> "%TEMP_DIR%\patch.b64"
echo Ul0gQ291bGQgbm90IGZpbmQgY2xvc2luZyBicmFjZSBpbiBpcGNIYW5kbGVycy5q>> "%TEMP_DIR%\patch.b64"
echo cycpOwp9CgovLyA9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09>> "%TEMP_DIR%\patch.b64"
echo PT09PT0KLy8gMy4gdXBkYXRlci5qcyAtIEJsb2NrIEF1dG8gVXBkYXRlcwovLyA9>> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KaWYgKGZz>> "%TEMP_DIR%\patch.b64"
echo LmV4aXN0c1N5bmModXBkYXRlclBhdGgpKSB7CiAgICBjb25zb2xlLmxvZygnQXBw>> "%TEMP_DIR%\patch.b64"
echo bHlpbmcgcGF0Y2hlcyB0byB1cGRhdGVyLmpzIChkaXNhYmxpbmcgYXV0by11cGRh>> "%TEMP_DIR%\patch.b64"
echo dGVzKS4uLicpOwogICAgbGV0IHVwZGF0ZXJDb250ZW50ID0gZnMucmVhZEZpbGVT>> "%TEMP_DIR%\patch.b64"
echo eW5jKHVwZGF0ZXJQYXRoLCAndXRmLTgnKTsKICAgIHVwZGF0ZXJDb250ZW50ID0g>> "%TEMP_DIR%\patch.b64"
echo dXBkYXRlckNvbnRlbnQucmVwbGFjZSgKICAgICAgICAvZnVuY3Rpb24gY2hlY2tG>> "%TEMP_DIR%\patch.b64"
echo b3JVcGRhdGVzXChbXildKlwpXHMqXHsvZywKICAgICAgICAnZnVuY3Rpb24gY2hl>> "%TEMP_DIR%\patch.b64"
echo Y2tGb3JVcGRhdGVzKCkgeyByZXR1cm47IC8qIFtBbnRHcmF2XSBVcGRhdGVzIERp>> "%TEMP_DIR%\patch.b64"
echo c2FibGVkICovJwogICAgKTsKICAgIHVwZGF0ZXJDb250ZW50ID0gdXBkYXRlckNv>> "%TEMP_DIR%\patch.b64"
echo bnRlbnQucmVwbGFjZSgKICAgICAgICAvZnVuY3Rpb24gc3RhcnRBdXRvVXBkYXRl>> "%TEMP_DIR%\patch.b64"
echo Q2hlY2tzXChcKVxzKlx7L2csCiAgICAgICAgJ2Z1bmN0aW9uIHN0YXJ0QXV0b1Vw>> "%TEMP_DIR%\patch.b64"
echo ZGF0ZUNoZWNrcygpIHsgcmV0dXJuOyAvKiBbQW50R3Jhdl0gVXBkYXRlcyBEaXNh>> "%TEMP_DIR%\patch.b64"
echo YmxlZCAqLycKICAgICk7CiAgICB1cGRhdGVyQ29udGVudCA9IHVwZGF0ZXJDb250>> "%TEMP_DIR%\patch.b64"
echo ZW50LnJlcGxhY2UoCiAgICAgICAgL2VsZWN0cm9uX3VwZGF0ZXJfMVwuYXV0b1Vw>> "%TEMP_DIR%\patch.b64"
echo ZGF0ZXJcLmF1dG9Eb3dubG9hZFxzKj1ccyp0cnVlL2csCiAgICAgICAgJ2VsZWN0>> "%TEMP_DIR%\patch.b64"
echo cm9uX3VwZGF0ZXJfMS5hdXRvVXBkYXRlci5hdXRvRG93bmxvYWQgPSBmYWxzZScK>> "%TEMP_DIR%\patch.b64"
echo ICAgICk7CiAgICBmcy53cml0ZUZpbGVTeW5jKHVwZGF0ZXJQYXRoLCB1cGRhdGVy>> "%TEMP_DIR%\patch.b64"
echo Q29udGVudCwgJ3V0Zi04Jyk7CiAgICBjb25zb2xlLmxvZygnW1NVQ0NFU1NdIHVw>> "%TEMP_DIR%\patch.b64"
echo ZGF0ZXIuanMgcGF0Y2hlZC4nKTsKfQoKY29uc29sZS5sb2coJ1xuQWxsIHBhdGNo>> "%TEMP_DIR%\patch.b64"
echo ZXMgYXBwbGllZCBzdWNjZXNzZnVsbHkhJyk7Cg==>> "%TEMP_DIR%\patch.b64"
echo -----END CERTIFICATE----- >> "%TEMP_DIR%\patch.b64"

certutil -decode "%TEMP_DIR%\patch.b64" "%TEMP_DIR%\patch.js" >nul 2>&1
if not exist "%TEMP_DIR%\patch.js" (
    echo [错误] 补丁解码失败！
    if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
    pause
    exit /b 1
)

echo 正在执行核心注入 (自净化 + CSP穿透 + WebContentsView 广播 + 快捷键缩放 + 禁用静默更新)...
pushd "%TEMP_DIR%"
node patch.js
popd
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
