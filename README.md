# 202513430038-T4
Repo Grup 4a# 📱 Safe Button App

## 📄 Deskripsi Proyek
**Safe Button App** adalah aplikasi mobile berbasis Android yang dirancang untuk membantu pengguna dalam kondisi darurat. Aplikasi ini memungkinkan pengguna mengirimkan **pesan darurat berisi lokasi (alamat atau koordinat GPS)** ke **nomor telepon tujuan** yang telah ditentukan sebelumnya.

Lokasi pengguna diambil secara **real-time menggunakan GPS** pada perangkat Android, kemudian dikirimkan dalam bentuk pesan darurat yang dapat menyertakan **tautan Google Maps**, sehingga penerima dapat mengetahui posisi pengguna secara akurat.

Aplikasi ini dikembangkan **menggunakan Firebase** untuk autentikasi user, dan memanfaatkan **penyimpanan lokal (SharedPreferences)** untuk menyimpan nomor darurat pengguna.

---

## 🎯 Tujuan Aplikasi
- Membantu pengguna dalam situasi darurat
- Mempermudah pengiriman lokasi pengguna ke kontak darurat
- Meningkatkan keamanan dan keselamatan pengguna
- Menerapkan konsep Location-Based Service (LBS) pada aplikasi mobile

---

## ✨ Fitur Utama
- Tombol Darurat (Safe Button)
- Pengambilan lokasi GPS secara real-time
- Pengiriman pesan darurat ke nomor tujuan
- Penyimpanan nomor darurat secara lokal
- Autentikasi User yaitu Login dan Register

---

## 🧠 Teknologi yang Digunakan
- **Bahasa Pemrograman:** Dart
- **Platform:** Android
- **Location Service:** GPS (Fused Location Provider)
- **Penyimpanan Lokal:** SharedPreferences
- **Penyimpanan Cloud:** Firebase
- **Build System:** Gradle (Kotlin DSL)

---

## 📂 Struktur Proyek
app
├── src
│ └── main
│ ├── java/com/example/safebutton
│ │ ├── MainActivity.kt
│ │ └── SettingsActivity.kt
│ ├── res
│ │ └── layout
│ │ ├── activity_main.xml
│ │ └── activity_settings.xml
│ └── AndroidManifest.xml
└── build.gradle.kts

---

## 🛠️ Persyaratan Sistem
- Android Studio versi terbaru
- Android SDK minimal API 23
- Emulator atau perangkat Android
- Install Flutter dan Extension
- Izin akses lokasi (Location Permission)

---

## 🚀 Cara Instalasi dan Menjalankan Aplikasi
1. Clone repository:
   ```bash
   git clone https://github.com/ipaddr/202513430038-T4.git
2. Buka Android Studio jika ingin menggunakan Emulator Android Studio

3. Jika ingin menggunakan Device HP, koneksikan hp dengan laptop

4. Buka folder repo pada terminal, lalu jalankan "flutter run"

5. Berikan izin akses lokasi saat aplikasi dijalankan

NB: "Harus menginstall flutter terlebih dahulu sebelum menjalankan aplikasi"

## 📲 Cara Menggunakan Aplikasi
1. Buka aplikasi Safe Button App

2. Login terlebih dahulu sebelum akses aplikasi

3. Jika belum memiliki akun, maka register akun terlebih dahulu

4. Setelah login, atur nomor darurat melalui menu Settings

5. Tekan tombol ""Tombol Darurat""

6. Aplikasi akan mengambil lokasi GPS pengguna

7. Lokasi dikirim ke nomor tujuan dalam bentuk pesan darurat

## 🔐 Permission yang Digunakan
Permission	Fungsi
ACCESS_FINE_LOCATION	Mengambil lokasi GPS pengguna

## 💾 Penyimpanan Data
Aplikasi menggunakan SharedPreferences untuk menyimpan data berikut:

Key	Keterangan
emergency_number	Nomor telepon darurat

dan Aplikasi juga menggunakan Firebase untuk menyimpan autentikasi user untuk login

## 🔮 Pengembangan Selanjutnya
Integrasi pengiriman SMS otomatis

Integrasi WhatsApp

Penambahan tampilan peta (Google Maps)

Mode background service

Pengembangan versi Flutter

## 📄 Lisensi
Proyek ini dibuat untuk keperluan akademik dan pembelajaran.
Bebas digunakan dan dikembangkan lebih lanjut.

## 👤 Pengembang
Nama: Fajar Aulia Pratama

NIM: 23346007

Repository:
https://github.com/ipaddr/202513430038-T4