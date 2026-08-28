#!/bin/bash

# Script để build và push Docker image lên GitHub Container Registry (GHCR)

# Cấu hình
IMAGE_NAME="demo-ghcr"
VERSION="0.0.1-SNAPSHOT"
GITHUB_USERNAME="your-github-username"  # Thay bằng username GitHub của bạn
GHCR_REGISTRY="ghcr.io"

# Full image name
FULL_IMAGE_NAME="${GHCR_REGISTRY}/${GITHUB_USERNAME}/${IMAGE_NAME}:${VERSION}"
LATEST_IMAGE_NAME="${GHCR_REGISTRY}/${GITHUB_USERNAME}/${IMAGE_NAME}:latest"

echo "=========================================="
echo "Building Docker image..."
echo "=========================================="

# Build Docker image
docker build -t ${FULL_IMAGE_NAME} -t ${LATEST_IMAGE_NAME} .

if [ $? -eq 0 ]; then
    echo "=========================================="
    echo "Build thành công!"
    echo "Image: ${FULL_IMAGE_NAME}"
    echo "=========================================="
else
    echo "Build thất bại!"
    exit 1
fi

echo ""
echo "=========================================="
echo "Đăng nhập vào GHCR..."
echo "=========================================="
echo "Chạy lệnh sau để đăng nhập (cần GitHub Personal Access Token với quyền write:packages):"
echo "docker login ${GHCR_REGISTRY} -u ${GITHUB_USERNAME}"
echo ""
read -p "Đã đăng nhập xong? (y/n): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "=========================================="
    echo "Pushing image lên GHCR..."
    echo "=========================================="

    # Push cả 2 tags
    docker push ${FULL_IMAGE_NAME}
    docker push ${LATEST_IMAGE_NAME}

    if [ $? -eq 0 ]; then
        echo "=========================================="
        echo "Push thành công!"
        echo "Image có thể pull bằng lệnh:"
        echo "docker pull ${FULL_IMAGE_NAME}"
        echo "hoặc:"
        echo "docker pull ${LATEST_IMAGE_NAME}"
        echo "=========================================="
    else
        echo "Push thất bại!"
        exit 1
    fi
else
    echo "Hủy push image."
    exit 0
fi
