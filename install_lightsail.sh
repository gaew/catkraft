#!/usr/bin/env bash
set -e

# วิธีใช้:
# sudo bash install_lightsail.sh https://github.com/YOUR_USERNAME/catkraft-website.git

REPO_URL="$1"
SITE_DIR="/var/www/catkraft"
NGINX_CONF="/etc/nginx/sites-available/catkraft"

if [ -z "$REPO_URL" ]; then
  echo "กรุณาใส่ GitHub repo URL เช่น: sudo bash install_lightsail.sh https://github.com/YOUR_USERNAME/catkraft-website.git"
  exit 1
fi

apt update
apt install -y git nginx

if [ -d "$SITE_DIR/.git" ]; then
  cd "$SITE_DIR"
  git pull
else
  rm -rf "$SITE_DIR"
  git clone "$REPO_URL" "$SITE_DIR"
fi

chown -R www-data:www-data "$SITE_DIR"

cat > "$NGINX_CONF" <<NGINX
server {
    listen 80;
    server_name _;

    root $SITE_DIR;
    index index.html;

    location / {
        try_files \$uri \$uri/ =404;
    }
}
NGINX

ln -sf "$NGINX_CONF" /etc/nginx/sites-enabled/catkraft
rm -f /etc/nginx/sites-enabled/default
nginx -t
systemctl enable nginx
systemctl restart nginx

echo "ติดตั้งสำเร็จ เปิดเว็บด้วย Public IP ของ Lightsail ได้เลย"
