@echo off
echo ========================================
echo          Hugo 博客快速启动
echo ========================================
echo.

echo Hugo 版本信息：
C:\Hugo\hugo.exe version
echo.

echo 可用命令：
echo   C:\Hugo\hugo.exe server -D    # 启动开发服务器
echo   C:\Hugo\hugo.exe new post/文章名称   # 创建新文章
echo   C:\Hugo\hugo.exe              # 构建静态网站
echo.

echo 将 C:\Hugo 添加到 PATH 后可直接使用 'hugo' 命令
echo.
pause