# LINGUAVERSE – Aplikasi Kamus & Penerjemah Multibahasa Mobile

Aplikasi mobile Android berbasis framework **Flutter (Dart)** dengan backend cloud database **Supabase**, dirancang secara khusus untuk memenuhi panduan **Lembar Kerja Mahasiswa (LKM)**.

---

## 📱 Fitur Utama (CRUD Lengkap)

1. **Pencarian Real-Time (Read)**:
   - Pencarian instan kata, arti/terjemahan, maupun definisi.
   - Filter cepat berdasarkan kategori: **Umum, Akademik, Sains, Medis, Teknologi**.
2. **Halaman Detail Kata (Read)**:
   - Menampilkan kata sumber, terjemahan Indonesia, kategori, jenis kata (*part of speech*), definisi lengkap, dan contoh penggunaan dalam kalimat.
3. **Tambah Kosakata Baru (Create)**:
   - Formulir input tervalidasi yang langsung melakukan penyimpanan data baru ke tabel `words` di Supabase.
4. **Bookmark Kata Favorit (Update)**:
   - Tombol toggle bintang/bookmark untuk menyimpan kata favorit langsung ke database (`is_favorite = true/false`).
5. **Hapus Kosakata (Delete)**:
   - Dialog konfirmasi sebelum menghapus data kata dari tabel Supabase.

---

## 🛠️ Persiapan Database Supabase

1. Buka [Supabase Dashboard](https://supabase.com/dashboard) dan buat proyek baru (misal: `linguaverse-db`).
2. Masuk ke menu **SQL Editor** pada sidebar kiri.
3. Buka file `database_schema.sql` pada proyek ini, salin seluruh kodenya, dan tempelkan ke SQL Editor Supabase.
4. Klik tombol **Run**. File ini akan otomatis:
   - Membuat tabel `public.words`.
   - Mengaktifkan Row Level Security (RLS) beserta 4 kebijakan CRUD publik.
   - Mengisi **15 data awal kosakata starter** di 5 kategori.
5. Masuk ke menu **Project Settings > API** untuk menyalin:
   - **Project URL** (contoh: `https://xyzproject.supabase.co`)
   - **Project API Keys (anon / public)** (contoh: `eyJhbGciOi...`)

---

## 🚀 Cara Menjalankan Aplikasi di Lokal

Aplikasi menggunakan parameter aman `--dart-define` agar kredensial API tidak bocor di repositori:

```bash
# Masuk ke direktori proyek
cd linguaverse_flutter

# Unduh dependensi
flutter pub get

# Jalankan aplikasi di emulator atau perangkat Android fisik
flutter run \
  --dart-define=SUPABASE_URL=https://PROYEK_ANDA.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=ANON_KEY_ANDA
```

---

## 🤖 Otomatisasi Build APK di GitHub Actions

Proyek ini telah dilengkapi dengan workflow CI/CD di `.github/workflows/build-apk.yml`. Anda dapat mengkompilasi file `.apk` langsung di cloud GitHub tanpa perlu menginstal SDK Android di laptop!

### Langkah Konfigurasi GitHub Repository:
1. Dorong (*push*) proyek ini ke repositori GitHub Anda.
2. Buka repositori GitHub > **Settings > Secrets and variables > Actions**.
3. Klik **New repository secret** dan buat 2 secret:
   - `SUPABASE_URL`: Isikan URL project Supabase Anda.
   - `SUPABASE_ANON_KEY`: Isikan anon/public key Supabase Anda.
4. Masuk ke tab **Actions** di GitHub, pilih workflow **Compile Release APK**, lalu klik **Run workflow**.
5. Setelah build selesai, unduh file `app-release.apk` pada bagian **Artifacts**.

---

## 📂 Struktur Direktori Proyek

```
linguaverse_flutter/
├── .github/workflows/build-apk.yml   # Workflow CI/CD build APK Android
├── database_schema.sql               # Skema tabel SQL + RLS + 15 data awal
├── pubspec.yaml                      # Dependensi Flutter & supabase_flutter
├── android/                          # Konfigurasi Android & Izin Internet
└── lib/
    ├── main.dart                     # Entry point & tema Material 3
    ├── config/supabase_config.dart   # Pembacaan kredensial dart-define
    ├── models/word_model.dart        # Model data kata & konversi JSON
    ├── services/supabase_service.dart# Operasi CRUD Supabase
    ├── widgets/                      # Komponen UI (Card kata & Filter chip)
    └── screens/                      # Layar aplikasi (Home, Detail, Add, Favorites)
```
