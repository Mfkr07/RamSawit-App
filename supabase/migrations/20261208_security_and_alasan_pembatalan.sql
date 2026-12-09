-- ==============================================================================
-- MIGRASI PRODUKSI NON-DESTRUKTIF (v2.6.0)
-- File: 20261208_security_and_alasan_pembatalan.sql
-- Tujuan:
--   1. Memastikan akun admin eksisting memiliki role = 'admin' di public.profiles
--   2. Menambahkan kolom alasan_pembatalan pada public.transaksi (tanpa menghapus data)
--   3. Mengaktifkan security_invoker = true pada seluruh 12 views analitik
--   4. Mencabut akses SELECT publik dari role anon (tetap mempertahankan authenticated)
--   5. Memperketat RLS (blokir hard-DELETE pada transaksi, hapus auto-admin via email,
--      paksa pendaftaran user baru default 'kasir')
-- ==============================================================================

BEGIN;

-- 1. PRE-CHECK ADMIN EKSISTING:
-- Pastikan akun admin yang selama ini bergantung pada metadata atau substring email
-- benar-benar tercatat sebagai role = 'admin' di tabel public.profiles.
UPDATE public.profiles p
SET role = 'admin'
FROM auth.users u
WHERE p.id = u.id
  AND p.role <> 'admin'
  AND (
    (u.raw_user_meta_data ->> 'role') = 'admin'
    OR u.email ILIKE '%admin%'
  );

-- 2. PERBARUI TRIGGER PENDAFTARAN USER BARU (Default ketat 'kasir')
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.profiles (id, nama, role)
    VALUES (
        NEW.id,
        COALESCE(NULLIF(TRIM(NEW.raw_user_meta_data->>'nama'), ''), NEW.email),
        'kasir'
    )
    ON CONFLICT (id) DO NOTHING;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 3. TAMBAH KOLOM alasan_pembatalan PADA TABEL public.transaksi
ALTER TABLE public.transaksi
    ADD COLUMN IF NOT EXISTS alasan_pembatalan TEXT;

-- Perbarui v_transaksi_ringkasan beserta view turunannya via DROP + CREATE
-- agar aman terhadap perbedaan tipe numeric vs numeric(10,2) dari skema lama (hindari ERROR 42P16)
DROP VIEW IF EXISTS public.v_laba_bersih_harian CASCADE;
DROP VIEW IF EXISTS public.v_margin_harian CASCADE;
DROP VIEW IF EXISTS public.v_transaksi_non_tunai_harian CASCADE;
DROP VIEW IF EXISTS public.v_saldo_ringkasan CASCADE;
DROP VIEW IF EXISTS public.v_transaksi_harian CASCADE;
DROP VIEW IF EXISTS public.v_transaksi_ringkasan CASCADE;

CREATE VIEW public.v_transaksi_ringkasan WITH (security_invoker = true) AS
SELECT
    t.id,
    t.kode_transaksi,
    t.tanggal_transaksi,
    t.status,
    p.id AS penjual_id,
    p.nama AS nama_penjual,
    COALESCE(SUM(ti.berat_kotor_kg), 0)::NUMERIC(10,2) AS total_berat_kotor_kg,
    COALESCE(SUM(ti.berat_bersih_kg), 0)::NUMERIC(10,2) AS total_berat_bersih_kg,
    COALESCE(SUM(ti.nilai_potongan_rp), 0)::NUMERIC(14,2) AS total_potongan_rp,
    COALESCE(SUM(ti.subtotal), 0)::NUMERIC(14,2) AS total_nilai,
    t.created_at,
    t.jenis_pembayaran,
    t.catatan,
    t.alasan_pembatalan,
    t.created_by,
    t.updated_at
FROM public.transaksi t
JOIN public.penjual p ON p.id = t.penjual_id
LEFT JOIN public.transaksi_item ti ON ti.transaksi_id = t.id
GROUP BY
    t.id, t.kode_transaksi, t.tanggal_transaksi, t.status,
    p.id, p.nama, t.created_at, t.jenis_pembayaran,
    t.catatan, t.alasan_pembatalan, t.created_by, t.updated_at;

