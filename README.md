# ARUS KAS untuk Android by Om Suyut

Aplikasi pembukuan sederhana (halaman web yang dibungkus WebView layar penuh).
Dirancang untuk Samsung Galaxy A54 5G (One UI 9.0, Android 17), minimal Android 10.

## Cara membuat file APK

### Cara 1: GitHub (tanpa memasang apa pun di komputer)
1. Buat repositori baru di GitHub, lalu unggah seluruh isi folder ini ke cabang `main`.
2. Buka tab **Actions**, pilih **Build APK**, klik **Run workflow**.
3. Setelah selesai (sekitar 3 sampai 5 menit), unduh artefak **aruskas-apk**, ekstrak, dan ambil `app-debug.apk`.

### Cara 1b: Dari ponsel dengan Termux (satu perintah)
1. Pasang Termux dari F-Droid atau GitHub resminya (versi Google Play sudah usang).
2. Buat repositori kosong di GitHub, lalu buat token dengan izin `repo` dan `workflow`.
3. Simpan `ArusKas-Android.zip` di folder Download, lalu di Termux:

```
pkg install -y unzip git
termux-setup-storage
cd ~ && unzip ~/storage/downloads/ArusKas-Android.zip && cd ArusKas
sh kirim-ke-github.sh USERNAME NAMA_REPO TOKEN
```

4. Buka tab **Actions** di repositori, tunggu build selesai, lalu unduh artefak **aruskas-apk**.

### Cara 2: Android Studio
1. Buka folder ini dengan Android Studio (versi terbaru) dan tunggu Gradle sync.
2. Menu **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
3. File ada di `app/build/outputs/apk/debug/app-debug.apk`.

## Memasang di Galaxy A54
1. Kirim `app-debug.apk` ke ponsel (kabel, Drive, atau Bluetooth) lalu ketuk filenya.
2. Jika diminta, izinkan **Pasang aplikasi tidak dikenal** untuk aplikasi yang Anda pakai membukanya.
3. Jika pemasangan diblokir, matikan **Auto Blocker** di Pengaturan > Keamanan dan privasi, lalu coba lagi.

## Catatan teknis
- `compileSdk` dan `targetSdk` 36. Aplikasi berjalan normal di Android 17.
  Saat Android Gradle Plugin 9.4 atau lebih baru dipakai, naikkan keduanya ke 37 di `app/build.gradle`.
- Tanpa izin INTERNET. Semua data (akun dan transaksi) tersimpan di penyimpanan aplikasi pada ponsel.
  Menghapus aplikasi menghapus datanya.
- Setelah masuk, akun tetap aktif sampai Anda menekan **Keluar**.
- Halaman web ada di `app/src/main/assets/www/index.html`.
