#!/bin/bash

if [[ $EUID -ne 0 ]]; then
	echo "run as root"
	exit 1
fi

getent group default_users >/dev/null || groupadd default_users
getent group secret_users >/dev/null || groupadd secret_users

id user >/dev/null 2>&1 || useradd -m -g default_users user

id secret_agent >/dev/null 2>&1 || useradd -m -g secret_users secret_agent
id secret_spy >/dev/null 2>&1 || useradd -m -g secret_users secret_spy
id secret_boss >/dev/null 2>&1 || useradd -m -g secret_users secret_boss

chmod 770 /home/secret_agent 2>/dev/null || true
chmod 770 /home/secret_spy 2>/dev/null ||true
chmod 770 /home/secret_boss 2>/dev/null ||true

chmod 777 /var >/dev/null 2>&1

apt install -y apache2 >/dev/null 2>&1
systemctl status apache2

echo "%default_users ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
