#!/bin/bash
cd /var/www/blog
echo "[$(date)] 开始部署..."

# 拉取最新代码
git pull origin master 2>&1 || echo "git pull 失败，使用本地版本"

# 更新 submodule（主题）
git submodule update --init --recursive 2>&1

# 构建
echo "构建 Hugo..."
hugo --minify 2>&1

# 部署到 wwwroot
echo "复制到 wwwroot..."
rm -rf /www/wwwroot/blog/*
cp -r public/* /www/wwwroot/blog/

echo "[$(date)] 部署完成！"
