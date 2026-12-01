#!/bin/bash

# 宝塔面板快捷配置脚本（修改用户名、密码、端口、安全入口）

set -euo pipefail

show_usage() {
    cat << EOF
用法: $0 <新用户名> <新密码> <新端口> <新安全入口>

示例:
    $0 myadmin 'MyStr0ng!Pass' 28888 myentry
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    show_usage
    exit 0
fi

if [[ $# -lt 4 ]]; then
    echo "错误: 参数不足，必须依次提供用户名、密码、端口和安全入口" >&2
    show_usage >&2
    exit 1
fi

if [[ $EUID -ne 0 ]]; then
    echo "错误: 请使用 root 权限运行此脚本" >&2
    exit 1
fi

if ! command -v bt &> /dev/null; then
    echo "错误: 未检测到 bt 命令，请确认已安装宝塔面板" >&2
    exit 1
fi

NEW_USERNAME="$1"
NEW_PASSWORD="$2"
NEW_PORT="$3"
NEW_ENTRY="$4"

if ! [[ "$NEW_PORT" =~ ^[0-9]+$ ]] || (( NEW_PORT < 1 || NEW_PORT > 65535 )); then
    echo "错误: 端口必须为 1-65535 之间的整数: $NEW_PORT" >&2
    exit 1
fi

# 检查并安装 expect 工具（兼容 Debian/Ubuntu 与 CentOS/RHEL）
install_expect() {
    echo "检查 expect 是否已安装..."
    if command -v expect &> /dev/null; then
        echo "expect 已安装"
        return 0
    fi

    echo "正在安装 expect 工具..."
    if command -v apt-get &> /dev/null; then
        DEBIAN_FRONTEND=noninteractive apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y expect
    elif command -v dnf &> /dev/null; then
        dnf install -y expect
    elif command -v yum &> /dev/null; then
        yum install -y expect
    else
        echo "错误: 未找到支持的包管理器 (apt-get/dnf/yum)，请手动安装 expect" >&2
        exit 1
    fi
    echo "expect 安装成功"
}

install_expect

# 通过环境变量传参给 expect，避免密码/入口包含特殊字符时被 Shell 或 Tcl 误解析
export NEW_USERNAME NEW_PASSWORD NEW_PORT NEW_ENTRY

expect << 'EOF'
set timeout 30

spawn bt
expect "请输入命令编号"
send -- "6\r"
expect "请输入新的面板用户名"
send -- "$env(NEW_USERNAME)\r"
expect eof

spawn bt
expect "请输入命令编号"
send -- "5\r"
expect "请输入新的面板密码"
send -- "$env(NEW_PASSWORD)\r"
expect eof

spawn bt
expect "请输入命令编号"
send -- "8\r"
expect "请输入新的面板端口"
send -- "$env(NEW_PORT)\r"
expect eof

spawn bt
expect "请输入命令编号"
send -- "28\r"
expect "请输入新的安全入口名称"
send -- "$env(NEW_ENTRY)\r"
expect eof
EOF

# 重启面板服务
/etc/init.d/bt restart
