# GoldKu Advanced AI Backend

Backend AI canggih untuk aplikasi GoldKu yang menggunakan Machine Learning dan Google Gemini AI.

## Fitur
- **Machine Learning**: Prediksi harga emas menggunakan Linear Regression (Scikit-Learn).
- **Trainable**: AI dapat dilatih ulang dengan data riwayat transaksi asli user melalui endpoint `/train`.
- **Gemini AI Integration**: Analisis pasar yang cerdas dan alasan investasi dalam bahasa Indonesia yang natural.
- **FastAPI**: Backend yang cepat dan asinkron.

## Cara Instalasi

1. Pastikan Python 3.9+ sudah terinstal.
2. Masuk ke folder backend:
   ```bash
   cd backend_ai
   ```
3. Instal dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Buat file `.env` di dalam folder `backend_ai` dan tambahkan API Key Gemini Anda:
   ```env
   GEMINI_API_KEY=YOUR_GEMINI_API_KEY_HERE
   ```
5. Jalankan backend:
   ```bash
   python main.py
   ```

## Endpoint Utama
- `POST /analyze`: Menganalisis kondisi pasar dan portofolio user.
- `POST /train`: Melatih AI dengan data harga historis terbaru.
