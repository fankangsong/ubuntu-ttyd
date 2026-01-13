#!/bin/bash

set -e  # 遇到错误立即退出

# 配置项
IMAGE_NAME="ubuntu-ttyd"      # 替换为你的镜像名，例如 myapp
VERSION_FILE="./VERSION"          # 存储当前版本号的文件（格式：0.0.0）
DOCKERFILE_PATH="./Dockerfile"    # Dockerfile 路径

# 检查 VERSION 文件是否存在，若不存在则初始化为 0.0.0
if [ ! -f "$VERSION_FILE" ]; then
    echo "0.0.0" > "$VERSION_FILE"
    echo "Initialized version file to 0.0.0"
fi

# 读取当前版本（纯数字格式）
CURRENT_VERSION=$(cat "$VERSION_FILE" | tr -d '[:space:]')

# 验证版本格式是否为 X.Y.Z
if ! [[ $CURRENT_VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Error: Invalid version format in $VERSION_FILE. Expected format: X.Y.Z (e.g., 1.2.3)"
    exit 1
fi

# 解析主版本、次版本、修订号
IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT_VERSION"

# 自增修订号（patch）
NEW_PATCH=$((PATCH + 1))
NEW_VERSION="${MAJOR}.${MINOR}.${NEW_PATCH}"

# 写入新版本号（不带 v）
echo "$NEW_VERSION" > "$VERSION_FILE"
echo "Bumping version: $CURRENT_VERSION → $NEW_VERSION"

# 构建 Docker 镜像（带具体版本和 latest 两个 tag）
echo "Building Docker image: $IMAGE_NAME:$NEW_VERSION"
docker build -t "$IMAGE_NAME:$NEW_VERSION" -f "$DOCKERFILE_PATH" .

echo "Tagging as latest"
docker tag "$IMAGE_NAME:$NEW_VERSION" "$IMAGE_NAME:latest"

echo "✅ Build completed. New version: $NEW_VERSION"