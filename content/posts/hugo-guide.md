---
title: "Hugo 博客搭建指南"
date: 2024-01-02T00:00:00+08:00
draft: false
description: "详细介绍如何使用 Hugo + PaperMod 主题搭建个人博客"
tags: ["Hugo", "教程", "博客搭建", "PaperMod"]
categories: ["技术"]
---

# Hugo 博客搭建完整指南

本文将详细介绍如何从零开始搭建一个现代化的个人博客。

## 准备工作

### 1. 安装 Hugo Extended

```bash
# Windows (使用 winget)
winget install Hugo.Hugo.Extended

# 验证安装
hugo version
```

### 2. 创建新站点

```bash
hugo new site myblog
cd myblog
```

## 主题配置

### 安装 PaperMod 主题

```bash
git submodule add --depth=1 https://github.com/adityatelange/hugo-PaperMod.git themes/PaperMod
```

### 配置 hugo.toml

```toml
baseURL = "https://yourdomain.com"
title = "我的博客"
theme = "PaperMod"
languageCode = "zh-cn"

[params]
defaultTheme = "auto"
ShowReadingTime = true
ShowShareButtons = true
ShowPostNavLinks = true
```

## 内容创建

### 创建第一篇文章

```bash
hugo new posts/my-first-post.md
```

### 文章模板

```markdown
---
title: "我的第一篇文章"
date: 2024-01-01T00:00:00+08:00
draft: false
tags: ["标签1", "标签2"]
categories: ["分类"]
---

这里是文章内容...
```

## 本地预览

```bash
# 启动开发服务器（包含草稿）
hugo server -D

# 访问 http://localhost:1313
```

## 部署到 GitHub Pages

### 1. 创建 GitHub Actions 工作流

```yaml
# .github/workflows/hugo.yml
name: Deploy Hugo site to Pages

on:
  push:
    branches: ["main"]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          submodules: recursive

      - name: Setup Hugo
        uses: peaceiris/actions-hugo@v2
        with:
          hugo-version: 'latest'
          extended: true

      - name: Build
        run: hugo --minify

      - name: Deploy
        uses: peaceiris/actions-gh-pages@v3
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./public
```

### 2. 配置 GitHub Pages

1. 推送代码到 GitHub 仓库
2. 在仓库设置中启用 GitHub Pages
3. 选择 `gh-pages` 分支作为源

## 高级配置

### 多语言支持

```toml
[languages]
  [languages.zh-cn]
    languageName = "中文"
    weight = 1
  [languages.en]
    languageName = "English"
    weight = 2
```

### 搜索功能

```toml
[outputs]
  home = ["HTML", "RSS", "JSON"]
```

### 自定义域名

在 `static/` 目录下创建 `CNAME` 文件：

```
yourdomain.com
```

## 常用命令

```bash
# 创建新文章
hugo new posts/article-name.md

# 本地预览
hugo server -D

# 构建生产版本
hugo --minify

# 查看帮助
hugo help
```

## 性能优化

- 启用 minify
- 优化图片格式
- 使用 CDN
- 启用缓存

---

这样就完成了一个功能完整的 Hugo 博客搭建！🎉