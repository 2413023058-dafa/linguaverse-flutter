-- ==============================================================================
-- LINGUAVERSE: Cloud Database Schema for Supabase (PostgreSQL)
-- File: database_schema.sql
-- Tujuan: Panduan LKM Mahasiswa - Aplikasi Kamus & Penerjemah Multibahasa Flutter
-- ==============================================================================

-- 1. Buat Tabel Kosakata (words)
CREATE TABLE IF NOT EXISTS public.words (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    word VARCHAR(100) NOT NULL,
    translation VARCHAR(150) NOT NULL,
    language_code VARCHAR(10) NOT NULL DEFAULT 'en',
    category VARCHAR(50) NOT NULL,
    part_of_speech VARCHAR(50) NOT NULL DEFAULT 'Nomina',
    definition TEXT NOT NULL,
    example_sentence TEXT,
    is_favorite BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Indeks pencarian cepat untuk performa real-time search
CREATE INDEX IF NOT EXISTS idx_words_word ON public.words(word);
CREATE INDEX IF NOT EXISTS idx_words_translation ON public.words(translation);
CREATE INDEX IF NOT EXISTS idx_words_category ON public.words(category);

-- ==============================================================================
-- 2. Kebijakan Row Level Security (RLS)
-- Mengamankan tabel dan memberikan izin operasi CRUD bagi client aplikasi
-- ==============================================================================

-- Aktifkan RLS pada tabel words
ALTER TABLE public.words ENABLE ROW LEVEL SECURITY;

-- Hapus kebijakan lama jika ada sebelumnya
DROP POLICY IF EXISTS "Izin Baca Publik untuk Kosakata" ON public.words;
DROP POLICY IF EXISTS "Izin Tambah Kosakata Baru" ON public.words;
DROP POLICY IF EXISTS "Izin Perbarui Status Kosakata" ON public.words;
DROP POLICY IF EXISTS "Izin Hapus Kosakata" ON public.words;

-- Kebijakan 1: Siapa saja (anon & authenticated) dapat membaca/mencari kosakata
CREATE POLICY "Izin Baca Publik untuk Kosakata"
ON public.words
FOR SELECT
TO public
USING (true);

-- Kebijakan 2: Siapa saja dapat menambahkan kosakata baru (Create)
CREATE POLICY "Izin Tambah Kosakata Baru"
ON public.words
FOR INSERT
TO public
WITH CHECK (true);

-- Kebijakan 3: Siapa saja dapat memperbarui data kata / toggle bookmark favorit (Update)
CREATE POLICY "Izin Perbarui Status Kosakata"
ON public.words
FOR UPDATE
TO public
USING (true)
WITH CHECK (true);

-- Kebijakan 4: Siapa saja dapat menghapus kosakata (Delete)
CREATE POLICY "Izin Hapus Kosakata"
ON public.words
FOR DELETE
TO public
USING (true);

-- ==============================================================================
-- 3. Data Awal (15 Kosakata Starter LINGUAVERSE)
-- Terdiri dari 5 Kategori: Umum, Akademik, Sains, Medis, Teknologi
-- ==============================================================================

INSERT INTO public.words (word, translation, language_code, category, part_of_speech, definition, example_sentence, is_favorite)
VALUES
-- Kategori: Umum (General)
(
    'Serendipity',
    'Keberuntungan tak terduga',
    'en',
    'Umum',
    'Nomina',
    'Peristiwa menemukan hal berharga atau membahagiakan secara kebetulan tanpa direncanakan sebelumnya.',
    'Finding my dream career during a random vacation was pure serendipity.',
    true
),
(
    'Resilience',
    'Ketangguhan / Daya lenting',
    'en',
    'Umum',
    'Nomina',
    'Kapasitas untuk bangkit kembali dengan cepat dari kesulitan atau fleksibilitas menghadapi cobaan berat.',
    'Courage and resilience are essential virtues for overcoming any adversity.',
    false
),
(
    'Wanderlust',
    'Hasrat berkelana',
    'en',
    'Umum',
    'Nomina',
    'Keinginan yang kuat, mendalam, dan tak terbendung untuk menjelajahi berbagai tempat baru di dunia.',
    'Her wanderlust led her to backpack across South America for six months.',
    true
),

-- Kategori: Akademik (Academic)
(
    'Epistemology',
    'Epistemologi',
    'en',
    'Akademik',
    'Nomina',
    'Cabang filsafat yang menyelidiki hakikat, landasan, metode, dan batas keabsahan pengetahuan manusia.',
    'The university seminar explored the epistemology of scientific paradigms.',
    false
),
(
    'Hypothesis',
    'Hipotesis',
    'en',
    'Akademik',
    'Nomina',
    'Dugaan sementara atau proposisi awal yang diajukan untuk diuji kebenarannya melalui riset empiris.',
    'The researcher conducted three trials to test their initial hypothesis.',
    false
),
(
    'Methodology',
    'Metodologi',
    'en',
    'Akademik',
    'Nomina',
    'Sistem tata cara, kaidah, dan prosedur terstruktur yang digunakan dalam suatu cabang penelitian ilmu.',
    'A rigorous methodology is critical to ensure the reliability of research findings.',
    false
),

-- Kategori: Sains (Science)
(
    'Superconductivity',
    'Superkonduktivitas',
    'en',
    'Sains',
    'Nomina',
    'Fenomena hambatan listrik nol mutlak pada material tertentu ketika didinginkan di bawah suhu kritis.',
    'Superconductivity enables the high-speed operation of magnetic levitation trains.',
    true
),
(
    'Photosynthesis',
    'Fotosintesis',
    'en',
    'Sains',
    'Nomina',
    'Proses biokimia tumbuhan hijau mengubah energi cahaya matahari menjadi energi kimia berupa glukosa.',
    'Photosynthesis is essential for producing oxygen in our planet atmosphere.',
    false
),
(
    'Thermodynamics',
    'Termodinamika',
    'en',
    'Sains',
    'Nomina',
    'Cabang fisika yang mempelajari hubungan antara kalor, kerja, suhu, dan energi mekanik.',
    'The laws of thermodynamics govern energy conservation in all physical engines.',
    false
),

-- Kategori: Medis (Medicine)
(
    'Homeostasis',
    'Homeostasis',
    'en',
    'Medis',
    'Nomina',
    'Kemampuan sistem fisiologis tubuh mempertahankan kestabilan lingkungan internal secara dinamis.',
    'The human kidneys play an indispensable role in maintaining electrolyte homeostasis.',
    true
),
(
    'Pathogen',
    'Patogen',
    'en',
    'Medis',
    'Nomina',
    'Mikroorganisme biologis (seperti bakteri, virus, atau parasit) yang menyebabkan infeksi penyakit.',
    'Vaccines prepare the human immune system to neutralize dangerous pathogens.',
    false
),
(
    'Prognosis',
    'Prognosis',
    'en',
    'Medis',
    'Nomina',
    'Prakiraan medis dokter mengenai perkembangan jalannya suatu penyakit dan peluang kesembuhan pasien.',
    'Early detection resulted in an exceptionally positive prognosis for the patient.',
    false
),

-- Kategori: Teknologi (Technology)
(
    'Algorithm',
    'Algoritma',
    'en',
    'Teknologi',
    'Nomina',
    'Urutan langkah komputasi terstruktur dan logis untuk memecahkan suatu masalah atau memproses data.',
    'Modern search engines rely on a complex ranking algorithm to sort results.',
    true
),
(
    'Quantum Computing',
    'Komputasi kuantum',
    'en',
    'Teknologi',
    'Nomina',
    'Teknologi komputasi mutakhir berbasis prinsip mekanika kuantum (qubit) untuk kalkulasi supercepat.',
    'Quantum computing has the potential to revolutionize molecular drug discovery.',
    false
),
(
    'Cybersecurity',
    'Keamanan siber',
    'en',
    'Teknologi',
    'Nomina',
    'Praktik perlindungan jaringan, sistem komputer, dan data digital dari serangan serta pencurian siber.',
    'Robust cybersecurity measures protect critical infrastructure from malware attacks.',
    false
);

-- Verifikasi data yang baru saja dimasukkan
SELECT category, count(*) AS total_kata 
FROM public.words 
GROUP BY category 
ORDER BY category;
