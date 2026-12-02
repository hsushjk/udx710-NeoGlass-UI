@echo off

REM ================================================================
REM   adb 探测: 优先脚本目录, 其次系统 PATH
REM ================================================================
set "ADB="
set "ADB_SRC="
if exist "%~dp0adb.exe" (
    set "ADB=%~dp0adb.exe"
    set "ADB_SRC=脚本目录"
) else (
    for /f "delims=" %%i in ('where adb 2^>nul') do if not defined ADB set "ADB=%%~fi"
    if defined ADB set "ADB_SRC=系统PATH"
)
if not defined ADB (
    echo ================================
    echo     NeoGlass-UI安装工具（适用于5G通信壳）
    echo ================================
    echo.
    echo [错误] 当前目录下没有 adb.exe, 系统 PATH 中也找不到 adb
    echo.
    echo 请把 adb.exe 和 AdbWinApi.dll、AdbWinUsbApi.dll
    echo 一起放到本脚本所在目录后重新运行
    echo.
    pause
    exit /b 1
)

echo ================================
echo    NeoGlass-UI安装工具（适用于5G通信壳）
echo.
echo     *的CSS文件已做好注释，方便微调外观
echo     *更改背景图片请手动替换bg.png
echo.
echo     adb 来源: %ADB_SRC%
echo ================================

:CHOOSE_MODE
echo.
echo *请确保设备已连接或在同一局域网，若切换失败请手动杀死ADB进程再试*
echo.
echo 请选择连接模式:
echo a. USB模式
echo b. 无线模式 (192.168.66.1:5555)
echo c. 退出
echo.
set /p MODE="请输入选择 (a-c): "

if "%MODE%"=="a" (
    echo.
    echo [USB模式]
    call :CHECK_DEVICE
    if errorlevel 1 exit /b 1
) else if "%MODE%"=="b" (
    echo.
    echo [无线模式 - 192.168.66.1:5555]
    call :CONNECT_WIRELESS
    if errorlevel 1 exit /b 1
) else if "%MODE%"=="c" (
    echo 退出...
    timeout 1
    exit /b 0
) else (
    echo.
    echo 选择无效!
    goto CHOOSE_MODE
)

:CHOOSE_UI
echo.
echo 请选择UI样式:
echo a. NeoGlass
echo b. NeoGlass-功能简化
echo.
echo *功能简化：隐藏了Clash/流量监控/短信转发/定时重启
echo.
set /p UI_MODE="请输入选择 (a-b): "

if "%UI_MODE%"=="a" (
    echo.
    echo [newui]
    set UI_TYPE=newui
) else if "%UI_MODE%"=="b" (
    echo.
    echo [newui-lite]
    set UI_TYPE=newui-lite
) else (
    echo.
    echo 选择无效!
    goto CHOOSE_UI
)

:PUSH_FILES
echo.
echo #########推送中#########

set FILE_COUNT=0
set SUCCESS_COUNT=0
set FAIL_COUNT=0

if "%UI_TYPE%"=="newui" (
    call :PUSH_FILE "newui\9527\www\index.html" "/home/root/9527/www/"
    call :PUSH_FILE "newui\9527\www\bg.png" "/home/root/9527/www/"
    call :PUSH_FILE "newui\9527\www\index.js" "/home/root/9527/www/"
    call :PUSH_FILE "newui\9527\www\index.css" "/home/root/9527/www/"
    call :PUSH_FILE "newui\8080\dist\js\app.e4a615bb.js" "/home/root/8080/dist/js/"
) else if "%UI_TYPE%"=="newui-lite" (
    call :PUSH_FILE "newui-lite\9527\www\index.html" "/home/root/9527/www/"
    call :PUSH_FILE "newui-lite\9527\www\bg.png" "/home/root/9527/www/"
    call :PUSH_FILE "newui-lite\9527\www\index.js" "/home/root/9527/www/"
    call :PUSH_FILE "newui-lite\9527\www\index.css" "/home/root/9527/www/"
    call :PUSH_FILE "newui-lite\8080\dist\js\app.e4a615bb.js" "/home/root/8080/dist/js/"
)

echo.
echo ================================
echo 推送完成:
echo 总数: %FILE_COUNT%
echo 成功: %SUCCESS_COUNT%
echo 失败: %FAIL_COUNT%
echo ================================

if %FAIL_COUNT% gtr 0 (
    echo.
    echo 警告: 部分文件推送失败!
) else (
    echo.
    echo #########完成#########
)

echo.
timeout 3
exit /b 0

:CONNECT_WIRELESS
echo 连接到 192.168.66.1:5555...
"%ADB%" connect 192.168.66.1:5555

echo 检查连接...
"%ADB%" devices | findstr /r /c:"192.168.66.1:5555.*device" >nul
if %errorlevel% equ 0 (
    echo 连接成功
    exit /b 0
)
echo.
echo 错误: 连接失败
echo 请检查网络和设备
echo.
pause
exit /b 1

:CHECK_DEVICE
echo 检查USB设备...
"%ADB%" devices | findstr /r /c:"device$" >nul
if %errorlevel% equ 0 (
    echo 设备就绪
    exit /b 0
)
echo.
echo 错误: 未找到设备
echo 请检查USB连接和调试模式
echo.
pause
exit /b 1

:PUSH_FILE
set /a FILE_COUNT+=1
echo.
echo [%FILE_COUNT%] 推送 %~nx1

"%ADB%" push %~1 %~2
if %errorlevel% equ 0 (
    echo 成功: %~nx1
    set /a SUCCESS_COUNT+=1
) else (
    echo 失败: %~nx1
    set /a FAIL_COUNT+=1
)
exit /b 0
