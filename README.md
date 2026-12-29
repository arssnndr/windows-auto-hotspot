# Windows Auto Hotspot

Otomatisasi Mobile Hotspot Windows saat terhubung ke WiFi.

## Cara Install
1. Jalankan `install.ps1` di PowerShell (bisa tanpa Admin, atau sebagai Administrator jika perlu).
2. Script ini membuat Scheduled Task `AutoEnableHotspot` untuk mendeteksi event koneksi WiFi (Event ID 8001).

## Struktur
- `enable_hotspot.ps1`: Script PowerShell untuk mengaktifkan hotspot.
- `install.ps1`: Installer Scheduled Task via `schtasks`.
