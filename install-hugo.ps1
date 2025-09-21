# Hugo Extended 安装脚本 (Windows)
# 使用 winget 安装 Hugo Extended

Write-Host "正在安装 Hugo Extended..." -ForegroundColor Green

# 方法1: 使用 winget (推荐)
try {
    winget install Hugo.Hugo.Extended
    Write-Host "Hugo Extended 安装成功!" -ForegroundColor Green
} catch {
    Write-Host "winget 安装失败，尝试备用方法..." -ForegroundColor Yellow

    # 方法2: 使用 Chocolatey (如果已安装)
    try {
        choco install hugo-extended -y
        Write-Host "通过 Chocolatey 安装 Hugo Extended 成功!" -ForegroundColor Green
    } catch {
        Write-Host "请手动安装 Hugo Extended:" -ForegroundColor Red
        Write-Host "1. 访问 https://github.com/gohugoio/hugo/releases" -ForegroundColor Yellow
        Write-Host "2. 下载 hugo_extended_*_windows-amd64.zip" -ForegroundColor Yellow
        Write-Host "3. 解压并添加到 PATH 环境变量" -ForegroundColor Yellow
    }
}

# 验证安装
Write-Host "`n验证安装:" -ForegroundColor Cyan
hugo version