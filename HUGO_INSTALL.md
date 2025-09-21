# Hugo Extended 安装指南

## 快速安装

### 方法 1: 一键安装脚本（推荐）
在 PowerShell 中运行以下命令：
```powershell
# 以管理员身份运行 PowerShell，然后执行：
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\install-hugo-extended.ps1
```

### 方法 2: 使用包管理器

#### Winget (Windows 10/11)
```cmd
winget install Hugo.Hugo.Extended
```

#### Chocolatey
```cmd
choco install hugo-extended
```

#### Scoop
```cmd
scoop install hugo-extended
```

### 方法 3: 手动安装
1. 访问 [Hugo Releases](https://github.com/gohugoio/hugo/releases/latest)
2. 下载 `hugo_extended_*_windows-amd64.zip`
3. 解压到 `C:\Hugo\`
4. 将 `C:\Hugo\` 添加到系统 PATH
5. 重启终端

## 验证安装
```bash
hugo version
```

应该看到类似输出：
```
hugo v0.xxx.x-xxxxxxxxx+extended windows/amd64 BuildDate=xxx
```

确保输出中包含 `+extended`，这表示安装了扩展版本。

## 开始使用

安装完成后，你可以：

1. **创建新站点**：
   ```bash
   hugo new site myblog
   cd myblog
   ```

2. **启动开发服务器**：
   ```bash
   hugo server -D
   ```

3. **构建静态文件**：
   ```bash
   hugo --minify
   ```

## 故障排除

### 如果命令未找到
- 确保 Hugo 可执行文件在 PATH 中
- 重启终端或命令提示符
- 检查环境变量设置

### 如果不是 Extended 版本
- 卸载当前版本
- 重新下载并安装 Extended 版本

### PowerShell 执行策略错误
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```