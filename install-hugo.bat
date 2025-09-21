@echo off
echo ===========================================
echo      Hugo Extended 安装器 for Windows
echo ===========================================
echo.

echo 正在创建安装目录...
if not exist "C:\Hugo" mkdir "C:\Hugo"

echo 正在下载 Hugo Extended v0.150.0...
curl -L -o "%TEMP%\hugo.zip" "https://github.com/gohugoio/hugo/releases/download/v0.150.0/hugo_extended_0.150.0_windows-amd64.zip"

if %errorlevel% neq 0 (
    echo 下载失败！请检查网络连接。
    pause
    exit /b 1
)

echo 正在解压到 C:\Hugo...
powershell -Command "Expand-Archive -Path '%TEMP%\hugo.zip' -DestinationPath 'C:\Hugo' -Force"

if %errorlevel% neq 0 (
    echo 解压失败！
    pause
    exit /b 1
)

echo 正在添加到系统 PATH...
setx PATH "%PATH%;C:\Hugo" /M

echo 清理临时文件...
del "%TEMP%\hugo.zip"

echo.
echo ✅ Hugo Extended 安装完成！
echo.
echo 验证安装（重启命令提示符后）：
echo hugo version
echo.
echo 🎉 你现在可以使用 Hugo 了！
echo 重启命令提示符或 PowerShell 后运行 'hugo version' 验证安装。
echo.
pause