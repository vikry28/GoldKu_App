# 💰 GoldKu App

[![Flutter Version](https://img.shields.io/badge/Flutter-3.x-blue.svg?logo=flutter)](https://flutter.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Clean_MVVM-green.svg)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**GoldKu** adalah aplikasi investasi emas digital modern yang aman, transparan, dan mudah digunakan. Dirancang dengan standar industri untuk membantu pengguna menabung emas secara konsisten demi masa depan yang lebih cerah.

---

## ✨ Fitur Utama

-   **💹 Real-Time Gold Price**: Pantau harga beli dan jual emas setiap saat dengan pembaruan otomatis.
-   **📈 Portofolio Digital**: Kelola saldo emas Anda (Digital & Fisik) dengan perhitungan untung-rugi yang akurat.
-   **💳 Sistem Wallet Terintegrasi**:
    *   **Top Up**: Berbagai metode pembayaran (Virtual Account, E-Wallet, Retail).
    *   **Transfer**: Kirim saldo antar pengguna GoldKu secara instan.
    *   **Withdrawal**: Tarik saldo kembali ke rekening bank Anda dengan aman.
-   **📜 Riwayat Transaksi Canggih**: Dilengkapi dengan sistem **Infinite Pagination**, filter kategori, pencarian, serta ekspor laporan (PDF/Excel).
-   **🎯 Goal Management**: Buat rencana tabungan emas untuk tujuan tertentu (Pendidikan, Umroh, Pernikahan, dll).
-   **🔒 Keamanan Maksimal**: Transaksi atomik sisi klien dan aturan keamanan Firestore yang ketat.
-   **🌐 Multibahasa**: Mendukung Bahasa Indonesia dan Bahasa Inggris secara penuh.

---

## 🛠️ Tech Stack

-   **Framework**: [Flutter](https://flutter.dev)
-   **State Management**: [Riverpod 3](https://riverpod.dev) (Generator + AsyncNotifier)
-   **Architecture**: Clean Architecture (Domain, Data, Presentation)
-   **Navigation**: [GoRouter](https://pub.dev/packages/go_router)
-   **Database & Auth**: [Firebase](https://firebase.google.com/) (Firestore, Auth, Storage)
-   **Local Storage**: [Shared Preferences](https://pub.dev/packages/shared_preferences)
-   **UI/UX**: ScreenUtil (Responsive), HugeIcons, Google Fonts, Animate Do.

---

## 🚀 Persiapan Proyek

### Prasyarat
-   Flutter SDK (^3.10.0)
-   Dart SDK (^3.10.0)
-   Firebase Account & Project

### Instalasi
1.  Kloning repositori:
    ```bash
    git clone https://github.com/vikry28/GoldKu_App.git
    ```
2.  Install dependencies:
    ```bash
    flutter pub get
    ```
3.  Konfigurasi Firebase:
    -   Tambahkan `google-services.json` ke folder `android/app/`.
    -   Jalankan `flutterfire configure` untuk menyelaraskan opsi Firebase.
4.  Setup Environment:
    -   Buat file `.env` di root project.
    -   Generate environment code:
        ```bash
        dart run build_runner build --delete-conflicting-outputs
        ```
5.  Jalankan aplikasi:
    ```bash
    flutter run
    ```

---

## 🏗️ Struktur Folder

```text
lib/
├── core/               # Utilitas global, tema, komponen UI, & konstanta
├── features/           # Modularisasi berdasarkan fitur (Clean Architecture)
│   ├── account/        # Profil, Notifikasi, Pengaturan
│   ├── auth/           # Login, Register, Lupa Password
│   ├── buy_gold/       # Fitur Beli & Jual Emas
│   ├── dashboard/      # Ringkasan Investasi & Grafik Harga
│   ├── portfolio/      # Detail Aset & Riwayat Transaksi
│   └── wallet/         # TopUp, Transfer, & Withdrawal
├── firebase_options.dart
└── main.dart
```

---

## 🛡️ Dokumentasi Teknis
Untuk detail mengenai arsitektur, strategi keamanan, dan pipeline CI/CD, silakan baca:
👉 **[DOCUMENTATION.md](./DOCUMENTATION.md)**

---

## 🤝 Kontribusi
Kontribusi selalu terbuka! Silakan kirim Pull Request atau buka Issue untuk saran perbaikan.

---

## 📜 Lisensi
Aplikasi ini dilisensikan di bawah [MIT License](LICENSE).
