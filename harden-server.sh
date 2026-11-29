#!/usr/bin/env bash
# harden-server.sh — حماية أساسية لسيرفر جديد: UFW + Fail2ban + تحديثات تلقائية
# Basic hardening for a fresh server: UFW firewall, Fail2ban, automatic security updates.
# الاستخدام / usage: sudo bash harden-server.sh [ssh-port]
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "شغّل السكريبت بصلاحيات root: sudo bash $0" >&2
  exit 1
fi

SSH_PORT="${1:-22}"   # مرّر منفذ SSH لو غيّرته / pass your SSH port if you changed it

echo "==> تثبيت الحزم / Installing packages"
apt-get update -y
apt-get install -y ufw fail2ban unattended-upgrades

echo "==> ضبط الجدار الناري / Configuring UFW"
ufw default deny incoming
ufw default allow outgoing
ufw allow "$SSH_PORT"/tcp comment 'SSH'
ufw allow 80/tcp comment 'HTTP'
ufw allow 443/tcp comment 'HTTPS'
# --force: تفعيل بدون سؤال تفاعلي / enable non-interactively
ufw --force enable

echo "==> تفعيل Fail2ban لحماية SSH / Enabling Fail2ban for SSH"
cat > /etc/fail2ban/jail.local <<JAIL
[sshd]
enabled = true
port = $SSH_PORT
maxretry = 5
bantime = 1h
JAIL
systemctl enable --now fail2ban
systemctl restart fail2ban

echo "==> تفعيل التحديثات الأمنية التلقائية / Enabling automatic security updates"
dpkg-reconfigure -f noninteractive unattended-upgrades || true

echo "تم بنجاح ✅ / Done."
echo "تنبيه مهم: لا تعطّل دخول كلمة المرور في SSH قبل التأكد أن مفاتيح SSH تعمل، وإلا ستفقد الوصول للسيرفر."
echo "Important: do not disable SSH password login before verifying key-based login works."
