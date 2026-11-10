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
    echo 本安装程序需要 Node.js (含 npx/asar) 来执行无损注入与重打包。
    echo 请先前往 https://nodejs.org 安装 Node.js 后再次运行本程序。
    echo.
    pause
    exit /b 1
)

:: 2. 终止运行中的 Antigravity 实例
echo 正在检测并关闭正在运行的 Antigravity 进程...
taskkill /f /im Antigravity.exe >nul 2>&1
taskkill /f /im antigravity.exe >nul 2>&1
timeout /t 2 /nobreak >nul

:: 3. 部署用户自定义配置文件 (热插拔)
if not exist "%CONFIG_DIR%" mkdir "%CONFIG_DIR%"
echo 正在部署最新主题样式与全量汉化脚本至配置目录...
if exist "config\custom.css" copy /y "config\custom.css" "%CONFIG_DIR%\custom.css" >nul
if exist "config\custom.js"  copy /y "config\custom.js"  "%CONFIG_DIR%\custom.js" >nul

:: 4. 安全备份原厂 app.asar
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

:: 5. 准备临时解包工作区
if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
mkdir "%TEMP_DIR%"
mkdir "%TEMP_DIR%\app_extracted"

echo 正在解包原生核心组件 (asar extract)...
call npx asar extract "%TARGET_DIR%\app.asar.bak" "%TEMP_DIR%\app_extracted"
if errorlevel 1 (
    echo [错误] 解包 app.asar 失败！请检查系统权限或 Node.js 环境。
    if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
    pause
    exit /b 1
)

