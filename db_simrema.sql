-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: sql301.infinityfree.com
-- Generation Time: Dec 06, 2026 at 01:08 PM
-- Server version: 11.8.10-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_43626508_db_simrema`
--

-- --------------------------------------------------------

--
-- Table structure for table `berkas`
--

CREATE TABLE `berkas` (
  `id_berkas` int(11) NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `path_url` varchar(500) NOT NULL,
  `jenis_berkas` varchar(50) NOT NULL,
  `status_validasi` varchar(20) NOT NULL DEFAULT 'Menunggu',
  `id_daftar` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `berkas`
--

INSERT INTO `berkas` (`id_berkas`, `nama_file`, `path_url`, `jenis_berkas`, `status_validasi`, `id_daftar`) VALUES
(5, 'index.jpg', 'uploads/berkas/7_ktm_20261206205303.jpg', 'Kartu Tanda Mahasiswa (KTM)', 'Valid', 7),
(6, 'index.jpg', 'uploads/berkas/7_pasfoto_20261206205311.jpg', 'Pasfoto Formal 3x4', 'Valid', 7),
(7, '9. User Interface (UI).pdf', 'uploads/berkas/7_cv_20261206205332.pdf', 'Curriculum Vitae (CV)', 'Valid', 7),
(8, 'WhatsApp Image 2026-12-06 at 17.47.22.jpeg', 'uploads/berkas/8_pasfoto_20261206214323.jpeg', 'Pasfoto Formal 3x4', 'Valid', 8),
(9, 'WhatsApp Image 2026-12-06 at 17.47.22.jpeg', 'uploads/berkas/8_ktm_20261206214339.jpeg', 'Kartu Tanda Mahasiswa (KTM)', 'Valid', 8),
(10, '01_28_Chairul+Rizal-Hal_1-11.pdf', 'uploads/berkas/8_cv_20261206214347.pdf', 'Curriculum Vitae (CV)', 'Valid', 8),
(11, 'VSM_Future_Sembung_Batik.drawio (1).png', 'uploads/berkas/9_ktm_20261206215152.png', 'Kartu Tanda Mahasiswa (KTM)', 'Valid', 9),
(12, 'VSM_Sembung_Batik_Cap-Future State VSM.drawio (1).png', 'uploads/berkas/9_pasfoto_20261206215204.png', 'Pasfoto Formal 3x4', 'Valid', 9),
(13, 'Singla & Sharma (2023).pdf', 'uploads/berkas/9_cv_20261206215215.pdf', 'Curriculum Vitae (CV)', 'Valid', 9);

-- --------------------------------------------------------

--
-- Table structure for table `divisi`
--

CREATE TABLE `divisi` (
  `id_divisi` int(11) NOT NULL,
  `nama_divisi` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `divisi`
--

INSERT INTO `divisi` (`id_divisi`, `nama_divisi`, `deskripsi`) VALUES
(1, 'Internal', 'Membangun kedekatan, kekeluargaan, dan keharmonisan antaranggota.'),
(2, 'Eksternal', 'Membangun relasi, menjalin kerja sama, dan memperluas hubungan organisasi.'),
(3, 'Media Informasi Kreatif', 'Mengelola informasi, publikasi, dokumentasi, dan konten kreatif.'),
(4, 'Sosial dan Masyarakat', 'Menyelenggarakan kegiatan sosial dan aksi kepedulian masyarakat.'),
(5, 'Ekonomi Kreatif', 'Mengembangkan kewirausahaan, mengelola usaha, dan kemandirian ekonomi.');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `id_daftar` int(11) NOT NULL,
  `nama_depan` varchar(100) NOT NULL,
  `nama_belakang` varchar(100) NOT NULL,
  `asal_daerah` varchar(100) NOT NULL,
  `program_studi` varchar(100) NOT NULL,
  `status_seleksi` varchar(30) NOT NULL DEFAULT 'Seleksi Berkas',
  `tgl_wawancara` date DEFAULT NULL,
  `jam_wawancara` varchar(50) DEFAULT NULL,
  `tempat_wawancara` varchar(100) DEFAULT NULL,
  `pewawancara` varchar(100) DEFAULT NULL,
  `konfirmasi_hadir` varchar(30) NOT NULL DEFAULT 'Belum Dikonfirmasi',
  `id_user` int(11) NOT NULL,
  `id_periode` int(11) NOT NULL,
  `id_divisi` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`id_daftar`, `nama_depan`, `nama_belakang`, `asal_daerah`, `program_studi`, `status_seleksi`, `tgl_wawancara`, `jam_wawancara`, `tempat_wawancara`, `pewawancara`, `konfirmasi_hadir`, `id_user`, `id_periode`, `id_divisi`) VALUES
(7, 'Andhika', 'Widianto', 'Madiun', 'Teknik Industri', 'Diterima', '2026-12-02', '09.00-10.00', 'Zoom', 'Admin BPH', 'Hadir', 14, 2, 2),
(8, 'ucuppp', 'pratama', 'Madiun', 'teknik industri', 'Diterima', '2026-12-07', '09.00 - 12.00', 'zoom', 'ketua', 'Hadir', 15, 2, 1),
(9, 'zainul', 'muttaqin', 'diy', 'seni', 'Diterima', '2026-12-06', '10.00', 'Zoom', 'Admin', 'Hadir', 16, 2, 1),
(10, 'Raihan', 'Fahrurrozi', 'Bantul', 'Teknik Sipil', 'Menunggu Berkas', NULL, NULL, NULL, NULL, 'Belum Dikonfirmasi', 18, 3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `penilaian`
--

CREATE TABLE `penilaian` (
  `id_nilai` int(11) NOT NULL,
  `skor_wawancara` int(11) NOT NULL,
  `catatan_admin` varchar(255) DEFAULT NULL,
  `keputusan_ketua` varchar(20) NOT NULL DEFAULT 'Menunggu',
  `id_daftar` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penilaian`