CREATE VIEW public.v_transaksi_harian WITH (security_invoker = true) AS
SELECT
    tanggal_transaksi,
    COUNT(DISTINCT id)::INT AS jumlah_transaksi,
    SUM(total_berat_kotor_kg)::NUMERIC(10,2) AS total_berat_kotor_kg,
    SUM(total_berat_bersih_kg)::NUMERIC(10,2) AS total_berat_bersih_kg,
    SUM(total_potongan_rp)::NUMERIC(14,2) AS total_potongan_rp,
    SUM(total_nilai)::NUMERIC(14,2) AS total_nilai
FROM public.v_transaksi_ringkasan
WHERE status = 'selesai'
GROUP BY tanggal_transaksi
ORDER BY tanggal_transaksi;

CREATE VIEW public.v_margin_harian WITH (security_invoker = true) AS
SELECT
    COALESCE(t.tanggal_transaksi, p.tanggal_kirim) AS tanggal,
    COALESCE(t.total_nilai, 0)::NUMERIC(14,2) AS total_pembelian,
    COALESCE(p.total_nilai_jual, 0)::NUMERIC(14,2) AS total_penjualan,
    (COALESCE(p.total_nilai_jual, 0) - COALESCE(t.total_nilai, 0))::NUMERIC(14,2) AS margin
FROM public.v_transaksi_harian t
FULL OUTER JOIN public.v_pengiriman_harian p ON p.tanggal_kirim = t.tanggal_transaksi
ORDER BY tanggal;

CREATE VIEW public.v_laba_bersih_harian WITH (security_invoker = true) AS
SELECT
    COALESCE(m.tanggal, p.tanggal) AS tanggal,
    COALESCE(m.total_pembelian, 0)::NUMERIC(14,2) AS total_pembelian,
    COALESCE(m.total_penjualan, 0)::NUMERIC(14,2) AS total_penjualan,
    COALESCE(m.margin, 0)::NUMERIC(14,2) AS margin,
    COALESCE(p.total_pengeluaran, 0)::NUMERIC(14,2) AS total_pengeluaran,
    (COALESCE(m.margin, 0) - COALESCE(p.total_pengeluaran, 0))::NUMERIC(14,2) AS laba_bersih
FROM public.v_margin_harian m
FULL OUTER JOIN public.v_pengeluaran_harian p ON m.tanggal = p.tanggal;

CREATE VIEW public.v_saldo_ringkasan WITH (security_invoker = true) AS
SELECT
    (SELECT COALESCE(SUM(nominal), 0)::NUMERIC(14,2) FROM public.topup_saldo) AS total_topup,
    (SELECT COALESCE(SUM(total_nilai), 0)::NUMERIC(14,2)
       FROM public.v_transaksi_ringkasan
       WHERE status = 'selesai' AND jenis_pembayaran = 'tunai') AS total_pemakaian,
    (SELECT COALESCE(SUM(nominal), 0)::NUMERIC(14,2) FROM public.topup_saldo)
      - (SELECT COALESCE(SUM(total_nilai), 0)::NUMERIC(14,2)
           FROM public.v_transaksi_ringkasan
           WHERE status = 'selesai' AND jenis_pembayaran = 'tunai') AS sisa_saldo;

CREATE VIEW public.v_transaksi_non_tunai_harian WITH (security_invoker = true) AS
SELECT
    tanggal_transaksi AS tanggal,
    COUNT(DISTINCT id)::INT AS jumlah_transaksi,
    SUM(total_nilai)::NUMERIC(14,2) AS total_nilai
FROM public.v_transaksi_ringkasan
WHERE status = 'selesai' AND jenis_pembayaran = 'non_tunai'
GROUP BY tanggal_transaksi
ORDER BY tanggal_transaksi;

