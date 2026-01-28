# <img src="assets/ss/splash.png" width="40" /> GoldKu App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue.svg?style=for-the-badge&logo=flutter" />
  <img src="https://img.shields.io/badge/Architecture-Clean_MVVM-green.svg?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge" />
</p>

**GoldKu** adalah aplikasi investasi emas digital modern yang dirancang untuk memberikan pengalaman menabung emas yang aman, transparan, dan intuitif. Dibangun menggunakan standar industri untuk membantu Anda merencanakan masa depan keuangan dengan lebih baik melalui investasi emas.

---

## 📌 Daftar Isi
- [📸 Screenshots](#-screenshots)
- [✨ Fitur Utama](#-fitur-utama)
- [🛠️ Tech Stack](#️-tech-stack)
- [🚀 Persiapan Proyek](#-persiapan-proyek)
- [🏗️ Struktur Folder](#️-struktur-folder)
- [🛡️ Dokumentasi Teknis](#️-dokumentasi-teknis)
- [🤝 Kontribusi](#-kontribusi)
- [📜 Lisensi](#-lisensi)

---

## 📸 Screenshots

<p align="center">
  <img src="assets/ss/splash.png" width="31%" alt="Splash Screen" />
  <img src="assets/ss/onboarding.png" width="31%" alt="Onboarding" />
  <img src="assets/ss/login.png" width="31%" alt="Login" />
</p>

<p align="center">
  <img src="assets/ss/home.png" width="31%" alt="Home Screen" />
  <img src="assets/ss/porto.png" width="31%" alt="Portfolio" />
  <img src="assets/ss/buy_gold.png" width="31%" alt="Buy Gold" />
</p>

<p align="center">
  <img src="assets/ss/edukasi.png" width="31%" alt="Education" />
  <img src="assets/ss/notif.png" width="31%" alt="Notifications" />
  <img src="assets/ss/register.png" width="31%" alt="Register" />
</p>

---

## ✨ Fitur Utama

- **💹 Harga Emas Real-Time**: Pantau harga beli dan jual emas setiap saat dengan pembaruan otomatis yang akurat.
- **📈 Portofolio Digital**: Kelola aset emas Anda (Digital & Fisik) dengan perhitungan untung-rugi (Profit/Loss) secara langsung.
- **💳 Sistem Dompet (Wallet)**:
  - **Top Up**: Berbagai metode pembayaran populer (VA, E-Wallet, Retail).
  - **Transfer**: Kirim saldo antar pengguna GoldKu secara instan tanpa biaya.
  - **Penarikan**: Tarik saldo kembali ke rekening bank terdaftar dengan cepat.
- **📜 Riwayat Transaksi**: Sistem pencatatan lengkap dengan **Infinite Pagination**, filter, pencarian, dan fitur ekspor ke Excel/PDF.
- **🎯 Manajemen Target (Goals)**: Buat rencana tabungan emas untuk Pendidikan, Umroh, atau Pernikahan.
- **🔒 Keamanan Kelas Dunia**: Menggunakan Firebase Atomic Transactions dan Security Rules yang sangat ketat.
- **🌐 Multibahasa & Tema**: Mendukung Bahasa Indonesia & English, serta Dark/Light Mode.

---

## 🛠️ Tech Stack

| Komponen | Teknologi |
|----------|-----------|
| **Framework** | [Flutter](https://flutter.dev) (Cross-Platform) |
| **State Management** | [Riverpod 3](https://riverpod.dev) (Modern & Type-safe) |
| **Architecture** | Clean Architecture (Domain, Data, Presentation) |
| **Database** | [Cloud Firestore](https://firebase.google.com/docs/firestore) |
| **Authentication** | [Firebase Auth](https://firebase.google.com/docs/auth) |
| **Navigation** | [GoRouter](https://pub.dev/packages/go_router) |
| **Local Storage** | [Shared Preferences](https://pub.dev/packages/shared_preferences) |
| **CI/CD** | GitHub Actions & Firebase App Distribution |

---

## 🚀 Persiapan Proyek

### 📋 Prasyarat
- Flutter SDK (^3.10.0)
- Dart SDK (^3.10.0)
- Akun & Proyek Firebase

### ⚙️ Instalasi
1. **Clone Repositori**
   ```bash
   git clone https://github.com/vikry28/GoldKu_App.git
   ```
2. **Install Dependencies**
   ```bash
   flutter pub get
   ```
3. **Konfigurasi Firebase**
   - Masukkan file `google-services.json` ke folder `android/app/`.
   - Jalankan `flutterfire configure` (pastikan Flutterfire CLI terinstal).
4. **Setup Environment**
   - Buat file `.env` di direktori root.
   - Jalankan generator kode:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. **Jalankan Aplikasi**
   ```bash
   flutter run
   ```

---

## 🏗️ Struktur Folder

```text
lib/
├── core/               # Shared logic, tema, komponen UI global, & utils
├── features/           # Modul fitur mandiri (Feature-First)
│   ├── account/        # Profil, Notifikasi, Pengaturan Akun
│   ├── auth/           # Alur Login, Register, & OTP
│   ├── buy_gold/       # Proses Transaksi Beli & Jual Emas
│   ├── dashboard/      # Ringkasan Investasi & Grafik Harga
│   ├── portfolio/      # Analisis Aset & Riwayat Transaksi
│   └── wallet/         # Manajemen Saldo (TopUp, Trf, WD)
├── firebase_options.dart
└── main.dart
```

---

## 🛡️ Dokumentasi Teknis
Untuk pemahaman lebih mendalam mengenai logika bisnis, keamanan, dan alur CI/CD:
👉 **[PROJECT_DOCUMENTATION.md](./PROJECT_DOCUMENTATION.md)**

---

## 🤝 Kontribusi
Kami sangat terbuka bagi siapa saja yang ingin berkontribusi! Silakan buka **Pull Request** atau **Issue** untuk memberikan masukan.

---

## 📜 Lisensi
Aplikasi ini dilisensikan di bawah [MIT License](LICENSE).