echo 正在生成本地注入补丁...
echo -----BEGIN CERTIFICATE----- > "%TEMP_DIR%\patch.b64"
echo Y29uc3QgZnMgPSByZXF1aXJlKCdmcycpOwpjb25zdCBwYXRoID0gcmVxdWlyZSgn >> "%TEMP_DIR%\patch.b64"
echo cGF0aCcpOwoKY29uc3QgZXh0cmFjdGVkRGlyID0gcGF0aC5qb2luKHByb2Nlc3Mu >> "%TEMP_DIR%\patch.b64"
echo Y3dkKCksICdhcHBfZXh0cmFjdGVkJyk7CmNvbnN0IHByZWxvYWRQYXRoID0gcGF0 >> "%TEMP_DIR%\patch.b64"
echo aC5qb2luKGV4dHJhY3RlZERpciwgJ2Rpc3QnLCAncHJlbG9hZC5qcycpOwpjb25z >> "%TEMP_DIR%\patch.b64"
echo dCBpcGNQYXRoID0gcGF0aC5qb2luKGV4dHJhY3RlZERpciwgJ2Rpc3QnLCAnaXBj >> "%TEMP_DIR%\patch.b64"
echo SGFuZGxlcnMuanMnKTsKY29uc3QgdXBkYXRlclBhdGggPSBwYXRoLmpvaW4oZXh0 >> "%TEMP_DIR%\patch.b64"
echo cmFjdGVkRGlyLCAnZGlzdCcsICd1cGRhdGVyLmpzJyk7CgppZiAoIWZzLmV4aXN0 >> "%TEMP_DIR%\patch.b64"
echo c1N5bmMocHJlbG9hZFBhdGgpIHx8ICFmcy5leGlzdHNTeW5jKGlwY1BhdGgpKSB7 >> "%TEMP_DIR%\patch.b64"
echo CiAgICBjb25zb2xlLmVycm9yKCdbRVJST1JdIEV4dHJhY3RlZCBzb3VyY2UgZmls >> "%TEMP_DIR%\patch.b64"
echo ZXMgbm90IGZvdW5kIScpOwogICAgcHJvY2Vzcy5leGl0KDEpOwp9CgovLyA9PT09 >> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLy8gMS4gcHJl >> "%TEMP_DIR%\patch.b64"
echo bG9hZC5qcyAtIFNlbGYtUHVyZ2UgKyBTY3JpcHQgVGFnIEluamVjdGlvbgovLyA9 >> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KY29uc29s >> "%TEMP_DIR%\patch.b64"
echo ZS5sb2coJ0FwcGx5aW5nIHBhdGNoZXMgdG8gcHJlbG9hZC5qcy4uLicpOwpsZXQg >> "%TEMP_DIR%\patch.b64"
echo cHJlbG9hZENvbnRlbnQgPSBmcy5yZWFkRmlsZVN5bmMocHJlbG9hZFBhdGgsICd1 >> "%TEMP_DIR%\patch.b64"
echo dGYtOCcpOwoKcHJlbG9hZENvbnRlbnQgPSBwcmVsb2FkQ29udGVudAogICAgLnJl >> "%TEMP_DIR%\patch.b64"
echo cGxhY2UoL1xzKlwvXC8gLS0tIEN1c3RvbSBTa2luIGNvbnRleHRCcmlkZ2UgRXhw >> "%TEMP_DIR%\patch.b64"
echo b3N1cmUgLS0tW1xzXFNdKiQvLCAnJykKICAgIC5yZXBsYWNlKC9ccypcL1wvIC0t >> "%TEMP_DIR%\patch.b64"
echo LSBDdXN0b20gSmF2YVNjcmlwdCBEeW5hbWljIExvYWRlciAtLS1bXHNcU10qJC8s >> "%TEMP_DIR%\patch.b64"
echo ICcnKTsKCmNvbnN0IG9sZER1cGxpY2F0ZWRCcmlkZ2UgPSBgc2VsZWN0QmdJbWFn >> "%TEMP_DIR%\patch.b64"
echo ZTogKCkgPT4gZWxlY3Ryb25fMS5pcGNSZW5kZXJlci5pbnZva2UoJ2N1c3RvbS1z >> "%TEMP_DIR%\patch.b64"
echo a2luOnNlbGVjdC1pbWFnZScpLFxuICAgICAgICBzYXZlUHJvcGVydGllczogKG9w >> "%TEMP_DIR%\patch.b64"
echo YWNpdHksIGJsdXIsIGxhbmcpID0+IGVsZWN0cm9uXzEuaXBjUmVuZGVyZXIuaW52 >> "%TEMP_DIR%\patch.b64"
echo b2tlKCdjdXN0b20tc2tpbjpzYXZlLXByb3BlcnRpZXMnLCBvcGFjaXR5LCBibHVy >> "%TEMP_DIR%\patch.b64"
echo LCBsYW5nKWA7CmlmIChwcmVsb2FkQ29udGVudC5pbmNsdWRlcyhvbGREdXBsaWNh >> "%TEMP_DIR%\patch.b64"
echo dGVkQnJpZGdlKSkgewogICAgcHJlbG9hZENvbnRlbnQgPSBwcmVsb2FkQ29udGVu >> "%TEMP_DIR%\patch.b64"
echo dC5yZXBsYWNlKG9sZER1cGxpY2F0ZWRCcmlkZ2UsIGBzZWxlY3RCZ0ltYWdlOiAo >> "%TEMP_DIR%\patch.b64"
echo KSA9PiBlbGVjdHJvbl8xLmlwY1JlbmRlcmVyLmludm9rZSgnY3VzdG9tLXNraW46 >> "%TEMP_DIR%\patch.b64"
echo c2VsZWN0LWltYWdlJylgKTsKfQoKY29uc3QgY3VzdG9tTG9hZGVyQ29kZSA9IGAK >> "%TEMP_DIR%\patch.b64"
echo Ly8gLS0tIEN1c3RvbSBTa2luIGNvbnRleHRCcmlkZ2UgRXhwb3N1cmUgLS0tCnRy >> "%TEMP_DIR%\patch.b64"
echo eSB7CiAgICBlbGVjdHJvbl8xLmNvbnRleHRCcmlkZ2UuZXhwb3NlSW5NYWluV29y >> "%TEMP_DIR%\patch.b64"
echo bGQoJ2FudGlncmF2aXR5U2tpbicsIHsKICAgICAgICBzZWxlY3RCZ0ltYWdlOiAo >> "%TEMP_DIR%\patch.b64"
echo KSA9PiBlbGVjdHJvbl8xLmlwY1JlbmRlcmVyLmludm9rZSgnY3VzdG9tLXNraW46 >> "%TEMP_DIR%\patch.b64"
echo c2VsZWN0LWltYWdlJyksCiAgICAgICAgc2F2ZVByb3BlcnRpZXM6IChvcGFjaXR5 >> "%TEMP_DIR%\patch.b64"
echo LCBibHVyLCBsYW5nKSA9PiBlbGVjdHJvbl8xLmlwY1JlbmRlcmVyLmludm9rZSgn >> "%TEMP_DIR%\patch.b64"
echo Y3VzdG9tLXNraW46c2F2ZS1wcm9wZXJ0aWVzJywgb3BhY2l0eSwgYmx1ciwgbGFu >> "%TEMP_DIR%\patch.b64"
echo ZykKICAgIH0pOwogICAgY29uc29sZS5sb2coJ1tBbnRHcmF2XSBhbnRpZ3Jhdml0 >> "%TEMP_DIR%\patch.b64"
echo eVNraW4gYnJpZGdlIGV4cG9zZWQuJyk7Cn0gY2F0Y2ggKGUpIHsKICAgIGNvbnNv >> "%TEMP_DIR%\patch.b64"
echo bGUuZXJyb3IoJ1tBbnRHcmF2XSBGYWlsZWQgdG8gZXhwb3NlIGFudGlncmF2aXR5 >> "%TEMP_DIR%\patch.b64"
echo U2tpbiBicmlkZ2U6JywgZSk7Cn0KCi8vIC0tLSBDdXN0b20gSmF2YVNjcmlwdCBE >> "%TEMP_DIR%\patch.b64"
echo eW5hbWljIExvYWRlciAtLS0KLy8gSW5qZWN0IGFzIDxzY3JpcHQ+IHRhZyBzbyBj >> "%TEMP_DIR%\patch.b64"
echo dXN0b20uanMgcnVucyBpbiBSZW5kZXJlciBNYWluIFdvcmxkIChjYW4gYWNjZXNz >> "%TEMP_DIR%\patch.b64"
echo IHdpbmRvdy5hbnRpZ3Jhdml0eVNraW4pCnRyeSB7CiAgICBlbGVjdHJvbl8xLmlw >> "%TEMP_DIR%\patch.b64"
echo Y1JlbmRlcmVyLmludm9rZSgnY3VzdG9tLXNraW46cmVhZC1qcycpCiAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo LnRoZW4oKGpzQ29udGVudCkgPT4gewogICAgICAgICAgICBpZiAoanNDb250ZW50 >> "%TEMP_DIR%\patch.b64"
echo KSB7CiAgICAgICAgICAgICAgICBjb25zdCBpbmplY3RTY3JpcHQgPSAoKSA9PiB7 >> "%TEMP_DIR%\patch.b64"
echo CiAgICAgICAgICAgICAgICAgICAgY29uc3Qgc2NyaXB0RWwgPSBkb2N1bWVudC5j >> "%TEMP_DIR%\patch.b64"
echo cmVhdGVFbGVtZW50KCdzY3JpcHQnKTsKICAgICAgICAgICAgICAgICAgICBzY3Jp >> "%TEMP_DIR%\patch.b64"
echo cHRFbC50ZXh0Q29udGVudCA9IGpzQ29udGVudDsKICAgICAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAoZG9jdW1lbnQuaGVhZCB8fCBkb2N1bWVudC5kb2N1bWVudEVsZW1lbnQpLmFw >> "%TEMP_DIR%\patch.b64"
echo cGVuZENoaWxkKHNjcmlwdEVsKTsKICAgICAgICAgICAgICAgICAgICBjb25zb2xl >> "%TEMP_DIR%\patch.b64"
echo LmxvZygnW0FudEdyYXZdIEluamVjdGVkIGN1c3RvbS5qcyBpbnRvIERPTSB2aWEg >> "%TEMP_DIR%\patch.b64"
echo PHNjcmlwdD4gdGFnLicpOwogICAgICAgICAgICAgICAgfTsKICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgIGlmIChkb2N1bWVudC5oZWFkIHx8IGRvY3VtZW50LmRvY3VtZW50RWxlbWVu >> "%TEMP_DIR%\patch.b64"
echo dCkgewogICAgICAgICAgICAgICAgICAgIGluamVjdFNjcmlwdCgpOwogICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgfSBlbHNlIHsKICAgICAgICAgICAgICAgICAgICBkb2N1bWVudC5h >> "%TEMP_DIR%\patch.b64"
echo ZGRFdmVudExpc3RlbmVyKCdET01Db250ZW50TG9hZGVkJywgaW5qZWN0U2NyaXB0 >> "%TEMP_DIR%\patch.b64"
echo LCB7IG9uY2U6IHRydWUgfSk7CiAgICAgICAgICAgICAgICB9CiAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo IH0KICAgICAgICB9KQogICAgICAgIC5jYXRjaChlcnIgPT4gewogICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICBjb25zb2xlLmVycm9yKCdbQW50R3Jhdl0gRmFpbGVkIHRvIGxvYWQgY3VzdG9t >> "%TEMP_DIR%\patch.b64"
echo LmpzOicsIGVycik7CiAgICAgICAgfSk7Cn0gY2F0Y2ggKGUpIHsKICAgIGNvbnNv >> "%TEMP_DIR%\patch.b64"
echo bGUuZXJyb3IoJ1tBbnRHcmF2XSBFcnJvciBpbiBjdXN0b20uanMgbG9hZGVyOics >> "%TEMP_DIR%\patch.b64"
echo IGUpOwp9CgovLyAtLS0gQ3RybCArIFdoZWVsIFpvb20gSGFuZGxlciAtLS0KdHJ5 >> "%TEMP_DIR%\patch.b64"
echo IHsKICAgIHdpbmRvdy5hZGRFdmVudExpc3RlbmVyKCd3aGVlbCcsIChlKSA9PiB7 >> "%TEMP_DIR%\patch.b64"
echo CiAgICAgICAgaWYgKGUuY3RybEtleSkgewogICAgICAgICAgICBlLnByZXZlbnRE >> "%TEMP_DIR%\patch.b64"
echo ZWZhdWx0KCk7CiAgICAgICAgICAgIGNvbnN0IHogPSBlbGVjdHJvbl8xLndlYkZy >> "%TEMP_DIR%\patch.b64"
echo YW1lLmdldFpvb21GYWN0b3IoKTsKICAgICAgICAgICAgZWxlY3Ryb25fMS53ZWJG >> "%TEMP_DIR%\patch.b64"
echo cmFtZS5zZXRab29tRmFjdG9yKGUuZGVsdGFZIDwgMCA/IE1hdGgubWluKHogKyAw >> "%TEMP_DIR%\patch.b64"
echo LjEsIDMuMCkgOiBNYXRoLm1heCh6IC0gMC4xLCAwLjUpKTsKICAgICAgICB9CiAg >> "%TEMP_DIR%\patch.b64"
echo ICB9LCB7IHBhc3NpdmU6IGZhbHNlIH0pOwp9IGNhdGNoIChlKSB7fQoKLy8gLS0t >> "%TEMP_DIR%\patch.b64"
echo IEN1c3RvbSBTa2luIENTUyBJbmplY3Rpb24gLS0tCnRyeSB7CiAgICBjb25zdCB0 >> "%TEMP_DIR%\patch.b64"
echo cnlJbmplY3RTa2luID0gKGNzcykgPT4gewogICAgICAgIGlmICghY3NzKSByZXR1 >> "%TEMP_DIR%\patch.b64"
echo cm4gZmFsc2U7CiAgICAgICAgY29uc3QgdGFyZ2V0ID0gZG9jdW1lbnQuaGVhZCB8 >> "%TEMP_DIR%\patch.b64"
echo fCBkb2N1bWVudC5kb2N1bWVudEVsZW1lbnQ7CiAgICAgICAgaWYgKCF0YXJnZXQp >> "%TEMP_DIR%\patch.b64"
echo IHJldHVybiBmYWxzZTsKICAgICAgICBsZXQgZWwgPSBkb2N1bWVudC5nZXRFbGVt >> "%TEMP_DIR%\patch.b64"
echo ZW50QnlJZCgnYW50aWdyYXZpdHktY3VzdG9tLXNraW4nKTsKICAgICAgICBpZiAo >> "%TEMP_DIR%\patch.b64"
echo ZWwpIGVsLnJlbW92ZSgpOwogICAgICAgIGVsID0gZG9jdW1lbnQuY3JlYXRlRWxl >> "%TEMP_DIR%\patch.b64"
echo bWVudCgnc3R5bGUnKTsKICAgICAgICBlbC5pZCA9ICdhbnRpZ3Jhdml0eS1jdXN0 >> "%TEMP_DIR%\patch.b64"
echo b20tc2tpbic7CiAgICAgICAgZWwudGV4dENvbnRlbnQgPSBjc3M7CiAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo dGFyZ2V0LmFwcGVuZENoaWxkKGVsKTsKICAgICAgICByZXR1cm4gdHJ1ZTsKICAg >> "%TEMP_DIR%\patch.b64"
echo IH07CiAgICBlbGVjdHJvbl8xLmlwY1JlbmRlcmVyLmludm9rZSgnY3VzdG9tLXNr >> "%TEMP_DIR%\patch.b64"
echo aW46cmVhZCcpLnRoZW4oKGNzcykgPT4gewogICAgICAgIGlmICghY3NzKSByZXR1 >> "%TEMP_DIR%\patch.b64"
echo cm47CiAgICAgICAgaWYgKCF0cnlJbmplY3RTa2luKGNzcykpIHsKICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgY29uc3QgaWQgPSBzZXRJbnRlcnZhbCgoKSA9PiB7IGlmICh0cnlJbmplY3RT >> "%TEMP_DIR%\patch.b64"
echo a2luKGNzcykpIGNsZWFySW50ZXJ2YWwoaWQpOyB9LCAxMCk7CiAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo IHNldFRpbWVvdXQoKCkgPT4gY2xlYXJJbnRlcnZhbChpZCksIDEwMDAwKTsKICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICB9CiAgICB9KTsKICAgIGVsZWN0cm9uXzEuaXBjUmVuZGVyZXIub24oJ2N1 >> "%TEMP_DIR%\patch.b64"
echo c3RvbS1za2luOnVwZGF0ZWQnLCAoX2UsIGNzcykgPT4geyB0cnlJbmplY3RTa2lu >> "%TEMP_DIR%\patch.b64"
echo KGNzcyk7IH0pOwp9IGNhdGNoIChlKSB7fQpgOwoKcHJlbG9hZENvbnRlbnQgKz0g >> "%TEMP_DIR%\patch.b64"
echo J1xuJyArIGN1c3RvbUxvYWRlckNvZGU7CmZzLndyaXRlRmlsZVN5bmMocHJlbG9h >> "%TEMP_DIR%\patch.b64"
echo ZFBhdGgsIHByZWxvYWRDb250ZW50LCAndXRmLTgnKTsKY29uc29sZS5sb2coJ1tT >> "%TEMP_DIR%\patch.b64"
echo VUNDRVNTXSBwcmVsb2FkLmpzIHBhdGNoZWQuJyk7CgovLyA9PT09PT09PT09PT09 >> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLy8gMi4gaXBjSGFuZGxlcnMu >> "%TEMP_DIR%\patch.b64"
echo anMgLSBTZWxmLVB1cmdlICsgQ3VzdG9tIElQQyBIYW5kbGVycyArIHdlYkNvbnRl >> "%TEMP_DIR%\patch.b64"
echo bnRzLmdldEFsbFdlYkNvbnRlbnRzIEJyb2FkY2FzdAovLyA9PT09PT09PT09PT09 >> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KY29uc29sZS5sb2coJ0FwcGx5 >> "%TEMP_DIR%\patch.b64"
echo aW5nIHBhdGNoZXMgdG8gaXBjSGFuZGxlcnMuanMuLi4nKTsKbGV0IGlwY0NvbnRl >> "%TEMP_DIR%\patch.b64"
echo bnQgPSBmcy5yZWFkRmlsZVN5bmMoaXBjUGF0aCwgJ3V0Zi04Jyk7CgppcGNDb250 >> "%TEMP_DIR%\patch.b64"
echo ZW50ID0gaXBjQ29udGVudC5yZXBsYWNlKC9ccypcL1wvIEN1c3RvbSBKYXZhU2Ny >> "%TEMP_DIR%\patch.b64"
echo aXB0IExvYWRlciBJUEMgXCYgV2F0Y2hlcltcc1xTXSokLywgJ1xufScpOwoKY29u >> "%TEMP_DIR%\patch.b64"
echo c3QgY3VzdG9tSXBjQ29kZSA9IGAKICAgIC8vIEN1c3RvbSBKYXZhU2NyaXB0IExv >> "%TEMP_DIR%\patch.b64"
echo YWRlciBJUEMgJiBXYXRjaGVyCiAgICBlbGVjdHJvbl8xLmlwY01haW4uaGFuZGxl >> "%TEMP_DIR%\patch.b64"
echo KCdjdXN0b20tc2tpbjpyZWFkLWpzJywgYXN5bmMgKCkgPT4gewogICAgICAgIGNv >> "%TEMP_DIR%\patch.b64"
echo bnN0IHBhdGggPSByZXF1aXJlKCdwYXRoJyk7CiAgICAgICAgY29uc3QgZnNOID0g >> "%TEMP_DIR%\patch.b64"
echo cmVxdWlyZSgnZnMnKTsKICAgICAgICBjb25zdCBwID0gcGF0aC5qb2luKHByb2Nl >> "%TEMP_DIR%\patch.b64"
echo c3MuZW52LlVTRVJQUk9GSUxFIHx8IHByb2Nlc3MuZW52LkhPTUUgfHwgJycsICcu >> "%TEMP_DIR%\patch.b64"
echo Z2VtaW5pJywgJ2NvbmZpZycsICdjdXN0b20uanMnKTsKICAgICAgICB0cnkgeyBp >> "%TEMP_DIR%\patch.b64"
echo ZiAoZnNOLmV4aXN0c1N5bmMocCkpIHJldHVybiBmc04ucmVhZEZpbGVTeW5jKHAs >> "%TEMP_DIR%\patch.b64"
echo ICd1dGYtOCcpOyB9IGNhdGNoIChlKSB7fQogICAgICAgIHJldHVybiAnJzsKICAg >> "%TEMP_DIR%\patch.b64"
echo IH0pOwoKICAgIGVsZWN0cm9uXzEuaXBjTWFpbi5oYW5kbGUoJ2N1c3RvbS1za2lu >> "%TEMP_DIR%\patch.b64"
echo OnJlYWQnLCBhc3luYyAoKSA9PiB7CiAgICAgICAgY29uc3QgcGF0aCA9IHJlcXVp >> "%TEMP_DIR%\patch.b64"
echo cmUoJ3BhdGgnKTsKICAgICAgICBjb25zdCBmc04gPSByZXF1aXJlKCdmcycpOwog >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgIGNvbnN0IHAgPSBwYXRoLmpvaW4ocHJvY2Vzcy5lbnYuVVNFUlBST0ZJ >> "%TEMP_DIR%\patch.b64"
echo TEUgfHwgcHJvY2Vzcy5lbnYuSE9NRSB8fCAnJywgJy5nZW1pbmknLCAnY29uZmln >> "%TEMP_DIR%\patch.b64"
echo JywgJ2N1c3RvbS5jc3MnKTsKICAgICAgICB0cnkgeyBpZiAoZnNOLmV4aXN0c1N5 >> "%TEMP_DIR%\patch.b64"
echo bmMocCkpIHJldHVybiBmc04ucmVhZEZpbGVTeW5jKHAsICd1dGYtOCcpOyB9IGNh >> "%TEMP_DIR%\patch.b64"
echo dGNoIChlKSB7fQogICAgICAgIHJldHVybiAnJzsKICAgIH0pOwoKICAgIGVsZWN0 >> "%TEMP_DIR%\patch.b64"
echo cm9uXzEuaXBjTWFpbi5oYW5kbGUoJ2N1c3RvbS1za2luOnNlbGVjdC1pbWFnZScs >> "%TEMP_DIR%\patch.b64"
echo IGFzeW5jICgpID0+IHsKICAgICAgICBjb25zdCB7IGRpYWxvZyB9ID0gcmVxdWly >> "%TEMP_DIR%\patch.b64"
echo ZSgnZWxlY3Ryb24nKTsKICAgICAgICBjb25zdCBmc04gPSByZXF1aXJlKCdmcycp >> "%TEMP_DIR%\patch.b64"
echo OwogICAgICAgIGNvbnN0IHBhdGggPSByZXF1aXJlKCdwYXRoJyk7CiAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo Y29uc3Qgd2luID0gZWxlY3Ryb25fMS5Ccm93c2VyV2luZG93LmdldEZvY3VzZWRX >> "%TEMP_DIR%\patch.b64"
echo aW5kb3coKSB8fCBlbGVjdHJvbl8xLkJyb3dzZXJXaW5kb3cuZ2V0QWxsV2luZG93 >> "%TEMP_DIR%\patch.b64"
echo cygpWzBdOwogICAgICAgIGNvbnN0IHJlcyA9IGF3YWl0IGRpYWxvZy5zaG93T3Bl >> "%TEMP_DIR%\patch.b64"
echo bkRpYWxvZyh3aW4sIHsKICAgICAgICAgICAgdGl0bGU6ICfpgInmi6nog4zmma/l >> "%TEMP_DIR%\patch.b64"
echo o4HnurgnLAogICAgICAgICAgICBmaWx0ZXJzOiBbeyBuYW1lOiAn5Zu+54mH5paH >> "%TEMP_DIR%\patch.b64"
echo 5Lu2JywgZXh0ZW5zaW9uczogWydqcGcnLCAnanBlZycsICdwbmcnLCAnd2VicCcs >> "%TEMP_DIR%\patch.b64"
echo ICdibXAnLCAnZ2lmJ10gfV0sCiAgICAgICAgICAgIHByb3BlcnRpZXM6IFsnb3Bl >> "%TEMP_DIR%\patch.b64"
echo bkZpbGUnXQogICAgICAgIH0pOwogICAgICAgIGlmICghcmVzLmNhbmNlbGVkICYm >> "%TEMP_DIR%\patch.b64"
echo IHJlcy5maWxlUGF0aHMubGVuZ3RoID4gMCkgewogICAgICAgICAgICBjb25zdCBm >> "%TEMP_DIR%\patch.b64"
echo aWxlUGF0aCA9IHJlcy5maWxlUGF0aHNbMF07CiAgICAgICAgICAgIGNvbnN0IGV4 >> "%TEMP_DIR%\patch.b64"
echo dCA9IHBhdGguZXh0bmFtZShmaWxlUGF0aCkuc2xpY2UoMSkudG9Mb3dlckNhc2Uo >> "%TEMP_DIR%\patch.b64"
echo KTsKICAgICAgICAgICAgY29uc3QgbWltZSA9IGV4dCA9PT0gJ2pwZycgPyAnanBl >> "%TEMP_DIR%\patch.b64"
echo ZycgOiBleHQ7CiAgICAgICAgICAgIGNvbnN0IGI2NCA9IGZzTi5yZWFkRmlsZVN5 >> "%TEMP_DIR%\patch.b64"
echo bmMoZmlsZVBhdGgpLnRvU3RyaW5nKCdiYXNlNjQnKTsKICAgICAgICAgICAgY29u >> "%TEMP_DIR%\patch.b64"
echo c3QgZGF0YVVybCA9IFxgZGF0YTppbWFnZS9cJHttaW1lfTtiYXNlNjQsXCR7YjY0 >> "%TEMP_DIR%\patch.b64"
echo fVxgOwogICAgICAgICAgICAKICAgICAgICAgICAgY29uc3QgY29uZmlnUGF0aCA9 >> "%TEMP_DIR%\patch.b64"
echo IHBhdGguam9pbihwcm9jZXNzLmVudi5VU0VSUFJPRklMRSB8fCBwcm9jZXNzLmVu >> "%TEMP_DIR%\patch.b64"
echo di5IT01FIHx8ICcnLCAnLmdlbWluaScsICdjb25maWcnLCAnY3VzdG9tLmNzcycp >> "%TEMP_DIR%\patch.b64"
echo OwogICAgICAgICAgICB0cnkgewogICAgICAgICAgICAgICAgbGV0IGNzcyA9IGZz >> "%TEMP_DIR%\patch.b64"
echo Ti5leGlzdHNTeW5jKGNvbmZpZ1BhdGgpID8gZnNOLnJlYWRGaWxlU3luYyhjb25m >> "%TEMP_DIR%\patch.b64"
echo aWdQYXRoLCAndXRmLTgnKSA6ICcnOwogICAgICAgICAgICAgICAgaWYgKGNzcy5p >> "%TEMP_DIR%\patch.b64"
echo bmNsdWRlcygnLS1jdXN0b20tYmc6JykpIHsKICAgICAgICAgICAgICAgICAgICBj >> "%TEMP_DIR%\patch.b64"
echo c3MgPSBjc3MucmVwbGFjZSgvLS1jdXN0b20tYmc6XHMqdXJsXChbXildK1wpOy8s >> "%TEMP_DIR%\patch.b64"
echo IFxgLS1jdXN0b20tYmc6IHVybCgnXCR7ZGF0YVVybH0nKTtcYCk7CiAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICB9IGVsc2UgewogICAgICAgICAgICAgICAgICAgIGNzcyA9IFxgOnJv >> "%TEMP_DIR%\patch.b64"
echo b3Qge1xcbiAgLS1jdXN0b20tYmc6IHVybCgnXCR7ZGF0YVVybH0nKTtcXG59XFxu >> "%TEMP_DIR%\patch.b64"
echo XGAgKyBjc3M7CiAgICAgICAgICAgICAgICB9CiAgICAgICAgICAgICAgICBmc04u >> "%TEMP_DIR%\patch.b64"
echo d3JpdGVGaWxlU3luYyhjb25maWdQYXRoLCBjc3MsICd1dGYtOCcpOwogICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgCiAgICAgICAgICAgICAgICAvLyBCcm9hZGNhc3QgdG8gYWxsIHdl >> "%TEMP_DIR%\patch.b64"
echo YkNvbnRlbnRzCiAgICAgICAgICAgICAgICBlbGVjdHJvbl8xLndlYkNvbnRlbnRz >> "%TEMP_DIR%\patch.b64"
echo LmdldEFsbFdlYkNvbnRlbnRzKCkuZm9yRWFjaCh3YyA9PiB7CiAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgdHJ5IHsgd2Muc2VuZCgnY3VzdG9tLXNraW46dXBkYXRlZCcsIGNz >> "%TEMP_DIR%\patch.b64"
echo cyk7IH0gY2F0Y2ggKGUpIHt9CiAgICAgICAgICAgICAgICB9KTsKICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgIHJldHVybiB7IHN1Y2Nlc3M6IHRydWUgfTsKICAgICAgICAgICAgfSBj >> "%TEMP_DIR%\patch.b64"
echo YXRjaCAoZXJyKSB7CiAgICAgICAgICAgICAgICByZXR1cm4geyBzdWNjZXNzOiBm >> "%TEMP_DIR%\patch.b64"
echo YWxzZSwgZXJyb3I6IGVyci5tZXNzYWdlIH07CiAgICAgICAgICAgIH0KICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICB9CiAgICAgICAgcmV0dXJuIHsgY2FuY2VsZWQ6IHRydWUgfTsKICAgIH0pOwoK >> "%TEMP_DIR%\patch.b64"
echo ICAgIGVsZWN0cm9uXzEuaXBjTWFpbi5oYW5kbGUoJ2N1c3RvbS1za2luOnNhdmUt >> "%TEMP_DIR%\patch.b64"
echo cHJvcGVydGllcycsIGFzeW5jIChfZXZlbnQsIG9wYWNpdHksIGJsdXIsIGxhbmcp >> "%TEMP_DIR%\patch.b64"
echo ID0+IHsKICAgICAgICBjb25zdCBwYXRoID0gcmVxdWlyZSgncGF0aCcpOwogICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgIGNvbnN0IGZzTiA9IHJlcXVpcmUoJ2ZzJyk7CiAgICAgICAgY29uc3QgY29u >> "%TEMP_DIR%\patch.b64"
echo ZmlnUGF0aCA9IHBhdGguam9pbihwcm9jZXNzLmVudi5VU0VSUFJPRklMRSB8fCBw >> "%TEMP_DIR%\patch.b64"
echo cm9jZXNzLmVudi5IT01FIHx8ICcnLCAnLmdlbWluaScsICdjb25maWcnLCAnY3Vz >> "%TEMP_DIR%\patch.b64"
echo dG9tLmNzcycpOwogICAgICAgIHRyeSB7CiAgICAgICAgICAgIGxldCBjc3MgPSBm >> "%TEMP_DIR%\patch.b64"
echo c04uZXhpc3RzU3luYyhjb25maWdQYXRoKSA/IGZzTi5yZWFkRmlsZVN5bmMoY29u >> "%TEMP_DIR%\patch.b64"
echo ZmlnUGF0aCwgJ3V0Zi04JykgOiAnJzsKICAgICAgICAgICAgaWYgKG9wYWNpdHkg >> "%TEMP_DIR%\patch.b64"
echo IT09IHVuZGVmaW5lZCkgewogICAgICAgICAgICAgICAgaWYgKGNzcy5pbmNsdWRl >> "%TEMP_DIR%\patch.b64"
echo cygnLS1nbGFzcy1vcGFjaXR5OicpKSB7CiAgICAgICAgICAgICAgICAgICAgY3Nz >> "%TEMP_DIR%\patch.b64"
echo ID0gY3NzLnJlcGxhY2UoLy0tZ2xhc3Mtb3BhY2l0eTpccypbXjtdKzsvLCBcYC0t >> "%TEMP_DIR%\patch.b64"
echo Z2xhc3Mtb3BhY2l0eTogXCR7b3BhY2l0eX07XGApOwogICAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo fSBlbHNlIHsKICAgICAgICAgICAgICAgICAgICBjc3MgPSBcYDpyb290IHsgLS1n >> "%TEMP_DIR%\patch.b64"
echo bGFzcy1vcGFjaXR5OiBcJHtvcGFjaXR5fTsgfVxcblxgICsgY3NzOwogICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgfQogICAgICAgICAgICB9CiAgICAgICAgICAgIGlmIChibHVyICE9 >> "%TEMP_DIR%\patch.b64"
echo PSB1bmRlZmluZWQpIHsKICAgICAgICAgICAgICAgIGlmIChjc3MuaW5jbHVkZXMo >> "%TEMP_DIR%\patch.b64"
echo Jy0tZ2xhc3MtYmx1cjonKSkgewogICAgICAgICAgICAgICAgICAgIGNzcyA9IGNz >> "%TEMP_DIR%\patch.b64"
echo cy5yZXBsYWNlKC8tLWdsYXNzLWJsdXI6XHMqW147XSs7LywgXGAtLWdsYXNzLWJs >> "%TEMP_DIR%\patch.b64"
echo dXI6IFwke2JsdXJ9cHg7XGApOwogICAgICAgICAgICAgICAgfSBlbHNlIHsKICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICBjc3MgPSBcYDpyb290IHsgLS1nbGFzcy1ibHVyOiBc >> "%TEMP_DIR%\patch.b64"
echo JHtibHVyfXB4OyB9XFxuXGAgKyBjc3M7CiAgICAgICAgICAgICAgICB9CiAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgIH0KICAgICAgICAgICAgaWYgKGxhbmcgIT09IHVuZGVmaW5lZCkgewog >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgaWYgKGNzcy5pbmNsdWRlcygnLS1nbGFzcy1sYW5nOicp >> "%TEMP_DIR%\patch.b64"
echo KSB7CiAgICAgICAgICAgICAgICAgICAgY3NzID0gY3NzLnJlcGxhY2UoLy0tZ2xh >> "%TEMP_DIR%\patch.b64"
echo c3MtbGFuZzpccypbXjtdKzsvLCBcYC0tZ2xhc3MtbGFuZzogIlwke2xhbmd9Ijtc >> "%TEMP_DIR%\patch.b64"
echo YCk7CiAgICAgICAgICAgICAgICB9IGVsc2UgewogICAgICAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo IGNzcyA9IFxgOnJvb3QgeyAtLWdsYXNzLWxhbmc6ICJcJHtsYW5nfSI7IH1cXG5c >> "%TEMP_DIR%\patch.b64"
echo YCArIGNzczsKICAgICAgICAgICAgICAgIH0KICAgICAgICAgICAgfQogICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICBmc04ud3JpdGVGaWxlU3luYyhjb25maWdQYXRoLCBjc3MsICd1dGYtOCcp >> "%TEMP_DIR%\patch.b64"
echo OwogICAgICAgICAgICAKICAgICAgICAgICAgZWxlY3Ryb25fMS53ZWJDb250ZW50 >> "%TEMP_DIR%\patch.b64"
echo cy5nZXRBbGxXZWJDb250ZW50cygpLmZvckVhY2god2MgPT4gewogICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgdHJ5IHsgd2Muc2VuZCgnY3VzdG9tLXNraW46dXBkYXRlZCcsIGNzcyk7 >> "%TEMP_DIR%\patch.b64"
echo IH0gY2F0Y2ggKGUpIHt9CiAgICAgICAgICAgIH0pOwogICAgICAgICAgICByZXR1 >> "%TEMP_DIR%\patch.b64"
echo cm4geyBzdWNjZXNzOiB0cnVlIH07CiAgICAgICAgfSBjYXRjaCAoZXJyKSB7CiAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgIHJldHVybiB7IHN1Y2Nlc3M6IGZhbHNlLCBlcnJvcjogZXJyLm1l >> "%TEMP_DIR%\patch.b64"
echo c3NhZ2UgfTsKICAgICAgICB9CiAgICB9KTsKCiAgICAvLyBBdXRvLXdhdGNoIGN1 >> "%TEMP_DIR%\patch.b64"
echo c3RvbS5jc3MgYW5kIGN1c3RvbS5qcyBjaGFuZ2VzCiAgICB0cnkgewogICAgICAg >> "%TEMP_DIR%\patch.b64"
echo IGNvbnN0IHBhdGggPSByZXF1aXJlKCdwYXRoJyk7CiAgICAgICAgY29uc3QgZnNO >> "%TEMP_DIR%\patch.b64"
echo ID0gcmVxdWlyZSgnZnMnKTsKICAgICAgICBjb25zdCBjb25maWdEaXIgPSBwYXRo >> "%TEMP_DIR%\patch.b64"
echo LmpvaW4ocHJvY2Vzcy5lbnYuVVNFUlBST0ZJTEUgfHwgcHJvY2Vzcy5lbnYuSE9N >> "%TEMP_DIR%\patch.b64"
echo RSB8fCAnJywgJy5nZW1pbmknLCAnY29uZmlnJyk7CiAgICAgICAgaWYgKGZzTi5l >> "%TEMP_DIR%\patch.b64"
echo eGlzdHNTeW5jKGNvbmZpZ0RpcikpIHsKICAgICAgICAgICAgbGV0IGRlYm91bmNl >> "%TEMP_DIR%\patch.b64"
echo VGltZXIgPSBudWxsOwogICAgICAgICAgICBmc04ud2F0Y2goY29uZmlnRGlyLCAo >> "%TEMP_DIR%\patch.b64"
echo ZXZlbnRUeXBlLCBmaWxlbmFtZSkgPT4gewogICAgICAgICAgICAgICAgaWYgKGZp >> "%TEMP_DIR%\patch.b64"
echo bGVuYW1lID09PSAnY3VzdG9tLmNzcycgfHwgZmlsZW5hbWUgPT09ICdjdXN0b20u >> "%TEMP_DIR%\patch.b64"
echo anMnKSB7CiAgICAgICAgICAgICAgICAgICAgaWYgKGRlYm91bmNlVGltZXIpIGNs >> "%TEMP_DIR%\patch.b64"
echo ZWFyVGltZW91dChkZWJvdW5jZVRpbWVyKTsKICAgICAgICAgICAgICAgICAgICBk >> "%TEMP_DIR%\patch.b64"
echo ZWJvdW5jZVRpbWVyID0gc2V0VGltZW91dCgoKSA9PiB7CiAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgIGNvbnN0IGNzc1AgPSBwYXRoLmpvaW4oY29uZmlnRGlyLCAnY3Vz >> "%TEMP_DIR%\patch.b64"
echo dG9tLmNzcycpOwogICAgICAgICAgICAgICAgICAgICAgICB0cnkgewogICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICAgaWYgKGZzTi5leGlzdHNTeW5jKGNzc1ApKSB7 >> "%TEMP_DIR%\patch.b64"
echo CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29uc3QgbmV3Q3NzID0g >> "%TEMP_DIR%\patch.b64"
echo ZnNOLnJlYWRGaWxlU3luYyhjc3NQLCAndXRmLTgnKTsKICAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICBlbGVjdHJvbl8xLndlYkNvbnRlbnRzLmdldEFsbFdl >> "%TEMP_DIR%\patch.b64"
echo YkNvbnRlbnRzKCkuZm9yRWFjaCh3YyA9PiB7CiAgICAgICAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgIHRyeSB7IHdjLnNlbmQoJ2N1c3RvbS1za2luOnVwZGF0 >> "%TEMP_DIR%\patch.b64"
echo ZWQnLCBuZXdDc3MpOyB9IGNhdGNoIChlKSB7fQogICAgICAgICAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgIH0pOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgfQog >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgICAgICAgICAgICAgICB9IGNhdGNoIChlKSB7fQogICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo ICAgICAgICAgIH0sIDIwMCk7CiAgICAgICAgICAgICAgICB9CiAgICAgICAgICAg >> "%TEMP_DIR%\patch.b64"
echo IH0pOwogICAgICAgIH0KICAgIH0gY2F0Y2ggKGUpIHt9Cn0KYDsKCmNvbnN0IGxh >> "%TEMP_DIR%\patch.b64"
echo c3RCcmFjZUlkeCA9IGlwY0NvbnRlbnQubGFzdEluZGV4T2YoJ30nKTsKaWYgKGxh >> "%TEMP_DIR%\patch.b64"
echo c3RCcmFjZUlkeCAhPT0gLTEpIHsKICAgIGlwY0NvbnRlbnQgPSBpcGNDb250ZW50 >> "%TEMP_DIR%\patch.b64"
echo LnNsaWNlKDAsIGxhc3RCcmFjZUlkeCkgKyBjdXN0b21JcGNDb2RlICsgJ1xuJzsK >> "%TEMP_DIR%\patch.b64"
echo ICAgIGZzLndyaXRlRmlsZVN5bmMoaXBjUGF0aCwgaXBjQ29udGVudCwgJ3V0Zi04 >> "%TEMP_DIR%\patch.b64"
echo Jyk7CiAgICBjb25zb2xlLmxvZygnW1NVQ0NFU1NdIGlwY0hhbmRsZXJzLmpzIHBh >> "%TEMP_DIR%\patch.b64"
echo dGNoZWQuJyk7Cn0gZWxzZSB7CiAgICBjb25zb2xlLmVycm9yKCdbRVJST1JdIENv >> "%TEMP_DIR%\patch.b64"
echo dWxkIG5vdCBmaW5kIGNsb3NpbmcgYnJhY2UgaW4gaXBjSGFuZGxlcnMuanMnKTsK >> "%TEMP_DIR%\patch.b64"
echo fQoKLy8gPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP_DIR%\patch.b64"
echo Ci8vIDMuIHVwZGF0ZXIuanMgLSBCbG9jayBBdXRvIFVwZGF0ZXMKLy8gPT09PT09 >> "%TEMP_DIR%\patch.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CmlmIChmcy5leGlz >> "%TEMP_DIR%\patch.b64"
echo dHNTeW5jKHVwZGF0ZXJQYXRoKSkgewogICAgY29uc29sZS5sb2coJ0FwcGx5aW5n >> "%TEMP_DIR%\patch.b64"
echo IHBhdGNoZXMgdG8gdXBkYXRlci5qcyAoZGlzYWJsaW5nIGF1dG8tdXBkYXRlcyku >> "%TEMP_DIR%\patch.b64"
echo Li4nKTsKICAgIGxldCB1cGRhdGVyQ29udGVudCA9IGZzLnJlYWRGaWxlU3luYyh1 >> "%TEMP_DIR%\patch.b64"
echo cGRhdGVyUGF0aCwgJ3V0Zi04Jyk7CiAgICB1cGRhdGVyQ29udGVudCA9IHVwZGF0 >> "%TEMP_DIR%\patch.b64"
echo ZXJDb250ZW50LnJlcGxhY2UoCiAgICAgICAgL2Z1bmN0aW9uIGNoZWNrRm9yVXBk >> "%TEMP_DIR%\patch.b64"
echo YXRlc1woXCkvZywKICAgICAgICAnZnVuY3Rpb24gY2hlY2tGb3JVcGRhdGVzKCkg >> "%TEMP_DIR%\patch.b64"
echo eyByZXR1cm47IC8qIFtBbnRHcmF2XSBVcGRhdGVzIERpc2FibGVkICovJwogICAg >> "%TEMP_DIR%\patch.b64"
echo KTsKICAgIGZzLndyaXRlRmlsZVN5bmModXBkYXRlclBhdGgsIHVwZGF0ZXJDb250 >> "%TEMP_DIR%\patch.b64"
echo ZW50LCAndXRmLTgnKTsKICAgIGNvbnNvbGUubG9nKCdbU1VDQ0VTU10gdXBkYXRl >> "%TEMP_DIR%\patch.b64"
echo ci5qcyBwYXRjaGVkLicpOwp9Cgpjb25zb2xlLmxvZygnXG5BbGwgcGF0Y2hlcyBh >> "%TEMP_DIR%\patch.b64"
echo cHBsaWVkIHN1Y2Nlc3NmdWxseSEnKTs= >> "%TEMP_DIR%\patch.b64"
echo -----END CERTIFICATE----- >> "%TEMP_DIR%\patch.b64"

certutil -decode "%TEMP_DIR%\patch.b64" "%TEMP_DIR%\patch.js" >nul 2>&1
if not exist "%TEMP_DIR%\patch.js" (
    echo [错误] 补丁解码失败！
    if exist "%TEMP_DIR%" rd /s /q "%TEMP_DIR%" >nul 2>&1
    pause
    exit /b 1
)

echo 正在执行核心注入 (自净化 + WebContentsView 广播 + 快捷键缩放 + 禁用静默更新)...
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
call npx asar pack "%TEMP_DIR%\app_extracted" "%TARGET_DIR%\app.asar" --unpack **/chrome-devtools-mcp/**
if errorlevel 1 (
    echo [错误] 重新打包 app.asar 失败！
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
timeout /t 3 /nobreak >nul
