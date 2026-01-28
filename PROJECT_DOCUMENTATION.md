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