-- 4. AKTIFKAN security_invoker = true PADA SISA VIEWS LAINNYA (PostgreSQL 15+)
ALTER VIEW public.v_breakdown_jenis_buah SET (security_invoker = true);
ALTER VIEW public.v_pengiriman_ringkasan SET (security_invoker = true);
ALTER VIEW public.v_pengiriman_harian SET (security_invoker = true);
ALTER VIEW public.v_breakdown_pabrik SET (security_invoker = true);
ALTER VIEW public.v_pengeluaran_harian SET (security_invoker = true);
ALTER VIEW public.v_breakdown_jenis_pengeluaran SET (security_invoker = true);

-- 5. PERKETAT RLS POLICIES
-- Profiles: izinkan baca & fallback insert profil sendiri hanya sebagai 'kasir'
DROP POLICY IF EXISTS "authenticated insert own profile" ON public.profiles;
CREATE POLICY "authenticated insert own profile" ON public.profiles
    FOR INSERT TO authenticated
    WITH CHECK (id = auth.uid() AND role = 'kasir');

-- Jenis Buah (Admin murni dari public.profiles)
DROP POLICY IF EXISTS "admin manage jenis_buah" ON public.jenis_buah;
CREATE POLICY "admin manage jenis_buah" ON public.jenis_buah
    FOR INSERT TO authenticated WITH CHECK (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

DROP POLICY IF EXISTS "admin update jenis_buah" ON public.jenis_buah;
CREATE POLICY "admin update jenis_buah" ON public.jenis_buah
    FOR UPDATE TO authenticated USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

-- Jenis Pengeluaran (Admin murni dari public.profiles)
DROP POLICY IF EXISTS "admin manage jenis_pengeluaran" ON public.jenis_pengeluaran;
CREATE POLICY "admin manage jenis_pengeluaran" ON public.jenis_pengeluaran
    FOR INSERT TO authenticated WITH CHECK (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

DROP POLICY IF EXISTS "admin update jenis_pengeluaran" ON public.jenis_pengeluaran;
CREATE POLICY "admin update jenis_pengeluaran" ON public.jenis_pengeluaran
    FOR UPDATE TO authenticated USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

-- Topup Saldo (Admin murni dari public.profiles)
DROP POLICY IF EXISTS "admin read topup_saldo" ON public.topup_saldo;
CREATE POLICY "admin read topup_saldo" ON public.topup_saldo
    FOR SELECT TO authenticated USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

DROP POLICY IF EXISTS "admin insert topup_saldo" ON public.topup_saldo;
CREATE POLICY "admin insert topup_saldo" ON public.topup_saldo
    FOR INSERT TO authenticated WITH CHECK (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

DROP POLICY IF EXISTS "admin update topup_saldo" ON public.topup_saldo;
CREATE POLICY "admin update topup_saldo" ON public.topup_saldo
    FOR UPDATE TO authenticated USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

DROP POLICY IF EXISTS "admin delete topup_saldo" ON public.topup_saldo;
CREATE POLICY "admin delete topup_saldo" ON public.topup_saldo
    FOR DELETE TO authenticated USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
    );

-- Transaksi: Blokir hard-DELETE di level RLS; Admin & Kasir sama-sama boleh SELECT, INSERT, UPDATE (void)
DROP POLICY IF EXISTS "authenticated all transaksi" ON public.transaksi;
DROP POLICY IF EXISTS "authenticated select transaksi" ON public.transaksi;
DROP POLICY IF EXISTS "authenticated insert transaksi" ON public.transaksi;
DROP POLICY IF EXISTS "authenticated update transaksi" ON public.transaksi;

CREATE POLICY "authenticated select transaksi" ON public.transaksi
    FOR SELECT TO authenticated USING (TRUE);

CREATE POLICY "authenticated insert transaksi" ON public.transaksi
    FOR INSERT TO authenticated WITH CHECK (TRUE);

CREATE POLICY "authenticated update transaksi" ON public.transaksi
    FOR UPDATE TO authenticated USING (TRUE) WITH CHECK (TRUE);

-- 6. CABUT AKSES SELECT PUBLIK DARI ROLE anon, PERTAHANKAN authenticated
REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM anon;
REVOKE SELECT ON ALL SEQUENCES IN SCHEMA public FROM anon;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO authenticated;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO authenticated;
GRANT EXECUTE ON ALL ROUTINES IN SCHEMA public TO authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
