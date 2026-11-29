# openvps-scripts

سكريبتات تجهيز سريعة لسيرفرات Ubuntu/Debian — جاهزة للنسخ والتشغيل على أي VPS من [OpenVPS](https://openvps.dev) أو غيره.

Quick setup scripts for Ubuntu/Debian servers. Copy, review, run.

> ⚠️ اقرأ أي سكريبت قبل تشغيله بصلاحيات root. هذه السكريبتات تعدّل النظام.
> Always review a script before running it as root. These scripts modify your system.

## السكريبتات / Scripts

| السكريبت | ماذا يفعل |
|---|---|
| [`install-docker.sh`](install-docker.sh) | تثبيت Docker Engine من المستودع الرسمي + تشغيل حاوية اختبار |
| [`install-node.sh`](install-node.sh) | تثبيت Node.js LTS من NodeSource |
| [`setup-nginx.sh`](setup-nginx.sh) | تثبيت Nginx وفتح المنافذ وإنشاء موقع جاهز للتعديل |
| [`harden-server.sh`](harden-server.sh) | حماية أساسية: جدار ناري UFW + Fail2ban + تحديثات تلقائية |

## الاستخدام / Usage

```bash
# مثال / example
curl -fsSL https://raw.githubusercontent.com/OpenVPS/openvps-scripts/main/install-docker.sh -o install-docker.sh
less install-docker.sh        # راجع المحتوى أولًا / review first
sudo bash install-docker.sh
```

## ملاحظات / Notes

- مُختبرة على Ubuntu 22.04/24.04 وDebian 12. Tested on Ubuntu 22.04/24.04 and Debian 12.
- كل سكريبت يعمل بشكل مستقل. Each script is standalone.
- المساهمة مرحّب بها — Contributions welcome.

## الرخصة / License

[MIT](LICENSE)
