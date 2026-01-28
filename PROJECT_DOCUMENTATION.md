# 🏦 GoldKu App Technical Documentation
**Version:** 1.1.0  
**Project:** Digital Gold Investment Platform

---

## 1. Executive Summary
GoldKu App adalah platform investasi emas digital yang mengutamakan **Integritas Data**, **Transparansi Transaksi**, dan **Skalabilitas Arsitektur**. Dirancang menggunakan paradigma *Reactive Programming* dengan Flutter, aplikasi ini mengintegrasikan ekosistem Firebase secara mendalam dengan protokol keamanan tingkat tinggi meskipun beroperasi pada lingkungan *Client-Side Heavy* (Spark Plan).

---

## 2. Arsitektur Sistem (High-Level Architecture)

Aplikasi ini mengadopsi **Clean Architecture** dengan pendekatan **Feature-First**. Pemisahan tanggung jawab (Separation of Concerns) dilakukan secara ketat untuk menjamin *Testability* dan *Maintainability*.

### 🧩 Diagram Komponen Arsitektur
```mermaid
graph TD
    subgraph Presentation_Layer
        UI[Widgets/Views] --> VM[ViewModels/Notifiers]
    end

    subgraph Domain_Layer
        VM --> UC[Use Cases]
        UC --> E[Entities]
        UC --> RI[Repository Interfaces]
    end

    subgraph Data_Layer
        RI --> R[Repository Implementation]
        R --> DS[Data Sources]
        R --> M[Models/DTOs]
    end

    subgraph External_Services
        DS --> FB[Firebase Firestore]
        DS --> FA[Firebase Auth]
        DS --> LS[Local Storage]
    end
```

### 📋 Tabel Tanggung Jawab Layer
| Layer | Tanggung Jawab Utama | Teknologi Utama |
|-------|----------------------|-----------------|
| **Presentation** | Rendering UI, Manajemen State UI, Validasi Input | Riverpod (AsyncNotifier), HugeIcons |
| **Domain** | Logika Bisnis (Usecases), Perjanjian Data (Entities) | Pure Dart |
| **Data** | Serialisasi (JSON), Networking, Persistence | Cloud Firestore, Model Mixins |

---

## 3. Desain Model Data (ERD)

Meskipun menggunakan NoSQL, relasi antar dokumen dijaga secara logis untuk konsumsi yang efisien.

```mermaid
erDiagram
    Users ||--|| Wallets : "has balance"
    Users ||--|| Portfolios : "has gold assets"
    Users ||--o{ Transactions : "initiates"
    Users ||--o{ BankAccounts : "registers"
    Users ||--o{ Goals : "sets"
    Users ||--o{ Notifications : "receives"

    Users {
        string id PK
        string email
        string name
        string cif "Nasabah ID"
        string goldAccountNumber
        string goldkuPayCardNumber
        string outlet
        bool isFaceVerified
        bool isEmailVerified
        string fcmToken
    }

    Wallets {
        string userId FK
        long balance "IDR amount"
        timestamp lastUpdate
    }

    Portfolios {
        string userId FK
        double totalGold "Gram"
        double avgPrice "Purchase price"
        string currency
    }

    Transactions {
        string id PK
        string userId FK
        string type "buy|sell|trf|wd"
        double amount
        long totalPrice
        string status "success|pending|cancelled"
        string idempotencyKey "deduplication"
        timestamp timestamp
    }
```

---

## 4. Strategi Manajemen State & Siklus Data

Aplikasi menggunakan **Riverpod 3** dengan Generator untuk manajemen state yang *reactive* dan *predictable*.

### ⚙️ Siklus Manajemen Data (Data Flow)
1.  **Trigger**: User menekan tombol (misal: Beli Emas).
2.  **ViewModel**: Menjalankan aksi, mengubah state menjadi `AsyncLoading`.
3.  **UseCase**: Memproses logika (validasi harga/stok).
4.  **Repository**: Melakukan operasi atomik ke Firestore.
5.  **State Update**: ViewModel menerima hasil dan memancarkan `AsyncData` (Success) atau `AsyncError`.
6.  **UI Response**: Widget melakukan render ulang secara otomatis berdasarkan perubahan state.

---

## 5. Protokol Keamanan & Integritas Transaksi

Tanpa Cloud Functions, integritas saldo dikontrol melalui:

-   **Atomic Transaction (runTransaction)**: Menghindari *Race Conditions*. Saldo dibaca dan ditulis dalam satu operasi atomik tunggal. Jika ada interupsi, operasi dibatalkan total (*Rollback*).
-   **Security Rules Validation**:
    -   `UserId Immutability`: Field kepemilikan tidak bisa diubah setelah dokumen dibuat.
    -   `Incremental Integrity`: Saldo hanya bisa berubah melalui operator increment, bukan penimpaan nilai sewenang-wenang.
-   **Idempotency Protocol**: Setiap permintaan transaksi membawa kunci unik (kombinasi `userId` + `timestamp` + `amount`) untuk mencegah pemrosesan ganda pada koneksi yang tidak stabil.

---

