#!/usr/bin/env bash
# install-node.sh — تثبيت Node.js LTS من مستودع NodeSource على Ubuntu/Debian
# Installs the Node.js LTS release from NodeSource.
# الاستخدام / usage: sudo bash install-node.sh
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "شغّل السكريبت بصلاحيات root: sudo bash $0" >&2
  exit 1
fi

NODE_MAJOR="${NODE_MAJOR:-22}"   # غيّر الرقم لو أردت إصدارًا آخر / change for another major version

echo "==> إضافة مستودع NodeSource (Node.js $NODE_MAJOR.x)"
apt-get update -y
apt-get install -y ca-certificates curl gnupg
mkdir -p /etc/apt/keyrings
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key \
  | gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg
echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_$NODE_MAJOR.x nodistro main" \
  > /etc/apt/sources.list.d/nodesource.list

echo "==> تثبيت Node.js / Installing Node.js"
apt-get update -y
apt-get install -y nodejs

echo "==> الإصدارات / Versions"
node --version
npm --version

echo "تم بنجاح ✅ / Done."