--

INSERT INTO `penilaian` (`id_nilai`, `skor_wawancara`, `catatan_admin`, `keputusan_ketua`, `id_daftar`) VALUES
(3, 100, '[Direkomendasikan Diterima] oke', 'Diterima', 7),
(4, 99, '[Direkomendasikan Diterima] wbnfhjkdfgeudghasndkj', 'Diterima', 8),
(5, 100, '[Direkomendasikan Diterima] oke', 'Diterima', 9);

-- --------------------------------------------------------

--
-- Table structure for table `periode`
--

CREATE TABLE `periode` (
  `id_periode` int(11) NOT NULL,
  `tahun_ajaran` varchar(20) NOT NULL,
  `status_buka` varchar(10) NOT NULL DEFAULT 'Buka',
  `tgl_mulai` date NOT NULL,
  `tgl_akhir` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `periode`
--

INSERT INTO `periode` (`id_periode`, `tahun_ajaran`, `status_buka`, `tgl_mulai`, `tgl_akhir`) VALUES
(1, '2026/2027', 'Tutup', '2026-09-01', '2026-10-15'),
(2, '2027/2028', 'Tutup', '2026-12-06', '2026-12-06'),
(3, '2027/2028', 'Buka', '2026-12-07', '2027-01-07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `status_akun` varchar(20) NOT NULL DEFAULT 'Aktif',
  `foto_profil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `role`, `status_akun`, `foto_profil`) VALUES
(2, 'admin_bph', '$2y$12$0cXlXA4Ejn2ATrkVqwZ/7.J66oAup2s4xg4PJ0YL4tYEhs.v3j2ZG', 'Admin_BPH', 'Aktif', NULL),
(12, 'ketua_immy', '$2y$12$y8bOt1DLZYJWSMod2Xec1.fJXUyoC0mGsSv7XOPYV.ydiHQ.m8Wae', 'Ketua', 'Aktif', NULL),
(14, 'andhikakw0@gmail.com', '$2y$12$AhojB8ohQ2iDw1uwMWDsDepMW5fF02A9aPmcwKgU/fqSx9VJoGkZ6', 'Anggota', 'Aktif', 'uploads/profil/profil_14_fa4d385ce17e.jpg'),
(15, 'mochamad123@gmail.com', '$2y$12$TPeFhRoxaDJ1Yj3b9Cy6xeOr7J0fjKHlYLmQ89c7LspliaGvNvbAa', 'Anggota', 'Aktif', NULL),
(16, 'zainul@gmail.com', '$2y$12$yxFwro5CfBu2mDXwGMLp/elb19lBUEE8yzqhaFn9TJZ1CyNhM1ubK', 'Anggota', 'Aktif', NULL),
(17, 'anggita@gmail.com', '$2y$12$4rxi8tsbj8f.frG4oPvEJOhvrzMqIjJ2l0Sz6NIIBV7WDLTvdACT2', 'Anggota', 'Aktif', NULL),
(18, 'raihanfighter123@gmail.com', '$2y$12$Y6HK.ck25Us0OjMkMWSvgeW8fyKXn9OnpUq7nnEFexX9Dsb8mAKxW', 'Anggota', 'Aktif', NULL),
(19, 'renaldi@gmail.com', '$2y$12$e6R.0NsIaZZQTz/dTs8WLe7Wbgkn4NptBKXgA9h79Xw0ItIoPofQ.', 'Anggota', 'Aktif', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `berkas`
--
ALTER TABLE `berkas`
  ADD PRIMARY KEY (`id_berkas`),
  ADD KEY `fk_berkas_pendaftaran` (`id_daftar`);

--
-- Indexes for table `divisi`
--
ALTER TABLE `divisi`
  ADD PRIMARY KEY (`id_divisi`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id_daftar`),
  ADD KEY `fk_pendaftaran_user` (`id_user`),
  ADD KEY `fk_pendaftaran_periode` (`id_periode`),
  ADD KEY `fk_pendaftaran_divisi` (`id_divisi`);

--
-- Indexes for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `fk_penilaian_pendaftaran` (`id_daftar`);

--
-- Indexes for table `periode`
--
ALTER TABLE `periode`
  ADD PRIMARY KEY (`id_periode`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `berkas`
--
ALTER TABLE `berkas`
  MODIFY `id_berkas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `divisi`
--
ALTER TABLE `divisi`
  MODIFY `id_divisi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  MODIFY `id_daftar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `penilaian`
--
ALTER TABLE `penilaian`
  MODIFY `id_nilai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `periode`
--
ALTER TABLE `periode`
  MODIFY `id_periode` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `berkas`
--
ALTER TABLE `berkas`
  ADD CONSTRAINT `fk_berkas_pendaftaran` FOREIGN KEY (`id_daftar`) REFERENCES `pendaftaran` (`id_daftar`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `fk_pendaftaran_divisi` FOREIGN KEY (`id_divisi`) REFERENCES `divisi` (`id_divisi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pendaftaran_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pendaftaran_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD CONSTRAINT `fk_penilaian_pendaftaran` FOREIGN KEY (`id_daftar`) REFERENCES `pendaftaran` (`id_daftar`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
