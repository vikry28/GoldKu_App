# 📕 Dokumentasi Proyek GoldKu App

## 1. Ikhtisar Proyek
**GoldKu App** adalah aplikasi investasi emas digital yang memungkinkan pengguna untuk membeli, menjual, dan mentransfer emas secara real-time. Aplikasi ini dibangun dengan fokus pada keamanan transaksi, kemudahan penggunaan, dan arsitektur yang skalabel.

---

## 2. Tumpukan Teknologi (Tech Stack)
- **Framework**: [Flutter](https://flutter.dev/) (Build sekali untuk Android & iOS)
- **State Management**: [Flutter Riverpod](https://riverpod.dev/) (Modern, type-safe, dan testable)
- **Backend / Database**: 
  - **Firebase Auth**: Otentikasi pengguna (Email, Google, Phone).
  - **Cloud Firestore**: Database NoSQL real-time.
  - **Firebase Storage**: Penyimpanan foto profil.
  - **Firebase Cloud Messaging (FCM)**: Push notifications.
- **Routing**: [GoRouter](https://pub.dev/packages/go_router)
- **Lainnya**: 
  - `mocktail` untuk unit testing.
  - `rxdart` untuk pemrosesan data stream yang kompleks.
  - `local_storage` untuk preferensi aplikasi (tema, bahasa).

---

## 3. Arsitektur Perangkat Lunak
Aplikasi ini menggunakan **Clean Architecture** yang dikombinasikan dengan **Feature-First Folder Structure**.

### Struktur Folder Utama:
```text
lib/
├── core/               # Shared logic, components, utils, constants
│   ├── localization/   # i18n (Indonesia & English)
│   ├── router/         # Konfigurasi GoRouter
│   └── components/     # UI components global (AppButton, AppTextField, etc)
├── features/           # Modul fitur mandiri
│   ├── auth/           # Login, Register, OTP
│   ├── wallet/         # Saldo, Top-up, Tarik Tunai, Transfer
│   ├── buy_gold/       # Alur pembelian & penjualan emas
│   ├── portfolio/      # Riwayat transaksi & analisis profit
│   └── account/        # Profil, Pengaturan Kartu, Pengaturan App
```

### Layer dalam fitur:
1. **Domain Layer**: Berisi `Entities` (model data murni), `Repositories (Interface)`, dan `Use Cases` (logika bisnis). Layer ini tidak bergantung pada library pihak ketiga (pure Dart).
2. **Data Layer**: Berisi `Models` (DTO), `Data Sources`, dan implementasi `Repository`. Bertugas berkomunikasi dengan Firebase atau API.
3. **Presentation Layer**: Berisi `ViewModels` (Riverpod Notifiers) dan `Views` (UI Widgets).

---

## 4. Model Data & ERD (Entity Relationship Diagram)
Meskipun menggunakan Firestore (NoSQL), hubungan data dapat divisualisasikan sebagai berikut:

### Tabel/Koleksi Utama:

#### **A. users (Document)**
Menyimpan informasi dasar pengguna.
- `id`: String (Firebase UID)
- `name`: String
- `email`: String
- `phoneNumber`: String
- `photoUrl`: String
- `cif`: String (Generated ID Nasabah)
- `goldAccountNumber`: String (Nomor Rekening Emas)
- `goldkuPayCardNumber`: String (Nomor Kartu Virtual)
- `outlet`: String (Lokasi pendaftaran)
- `isFaceVerified`: Boolean
- `isEmailVerified`: Boolean
- `fcmToken`: String

#### **B. wallets (Document per User)**
- `userId`: String (Foreign Key ke Users)
- `balance`: Number (IDR)
- `lastUpdate`: Timestamp

#### **C. portfolios (Document per User)**
- `userId`: String
- `totalGold`: Number (Gram)
- `avgPurchasePrice`: Number
- `currency`: String

#### **D. transactions (Collection)**
- `id`: String
- `userId`: String
- `type`: Enum (buy, sell, topup, withdrawal, transfer)
- `amount`: Number (Gram/IDR)
- `status`: Enum (pending, success, failed, cancelled)
- `timestamp`: Timestamp
- `description`: String

#### **E. bank_accounts (Sub-collection of Users)**
- `bankName`: String
- `accountNumber`: String
- `ownerName`: String
- `isVerified`: Boolean

---

## 5. Keamanan & Aturan Transaksi
Keamanan adalah prioritas utama, terutama karena aplikasi beroperasi pada **Firebase Spark Plan** (tanpa Cloud Functions).

1. **Firestore Security Rules**: Mencegah akses data ilegal antar pengguna. Hanya pemilik UID yang bisa membaca/menulis datanya sendiri.
2. **Atomic Transactions**: Operasi finansial kritis (seperti beli emas) menggunakan `.runTransaction()`. Jika penulisan riwayat transaksi gagal, saldo tidak akan terpotong (Rollback otomatis).
3. **Idempotency Key**: Digunakan pada transaksi finansial untuk mencegah transaksi ganda (double-spend) jika pengguna menekan tombol berkali-kali secara cepat.

---

## 6. Fitur Unggulan
- **Multi-Currency & Multi-Language**: Dukungan otomatis untuk mata uang IDR/USD dan bahasa Indonesia/English.
- **Virtual Goldku Pay Card**: Kartu virtual yang dapat diganti temanya secara dinamis.
- **AI Investment Insight**: Analisis rekomendasi beli/jual berdasarkan tren harga emas.
- **Extended Validity**: Pengguna dapat memperpanjang masa berlaku kartu e-wallet secara mandiri.

---

## 7. Petunjuk Pengembangan (CI/CD)
- **Unit Testing**: Menjalankan `flutter test` untuk memverifikasi logika bisnis di ViewModel dan Repository.
- **Linting**: Menggunakan `flutter analyze` untuk menjaga kualitas kode.
- **GitHub Actions**: Pipeline otomatis untuk verifikasi kode dan build APK/AAB setiap kali ada perubahan pada cabang utama.

---
*Dibuat oleh Tim Pengembangan GoldKu.*
