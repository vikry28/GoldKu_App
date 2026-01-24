# 📄 Dokumentasi Teknis GoldKu App

Dokumentasi ini menjelaskan detail teknis, arsitektur, dan strategi pengembangan yang digunakan dalam proyek GoldKu.

---

## 1. Arsitektur Proyek: Clean Architecture
Proyek ini mengimplementasikan **Clean Architecture** yang dibagi ke dalam 3 layer utama untuk memastikan kode mudah diuji (testable) dan dipelihara (maintainable):

### A. Presentation Layer
- **ViewModel**: Menggunakan `AsyncNotifier` dari Riverpod untuk mengelola state secara asinkron (loading, error, data).
- **Views**: Widget UI yang stateless/stateful yang berinteraksi dengan ViewModel menggunakan `ConsumerWidget`.
- **Widgets**: Komponen UI kecil yang dapat digunakan kembali (Reusable Components).

### B. Domain Layer (Jantung Aplikasi)
- **Entities**: Objek data murni yang mengandung aturan bisnis inti.
- **Repositories (Interfaces)**: Kontrak yang mendefinisikan operasi yang dapat dilakukan pada layer data.
- **Use Cases**: Logika bisnis spesifik untuk setiap aksi user (contoh: `ExecutePurchase`, `GetTransactions`).

### C. Data Layer
- **Models**: Ekstensi dari Entities dengan tambahan logic `fromJson` dan `toJson`.
- **Repositories (Implementations)**: Implementasi nyata dari kontrak domain (contoh: `FirebaseGoldRepository`).
- **Data Sources**: Sumber data eksternal (Firestore, REST API, Local Storage).

---

## 2. Strategi Keamanan (Spark Plan Optimization)
Karena aplikasi ini dirancang untuk berjalan tanpa **Cloud Functions** (Firebase Spark Plan), keamanan dipusatkan pada dua mekanisme utama:

### A. Firestore Security Rules
Aturan keamanan yang sangat ketat diterapkan di `firestore.rules`:
- **UserId Immutability**: Field `userId` pada wallet dan portfolio tidak dapat diubah setelah dibuat.
- **Balance Integrity**: User tidak dapat mengubah saldo secara manual ke angka sembarang; hanya diperbolehkan melalui operasi `increment` melalui transaksi.
- **Ownership**: Hanya pemilik data (UID yang terautentikasi) yang memiliki izin baca/tulis.
- **Status Validation**: Transaksi baru wajib memiliki status `success` untuk dapat ditulis ke database.

### B. Klien-Side Atomic Transactions
Semua operasi finansial kritis menggunakan `FirebaseFirestore.instance.runTransaction`. Ini memastikan bahwa:
1. Saldo dibaca terlebih dahulu di dalam transaksi.
2. Validasi saldo dilakukan.
3. Update saldo wallet, update portfolio, dan pencatatan riwayat transaksi dilakukan sekaligus secara atomik (semua berhasil atau semua gagal).

---

## 3. Sistem Riwayat & Pagination
Untuk menangani ribuan transaksi tanpa membebani memori, aplikasi menggunakan sistem **Infinite Scroll Pagination**:
- **Query Splitting**: Data diambil dalam potongan (chunks) sebanyak 20 item.
- **Pagination State**: Menggunakan `_lastDocument` sebagai pointer untuk pengambilan data berikutnya.
- **Refresh Logic**: Mendukung pull-to-refresh untuk menyegarkan data dari awal.

---

## 4. Utilitas & Formatting
- **CurrencyFormatter**: Komponen sentral untuk konversi mata uang (USD <-> IDR) dan pemformatan angka gram emas hingga 3 desimal.
- **TransactionIdGenerator**: Menghasilkan ID unik yang mudah dibaca manusia (contoh: `#GK-BUY-240123-839210`).
- **AppLogger**: Wrapper di atas paket `logger` untuk standarisasi log error dan informasi secara global.

---

## 5. Build & CI/CD Pipeline
Aplikasi ini menggunakan **GitHub Actions** untuk otomatisasi build:
- **Analyze & Test**: Menjalankan static analysis dan unit test pada setiap push/PR.
- **Build Android**:
    *   Mendukung output **AAB** dan **APK**.
    *   **Obfuscation**: Menyandikan kode untuk keamanan.
    *   **ABI Splitting**: Memisahkan APK berdasarkan arsitektur CPU (v7a, v8a, x86_64) untuk ukuran file yang minimal.
    *   **Debug Info Splitting**: Memisahkan simbol debug untuk pengecilan ukuran binary.

---

## 6. Schema Database (Firestore)
- `users/`: Profil user, info verifikasi, preferensi.
- `wallets/`: Saldo tunai user (Key: `userId`).
- `portfolios/`: Total emas, harga rata-rata, historis pertumbuhan.
- `transactions/`: Catatan permanen semua aktifitas finansial.
- `notifications/`: Pesan masuk dan update akun.
- `gold_prices/`: Sumber data harga emas real-time.

---
*Dokumentasi ini diperbarui secara berkala sesuai dengan perkembangan codebase.*
