#!/bin/bash
# Hugging Face Spaces 一键部署 campus_network_unlock
# 无需 root 权限

set -e

echo "=== Step 1: 尝试自动化安装 ==="
if command -v curl >/dev/null 2>&1; then
    if curl -fsSL https://raw.githubusercontent.com/nieaowei/campus_network_unlock/master/install.sh | bash; then
        echo "自动化安装成功 ✅"
        exit 0
    else
        echo "自动化安装失败，尝试手动部署..."
    fi
elif command -v wget >/dev/null 2>&1; then
    if wget -qO- https://raw.githubusercontent.com/nieaowei/campus_network_unlock/master/install.sh | bash; then
        echo "自动化安装成功 ✅"
        exit 0
    else
        echo "自动化安装失败，尝试手动部署..."
    fi
else
    echo "curl 或 wget 都不可用，无法下载脚本"
    exit 1
fi

echo "=== Step 2: 检查 git 是否可用 ==="
if ! command -v git >/dev/null 2>&1; then
    echo "git 不可用，尝试使用 Python 克隆项目..."
    if command -v python3 >/dev/null 2>&1; then
        python3 - <<'EOF'
import subprocess
subprocess.run(["python3", "-m", "pip", "install", "--user", "gitpython"])
from git import Repo
Repo.clone_from("https://github.com/nieaowei/campus_network_unlock.git", "campus_network_unlock")
EOF
    else
        echo "Python3 不可用，无法克隆项目"
        exit 1
    fi
else
    echo "git 可用，使用 git 克隆项目..."
    git clone https://github.com/nieaowei/campus_network_unlock.git
fi

echo "=== Step 3: 进入项目目录并执行安装 ==="
cd campus_network_unlock
chmod +x install.sh

if ./install.sh; then
    echo "手动部署成功 ✅"
else
    echo "手动部署失败 ❌ 请检查环境或手动执行 ./install.sh"
    exit 1
fi

echo "=== 部署完成 ==="
