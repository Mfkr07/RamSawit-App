# Panduan Skema Database Supabase untuk Organisasi Baru (Multi-Tenant BYOD)

File [`master_tenant_schema.sql`](master_tenant_schema.sql) berisi seluruh DDL skema database (tabel, foreign key, index, view dengan `security_invoker = true`, trigger, RLS policies ketat, seed awal, dan hak akses PostgREST) versi terbaru **v2.6.0**.

> **Catatan untuk Database Produksi yang Sedang Berjalan:**  
> Jangan menjalankan ulang seluruh `master_tenant_schema.sql` jika Anda hanya ingin memperbarui skema yang sudah aktif. Jalankan skrip migrasi inkremental non-destruktif di [`migrations/20261208_security_and_alasan_pembatalan.sql`](migrations/20261208_security_and_alasan_pembatalan.sql).

## Langkah Setup Database Baru (3 Menit)

1. **Buat Project Supabase**:
   - Masuk ke dashboard [Supabase](https://supabase.com).
   - Klik **New Project**, tentukan nama organisasi Anda (misal: `Ramp Sawit Berkah`), buat password database, dan pilih region terdekat (`Singapore`).

2. **Eksekusi Master Schema**:
   - Buka menu **SQL Editor** pada sidebar kiri dashboard Supabase.
   - Klik **New Query**.
   - Buka file [`master_tenant_schema.sql`](master_tenant_schema.sql), salin (`Ctrl+A`, `Ctrl+C`) seluruh isinya, lalu tempelkan (`Ctrl+V`) ke SQL Editor Supabase.
   - Klik tombol hijau **Run**. Pastikan muncul keterangan *"Success. No rows returned"*.

3. **Hubungkan Aplikasi RamSawit**:
   - Buka menu **Project Settings** -> **API** di Supabase.
   - Salin **Project URL** (`https://xxxxxxxxxxxx.supabase.co`) dan **anon public** key (`eyJh...`).
   - Buka aplikasi **RamSawit** (Windows atau Android).
   - Pada halaman Login, klik tombol **"Setup Organisasi & Database"**.
   - Tempelkan Nama Organisasi, URL, & Anon Key, klik **"Uji Koneksi"**, lalu klik **"Simpan"**.

4. **Buat & Aktifkan Akun Admin Pertama**:
   - Daftar akun pertama melalui tab **Daftar** di halaman Login aplikasi (demi keamanan, setiap pendaftaran baru otomatis berstatus `kasir`).
   - Buka kembali **SQL Editor** di Supabase, lalu jalankan perintah berikut untuk mengangkat akun pemilik menjadi `admin`:
     ```sql
     UPDATE public.profiles
     SET role = 'admin'
     WHERE id = (SELECT id FROM auth.users WHERE email = 'admin@rampsawit.com');
     ```

5. **Selesai!**
   - Database ramp sawit Anda siap dipakai baik online maupun offline-first dua arah dengan sinkronisasi otomatis.
