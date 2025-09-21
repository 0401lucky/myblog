# 我的博客 🌟

基于 Hugo + PaperMod 主题构建的现代化个人博客，支持中英双语，自动部署到 GitHub Pages。

![Hugo](https://img.shields.io/badge/Hugo-0.150.0-blue.svg)
![PaperMod](https://img.shields.io/badge/Theme-PaperMod-green.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)
![Build Status](https://github.com/0401lucky/myblog/workflows/Deploy%20Hugo%20site%20to%20Pages/badge.svg)

## ✨ 特性

- 🌓 **深色/浅色主题切换**
- 🔍 **全站搜索功能**
- 📱 **完全响应式设计**
- ⚡ **极速加载**
- 🏷️ **标签和分类系统**
- 📄 **中英双语支持**
- 🤖 **自动化部署**
- 📊 **SEO 优化**

## 🚀 快速开始

### 环境要求

- Hugo Extended v0.150.0+
- Git
- Node.js (可选，用于包管理)

### 安装 Hugo Extended

#### Windows

**方法 1: 使用 winget（推荐）**
```cmd
winget install Hugo.Hugo.Extended
```

**方法 2: 运行安装脚本**
```cmd
.\install-hugo.bat
```

**方法 3: 手动安装**
1. 访问 [Hugo Releases](https://github.com/gohugoio/hugo/releases/latest)
2. 下载 `hugo_extended_*_windows-amd64.zip`
3. 解压到 `C:\Hugo\`
4. 将 `C:\Hugo` 添加到系统 PATH

#### macOS
```bash
brew install hugo
```

#### Linux
```bash
# Ubuntu/Debian
sudo apt install hugo

# 或下载最新版本
wget https://github.com/gohugoio/hugo/releases/download/v0.150.0/hugo_extended_0.150.0_linux-amd64.deb
sudo dpkg -i hugo_extended_0.150.0_linux-amd64.deb
```

### 本地运行

1. **克隆仓库**
   ```bash
   git clone https://github.com/0401lucky/myblog.git
   cd myblog
   ```

2. **初始化子模块**
   ```bash
   git submodule update --init --recursive
   ```

3. **启动开发服务器**
   ```bash
   hugo server -D
   ```

4. **访问网站**

   打开浏览器访问：http://localhost:1313/myblog/

### 创建内容

#### 创建新文章
```bash
hugo new posts/my-new-post.md
```

#### 文章模板
```markdown
---
title: "文章标题"
date: 2024-01-01T00:00:00+08:00
draft: false
description: "文章描述"
tags: ["标签1", "标签2"]
categories: ["分类"]
---

这里是文章内容...
```

#### 创建页面
```bash
hugo new about.md
```

## 📦 构建与部署

### 本地构建
```bash
# 构建生产版本
hugo --minify

# 构建结果在 public/ 目录
```

### GitHub Pages 自动部署

1. **推送代码到 GitHub**
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

2. **配置 GitHub Pages**
   - 进入仓库设置页面
   - 找到 "Pages" 选项
   - 源选择 "GitHub Actions"
   - 等待构建完成

3. **访问你的网站**

   https://0401lucky.github.io/myblog/

### 其他部署选项

#### Netlify
1. 连接 GitHub 仓库
2. 构建命令：`hugo --gc --minify`
3. 发布目录：`public`
4. 自动部署配置已在 `netlify.toml` 中

#### Vercel
1. 导入 GitHub 仓库
2. 配置已在 `vercel.json` 中
3. 自动部署

#### 自定义域名
1. 修改 `static/CNAME` 文件
2. 更新 `hugo.toml` 中的 `baseURL`
3. 在域名服务商配置 DNS

## ⚙️ 配置说明

### 主要配置文件

- `hugo.toml` - Hugo 主配置文件
- `themes/PaperMod/` - PaperMod 主题
- `content/` - 内容目录
- `static/` - 静态文件目录
- `layouts/` - 自定义布局目录

### 自定义配置

#### 网站信息
```toml
# hugo.toml
baseURL = "https://yourdomain.com"
title = "你的博客标题"
```

#### 社交链接
```toml
[[params.socialIcons]]
name = "github"
url = "https://github.com/yourusername"

[[params.socialIcons]]
name = "email"
url = "mailto:your-email@example.com"
```

#### 导航菜单
```toml
[[menu.main]]
identifier = "posts"
name = "文章"
url = "/posts/"
weight = 20
```

## 📝 内容管理

### 目录结构
```
content/
├── posts/          # 博客文章
├── about.md         # 关于页面
├── archives.md      # 归档页面
└── search.md        # 搜索页面
```

### 文章组织

- **分类 (Categories)**: 用于内容的主要分组
- **标签 (Tags)**: 用于内容的细分标记
- **草稿 (Draft)**: 设置 `draft: true` 的文章不会被发布

### 多语言支持

#### 中文文章
```markdown
---
title: "中文标题"
---
```

#### 英文文章
```markdown
---
title: "English Title"
---
```

或创建 `.en.md` 后缀的文件。

## 🛠️ 开发指南

### 常用命令
```bash
# 创建新文章
hugo new posts/article-name.md

# 本地预览（包含草稿）
hugo server -D

# 本地预览（生产模式）
hugo server

# 构建静态站点
hugo

# 构建并压缩
hugo --minify

# 查看帮助
hugo help
```

### 主题自定义

1. **复制主题文件到项目**
   ```bash
   cp themes/PaperMod/layouts/index.html layouts/
   ```

2. **修改布局文件**
   ```
   layouts/
   ├── _default/
   ├── partials/
   └── index.html
   ```

3. **添加自定义 CSS**
   ```
   assets/css/extended/
   └── custom.css
   ```

### 性能优化

- ✅ 启用 minify
- ✅ 图片优化
- ✅ CDN 配置
- ✅ 缓存策略
- ✅ SEO 优化

## 🔧 故障排除

### 常见问题

**1. Hugo 命令未找到**
```bash
# 检查 Hugo 是否正确安装
hugo version

# 确保 PATH 包含 Hugo 可执行文件路径
```

**2. 主题未生效**
```bash
# 确保主题子模块正确初始化
git submodule update --init --recursive
```

**3. 本地预览空白**
```bash
# 检查 baseURL 配置
# 确保内容文件不是全部为草稿状态
```

**4. 部署后样式丢失**
```bash
# 检查 baseURL 是否正确
# 确保静态文件正确部署
```

### 日志调试
```bash
# 启用详细日志
hugo server --verbose

# 启用调试模式
hugo server --debug
```

## 📊 项目状态

- ✅ Hugo Extended 安装配置
- ✅ PaperMod 主题集成
- ✅ 中英双语支持
- ✅ 示例内容创建
- ✅ 本地开发环境
- ✅ GitHub Actions CI/CD
- ✅ 多平台部署配置
- ✅ SEO 和性能优化

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

本项目采用 [MIT License](LICENSE) 许可证。

## 🔗 相关链接

- [Hugo 官方文档](https://gohugo.io/documentation/)
- [PaperMod 主题](https://github.com/adityatelange/hugo-PaperMod)
- [GitHub Pages 文档](https://docs.github.com/en/pages)
- [在线演示](https://0401lucky.github.io/myblog/)

---

**快速启动命令：**
```bash
# 完整启动流程
git clone https://github.com/0401lucky/myblog.git
cd myblog
git submodule update --init --recursive
hugo server -D
```

🎉 **现在就开始你的博客之旅吧！**