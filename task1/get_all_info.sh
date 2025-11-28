#!/bin/bash

if [[ $EUID -ne 0 ]]; then
	echo "Run as root"
	exit 1
fi

INFO_FILE="info"

> "$INFO_FILE"

echo "=== Installed packages ===" >> "$INFO_FILE"
dpkg -l >> "$INFO_FILE"

echo -e "\n=== Running processes ===" >> "$INFO_FILE"
ps aux >> "$INFO_FILE"

echo -e "\n=== Open ports ===" >> "$INFO_FILE"
ss -tuln | grep -E 'LISTEN|UNCONN' >> "$INFO_FILE"

apt update -y >/dev/null 2>&1
apt install -y cowsay sl >/dev/null 2>&1

echo -e "\n=== Kernel version ===" >> "$INFO_FILE"
uname -r >> "$INFO_FILE"

echo -e "\n=== OS version ===" >> "$INFO_FILE"
cat /etc/os-release >> "$INFO_FILE"

tar -cf OS_RESULTS.tar "$INFO_FILE"
