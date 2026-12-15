#!/usr/bin/env bash
set -euo pipefail
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get upgrade -y
sudo apt-get install -y apache2 mysql-server php libapache2-mod-php php-mysql   php-curl php-gd php-mbstring php-xml php-zip unzip curl
sudo systemctl enable --now apache2
sudo systemctl enable --now mysql
sudo ufw allow OpenSSH || true
sudo ufw allow 80/tcp || true
sudo ufw allow 443/tcp || true
echo "LAMP packages installed. Configure the database and WordPress next."
