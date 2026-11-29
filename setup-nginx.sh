#!/usr/bin/env bash
# setup-nginx.sh — تثبيت Nginx وفتح منافذ الويب وإنشاء موقع افتراضي جاهز للتعديل
# Installs Nginx, opens web ports in UFW, and creates a starter site config.
# الاستخدام / usage: sudo bash setup-nginx.sh [your-domain.com]
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "شغّل السكريبت بصلاحيات root: sudo bash $0" >&2
  exit 1
fi

DOMAIN="${1:-example.com}"   # مرّر نطاقك كمعامل أول / pass your domain as the first argument

echo "==> تثبيت Nginx / Installing Nginx"
apt-get update -y
apt-get install -y nginx ufw

echo "==> فتح المنافذ في الجدار الناري / Allowing web ports in UFW"
ufw allow 'Nginx Full' || true

echo "==> إنشاء ملفات الموقع / Creating the site root"
SITE_ROOT="/var/www/$DOMAIN/html"
mkdir -p "$SITE_ROOT"
cat > "$SITE_ROOT/index.html" <<HTML
<!doctype html>
<html lang="ar" dir="rtl">
<head><meta charset="utf-8"><title>$DOMAIN</title></head>
<body><h1>الموقع يعمل ✅</h1><p>Hosted on an OpenVPS server.</p></body>
</html>
HTML

echo "==> إنشاء إعداد الموقع / Writing the server block"
cat > "/etc/nginx/sites-available/$DOMAIN" <<NGINX
server {
    listen 80;
    server_name $DOMAIN www.$DOMAIN;
    root $SITE_ROOT;
    index index.html;

    location / {
        try_files \$uri \$uri/ =404;
    }
}
NGINX
ln -sf "/etc/nginx/sites-available/$DOMAIN" "/etc/nginx/sites-enabled/$DOMAIN"

nginx -t
systemctl reload nginx

echo "تم بنجاح ✅ / Done. أضف سجل A للنطاق $DOMAIN يشير إلى عنوان السيرفر، ثم فعّل HTTPS:"
echo "  sudo apt install certbot python3-certbot-nginx && sudo certbot --nginx -d $DOMAIN"
