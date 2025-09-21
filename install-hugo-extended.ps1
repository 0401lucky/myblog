# Hugo Extended 一键安装脚本 (Windows)

Write-Host "=== Hugo Extended 安装器 ===" -ForegroundColor Cyan
Write-Host "正在为你安装 Hugo Extended..." -ForegroundColor Green

# 检查是否已安装 Hugo
$hugoVersion = try {
    $output = hugo version 2>$null
    if ($output) {
        Write-Host "检测到已安装的 Hugo: $output" -ForegroundColor Yellow
        $continue = Read-Host "是否继续安装最新版本? (y/N)"
        if ($continue -ne 'y' -and $continue -ne 'Y') {
            Write-Host "安装已取消" -ForegroundColor Red
            exit
        }
    }
} catch {
    Write-Host "未检测到 Hugo，开始安装..." -ForegroundColor Green
}

# 方法1: 使用 winget (推荐 - Windows 10/11)
Write-Host "`n[方法 1] 尝试使用 winget 安装..." -ForegroundColor Cyan
try {
    $wingetResult = winget install Hugo.Hugo.Extended --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ 通过 winget 安装 Hugo Extended 成功!" -ForegroundColor Green
        Write-Host "`n验证安装:" -ForegroundColor Cyan
        hugo version
        Write-Host "`n🎉 安装完成! 你现在可以使用 Hugo 了" -ForegroundColor Green
        exit
    }
} catch {
    Write-Host "❌ winget 安装失败，尝试下一种方法..." -ForegroundColor Yellow
}

# 方法2: 使用 Chocolatey (如果已安装)
Write-Host "`n[方法 2] 尝试使用 Chocolatey 安装..." -ForegroundColor Cyan
try {
    $chocoVersion = choco --version 2>$null
    if ($chocoVersion) {
        Write-Host "检测到 Chocolatey，正在安装 Hugo Extended..." -ForegroundColor Green
        choco install hugo-extended -y
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ 通过 Chocolatey 安装 Hugo Extended 成功!" -ForegroundColor Green
            Write-Host "`n验证安装:" -ForegroundColor Cyan
            hugo version
            Write-Host "`n🎉 安装完成! 你现在可以使用 Hugo 了" -ForegroundColor Green
            exit
        }
    } else {
        Write-Host "未检测到 Chocolatey，跳过此方法..." -ForegroundColor Yellow
    }
} catch {
    Write-Host "❌ Chocolatey 安装失败，尝试手动安装方法..." -ForegroundColor Yellow
}

# 方法3: 手动下载安装
Write-Host "`n[方法 3] 手动下载安装..." -ForegroundColor Cyan
Write-Host "正在获取最新版本信息..." -ForegroundColor Green

try {
    # 获取最新版本号
    $latestRelease = Invoke-RestMethod -Uri "https://api.github.com/repos/gohugoio/hugo/releases/latest"
    $version = $latestRelease.tag_name
    $downloadUrl = ($latestRelease.assets | Where-Object { $_.name -like "*hugo_extended*windows-amd64.zip" }).browser_download_url

    Write-Host "最新版本: $version" -ForegroundColor Green
    Write-Host "下载地址: $downloadUrl" -ForegroundColor Green

    # 创建临时目录
    $tempDir = "$env:TEMP\hugo-install"
    $zipFile = "$tempDir\hugo.zip"
    $extractDir = "$tempDir\hugo"

    New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
    New-Item -ItemType Directory -Path $extractDir -Force | Out-Null

    # 下载
    Write-Host "正在下载 Hugo Extended..." -ForegroundColor Green
    Invoke-WebRequest -Uri $downloadUrl -OutFile $zipFile

    # 解压
    Write-Host "正在解压..." -ForegroundColor Green
    Expand-Archive -Path $zipFile -DestinationPath $extractDir -Force

    # 安装到系统目录
    $installDir = "$env:ProgramFiles\Hugo"
    New-Item -ItemType Directory -Path $installDir -Force | Out-Null

    Copy-Item "$extractDir\hugo.exe" -Destination "$installDir\hugo.exe" -Force

    # 添加到 PATH
    $currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
    if ($currentPath -notlike "*$installDir*") {
        Write-Host "正在添加到系统 PATH..." -ForegroundColor Green
        [Environment]::SetEnvironmentVariable("Path", "$currentPath;$installDir", "Machine")
        $env:Path = "$env:Path;$installDir"
    }

    # 清理临时文件
    Remove-Item $tempDir -Recurse -Force

    Write-Host "✅ Hugo Extended 手动安装成功!" -ForegroundColor Green
    Write-Host "`n验证安装:" -ForegroundColor Cyan
    & "$installDir\hugo.exe" version

    Write-Host "`n🎉 安装完成!" -ForegroundColor Green
    Write-Host "重启终端或重新打开 PowerShell 后即可使用 'hugo' 命令" -ForegroundColor Yellow

} catch {
    Write-Host "`n❌ 手动安装失败!" -ForegroundColor Red
    Write-Host "请按照以下步骤手动安装:" -ForegroundColor Yellow
    Write-Host "1. 访问 https://github.com/gohugoio/hugo/releases/latest" -ForegroundColor White
    Write-Host "2. 下载 hugo_extended_*_windows-amd64.zip" -ForegroundColor White
    Write-Host "3. 解压到 C:\Hugo\ 目录" -ForegroundColor White
    Write-Host "4. 将 C:\Hugo\ 添加到系统 PATH 环境变量" -ForegroundColor White
    Write-Host "5. 重启终端后运行 'hugo version' 验证" -ForegroundColor White
}

Write-Host "`n安装完成后，你可以运行以下命令开始使用:" -ForegroundColor Cyan
Write-Host "hugo version          # 验证安装" -ForegroundColor White
Write-Host "hugo new site myblog  # 创建新站点" -ForegroundColor White
Write-Host "hugo server           # 启动开发服务器" -ForegroundColor White