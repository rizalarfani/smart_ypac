# Smart YPAC - Aplikasi Pembayaran SPP

Smart YPAC adalah sistem manajemen dan aplikasi pembayaran SPP digital yang dirancang khusus untuk Yayasan Pembinaan Anak Cacat (YPAC) Semarang. Aplikasi ini mempermudah orang tua/wali murid dalam melakukan transaksi pembayaran, memantau riwayat tagihan, serta membantu pihak administrasi sekolah dalam mengelola pembukuan secara transparan dan efisien.

Sistem ini dibangun menggunakan arsitektur _cross-platform_ dengan aplikasi _mobile_ berbasis **Flutter** serta sistem _backend_ dan _admin panel_ berbasis **PHP CodeIgniter 3** dan database **MySQL**.

---

## 🚀 Fitur Utama

### Aplikasi Mobile (Orang Tua / Wali Murid)

- **Informasi Tagihan Real-time:** Memantau detail tagihan SPP bulanan maupun iuran sukarela lainnya secara langsung.
- **Riwayat Pembayaran:** Menyimpan dan menampilkan seluruh rekaman transaksi yang telah diverifikasi secara kronologis.
- **Notifikasi Otomatis:** Integrasi dengan sistem pengingat untuk tagihan baru maupun konfirmasi pembayaran sukses.
- **Unduh Bukti Bayar:** Fitur untuk mengunduh tanda terima pembayaran digital langsung dari aplikasi.

---

## 🛠️ Arsitektur & Teknologi

- **Frontend (Mobile App):** Flutter SDK (Modern Target SDK 34, Android 13+) / Dart
- **Backend & API:** PHP 8.3+ / CodeIgniter 3 (Restful API Architecture)
- **Database:** MySQL / MariaDB
- **Web Server:** Nginx / Apache configured with secure reverse proxy

---

## 📦 Rilis Android (GitHub Actions)

Workflow [`android-release.yml`](.github/workflows/android-release.yml) berjalan setiap ada merge/push ke `main` (atau manual lewat **Actions → Android Release → Run workflow**). Hasilnya file `.aab` bertanda tangan yang dilampirkan ke **GitHub Release**. Upload ke Play Console dilakukan manual.

### Secret yang dibutuhkan

Isi di **Settings → Secrets and variables → Actions**:

| Secret | Isi |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | File keystore (upload key) dalam bentuk base64 |
| `ANDROID_KEYSTORE_PASSWORD` | `storePassword` di `android/key.properties` |
| `ANDROID_KEY_ALIAS` | `keyAlias` di `android/key.properties` |
| `ANDROID_KEY_PASSWORD` | `keyPassword` di `android/key.properties` |

Menyalin keystore sebagai base64 (macOS):

```bash
base64 -i path/ke/keystore.jks | pbcopy
```

### Cara merilis

1. Naikkan `version:` di `pubspec.yaml`, misalnya `1.1.6+14` menjadi `1.1.7+15`. Angka setelah `+` (versionCode) harus lebih besar dari yang sudah ada di Play Console.
2. Merge ke `main`.
3. Unduh `.aab` dari halaman **Releases**, lalu upload ke Play Console.

Jika Release untuk versi tersebut sudah ada, build dilewati.

Workflow memakai Flutter `3.38.10`. Jika Flutter di komputer di-upgrade, ubah juga `FLUTTER_VERSION` di workflow.
