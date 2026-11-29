#!/usr/bin/env bash
# install-docker.sh — تثبيت Docker Engine من المستودع الرسمي على Ubuntu/Debian
# Installs Docker Engine from the official repository.
# الاستخدام / usage: sudo bash install-docker.sh
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "شغّل السكريبت بصلاحيات root: sudo bash $0" >&2
  exit 1
fi

echo "==> تحديث الحزم وتثبيت المتطلبات / Installing prerequisites"
apt-get update -y
apt-get install -y ca-certificates curl gnupg

echo "==> إضافة مفتاح Docker الرسمي / Adding Docker's official GPG key"
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/$(. /etc/os-release && echo "$ID")/gpg \
  -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

echo "==> إضافة المستودع / Adding the repository"
. /etc/os-release
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
https://download.docker.com/linux/$ID $VERSION_CODENAME stable" \
  > /etc/apt/sources.list.d/docker.list

echo "==> تثبيت Docker / Installing Docker"
apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "==> اختبار التثبيت / Verifying the install"
docker run --rm hello-world

echo "تم بنجاح ✅ / Done. شغّل الحاويات بدون sudo هكذا: sudo usermod -aG docker \$USER ثم سجّل دخول من جديد."
