-- ========================================================
-- Migrasi Tambah Role Admin Sarpras Biasa (tanpa kelola akun)
-- Jalankan pada database meta_sarpras yang sudah ada
-- agar data pengaduan/peminjaman lama tetap aman.
-- ========================================================

USE `meta_sarpras`;

ALTER TABLE `user`
  MODIFY COLUMN `role` ENUM('admin', 'admin_sarpras', 'mahasiswa') NOT NULL DEFAULT 'mahasiswa';

INSERT INTO `user` (`username`, `password`, `nama_user`, `nim`, `role`)
SELECT 'sarpras', '$2y$10$6xGRoYCPsq5xH4NmO6caFO2E3.fI4Dc9rtlW0JiY886xLxjd3E62G', 'Petugas Sarpras', NULL, 'admin_sarpras'
WHERE NOT EXISTS (SELECT 1 FROM `user` WHERE `username` = 'sarpras');