## 6. Pipeline CI/CD & Infrastruktur

Aplikasi terintegrasi dengan otomatisasi penuh untuk menjamin kualitas rilis.

### 🚀 Alur Rilis (Deployment Pipeline)
```mermaid
graph LR
    Push(Push to Main) --> Analyze[Analisis Statis]
    Analyze --> UnitTests[Unit Testing]
    UnitTests --> Build[Build AAB Release]
    Build --> Firebase[Firebase App Distribution]
    Firebase --> Testers[Internal Testers Notification]
```

### 🛠️ Infrastruktur Spec
-   **Compiler**: Flutter 3.x (Stable)
-   **Obfuscation**: Aktif (Code protection)
-   **Tree-shaking**: Aktif (Icon optimization)
-   **ABI Splitting**: Diaktifkan untuk optimalisasi ukuran binary Android.

---

## 7. Roadmap Teknis (Future Scalability)
1.  **Micro-frontends**: Modularisasi fitur menjadi packages terpisah untuk mempercepat waktu kompilasi.
2.  **Offline-first Sync**: Implementasi caching layer menggunakan `Isar` atau `SQLite` untuk mendukung penggunaan tanpa internet.
3.  **Enhanced AI Insight**: Integrasi Gemini API untuk analisis tren harga emas yang lebih personal bagi pengguna.

---

## 8. Integrasi AI & Predictive Analytics

Aplikasi ini dilengkapi dengan mesin AI khusus untuk memberikan wawasan investasi yang cerdas kepada pengguna.

### 🧠 Arsitektur Model AI
-   **Predictive Model**: Menggunakan algoritma **Linear Regression** (Scikit-learn) untuk memproyeksikan pergerakan harga emas berdasarkan tren historis.
-   **Generative Reasoner**: Mengintegrasikan **Google Gemini 1.5 Flash** untuk menghasilkan narasi rekomendasi (Buy/Sell/Hold) yang mudah dipahami dan kontekstual.
-   **Infrastructure**: Backend AI dibangun menggunakan **FastAPI** (Python) yang dideploy secara terpisah untuk memisahkan beban komputasi berat dari Client-side.

### 📡 API Endpoints (Backend AI)
-   `POST /analyze`: Menganalisis portofolio pengguna. Mengambil data harga beli rata-rata, harga saat ini, dan jumlah gram untuk menghasilkan rekomendasi teknis.
-   `POST /train`: Endpoint untuk melatih ulang model prediksi harga dengan dataset harga emas terbaru.

---

## 9. Rincian Modul Fitur (Feature Breakdown)

Proyek ini dibagi menjadi beberapa modul utama yang mandiri (feature-first approach):

-   **Auth & Security**: Mendukung Google Sign-In, pemulihan password, dan proteksi rute aplikasi.
-   **Dashboard**: Pusat informasi visual yang menampilkan grafik harga emas real-time (API integration) dan ringkasan portofolio pribadi.
-   **Buy Gold**: Alur transaksi pembelian emas yang aman dengan validasi saldo instan.
-   **Portfolio AI**: Menampilkan detail kepemilikan emas dan memanggil API AI untuk memberikan saran investasi berbasis data.
-   **Wallet (GoldKuPay)**: Manajemen saldo tunai untuk transaksi cepat di dalam ekosistem aplikasi.
-   **Education**: Koleksi artikel dan panduan bagi pengguna untuk belajar strategi investasi emas.
-   **Scan**: Fitur pemindaian cerdas (simulator) untuk kebutuhan verifikasi kode fisik atau transfer aset.

---

## 10. Panduan Pengembangan & Setup

### 📱 Flutter (Mobile App)
1.  Pastikan Flutter SDK (Stable Channel) sudah terpasang.
2.  Jalankan `flutter pub get` untuk mengunduh package.
3.  Konfigurasi `.env` dengan kredensial Firebase dan API Key yang diperlukan.
4.  Untuk generate code (Riverpod/Freezed): `dart run build_runner build --delete-conflicting-outputs`.
5.  Run: `flutter run`.

### 🐍 Python (AI Backend)
1.  Masuk ke direktori `backend_ai/`.
2.  Buat virtual environment (opsional): `python -m venv venv`.
3.  Instal dependensi: `pip install -r requirements.txt`.
4.  Set variabel `GEMINI_API_KEY` di file `.env` dalam folder `backend_ai/`.
5.  Jalankan server: `python main.py` (Default port: 8000).

---

## 11. Environment Variables Configuration

Berkaitan dengan keamanan, pastikan kunci-kunci berikut terkonfigurasi dengan benar:

| Lingkup | Key | Deskripsi |
|---------|-----|-----------|
| **Flutter** | `FIREBASE_API_KEY` | Autentikasi ke layanan Firebase. |
| **Flutter** | `API_KEY_GOLD` | API eksternal untuk data harga emas real-time. |
| **Backend AI** | `GEMINI_API_KEY` | Integrasi dengan Google AI Studio. |

---

**Note:** Dokumentasi ini diperbarui secara berkala mengikuti perkembangan arsitektur sistem.


