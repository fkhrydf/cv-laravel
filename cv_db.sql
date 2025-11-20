-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 20 Nov 2025 pada 13.54
-- Versi server: 8.4.3
-- Versi PHP: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `cvclassa_fakhriy_database`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `biodata`
--

CREATE TABLE `biodata` (
  `id` int NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `judul_cv` varchar(100) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `ringkasan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
;

--
-- Dumping data untuk tabel `biodata`
--

INSERT INTO `biodata` (`id`, `nama_lengkap`, `judul_cv`, `alamat`, `telepon`, `email`, `foto_url`, `ringkasan`) VALUES
(1, 'Muhammad Fakhriy Daffa Delyan', 'Web Developer | Freelancer', 'Jl. Selabintana, Kp. Nyangkokot No. 46', '+62 857 2060 4342', 'fakhriydaffa2410@gmail.com', 'assets/images/aing.jpg', 'Saya adalah seorang pengembang web yang juga mengampu di Universitas Muhammadiyah Sukabumi, dengan fokus pada pengembangan perangkat lunak, pemrograman web, dan penerapan teknologi modern dalam pembelajaran');

-- --------------------------------------------------------

--
-- Struktur dari tabel `keahlian`
--

CREATE TABLE `keahlian` (
  `id` int NOT NULL,
  `nama_keahlian` varchar(100) NOT NULL,
  `tingkat` enum('Dasar','Menengah','Mahir','Expert') DEFAULT NULL,
  `biodata_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
;

--
-- Dumping data untuk tabel `keahlian`
--

INSERT INTO `keahlian` (`id`, `nama_keahlian`, `tingkat`, `biodata_id`) VALUES
(1, 'CSS, JavaScript', 'Dasar', 1),
(2, 'PHP, MySQL, Basic Debugging', 'Menengah', 1),
(3, 'Excel', 'Dasar', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pendidikan`
--

CREATE TABLE `pendidikan` (
  `id` int NOT NULL,
  `nama_institusi` varchar(150) NOT NULL,
  `jenjang` varchar(50) NOT NULL,
  `jurusan` varchar(100) NOT NULL,
  `tahun_masuk` year NOT NULL,
  `tahun_lulus` year DEFAULT NULL,
  `deskripsi` text,
  `biodata_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
;

--
-- Dumping data untuk tabel `pendidikan`
--

INSERT INTO `pendidikan` (`id`, `nama_institusi`, `jenjang`, `jurusan`, `tahun_masuk`, `tahun_lulus`, `deskripsi`, `biodata_id`) VALUES
(1, 'SDN 1 Selabintana', 'Sekolah Dasar', '', '2011', '2017', 'Memulai pendidikan di SDN 1 Selabintana', 1),
(2, 'SMPN 2 Kota Sukabumi', 'Sekolah Menengah Pertama', '', '2017', '2020', NULL, 1),
(3, 'SMK Pasim Plus Kota Sukabumi', 'Sekolah Menengah Kejuruan', 'Rekayasa Perangkat Lunak (RPL)', '2020', '2023', 'Mempelajari dasar-dasar pemrograman, database, dan pengembangan web.\r\nTerlibat dalam proyek aplikasi sederhana dan praktikum.\r\nMenyelesaikan PKL di Politeknik Sukabumi.', 1),
(4, 'Universitas Muhammadiyah Sukabumi', 'Perguruan Tinggi', 'Teknik Informatika', '2023', '2027', 'Saat ini masih menjalani pendidikan di Universitas Muhammadiyah Sukabumi', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengalaman`
--

CREATE TABLE `pengalaman` (
  `id` int NOT NULL,
  `jenis` enum('Pekerjaan','Organisasi','Magang','Proyek') NOT NULL,
  `judul` varchar(150) NOT NULL,
  `nama_tempat` varchar(150) DEFAULT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `deskripsi` text,
  `biodata_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
;

--
-- Dumping data untuk tabel `pengalaman`
--

INSERT INTO `pengalaman` (`id`, `jenis`, `judul`, `nama_tempat`, `tanggal_mulai`, `tanggal_selesai`, `deskripsi`, `biodata_id`) VALUES
(1, 'Magang', 'Praktik Kerja Lapangan (PKL)', 'Politeknik Sukabumi', '2022-07-26', '2022-09-30', 'Melaksanakan PKL di Politeknik Sukabumi dengan tugas utama mendukung proses pengembangan dan pemeliharaan sistem informasi. Kegiatan meliputi pembuatan halaman web sederhana, pengelolaan database dasar, perbaikan error minor pada sistem internal, serta membantu tim IT dalam instalasi software dan troubleshooting perangkat komputer. Selain itu juga merangkai jaringan internet di sekitar lokasi.', 1),
(2, 'Proyek', 'Membuat Chat App', 'SMK Pasim Plus ', '2022-12-01', '2023-02-09', 'Merupakan bagian dari program PKL, chat app yang dibuat untuk memenuhi nilai ujikom pada saat itu', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `portofolio`
--

CREATE TABLE `portofolio` (
  `id` int NOT NULL,
  `judul` varchar(150) NOT NULL,
  `deskripsi` text,
  `link_url` varchar(255) DEFAULT NULL,
  `tahun` year DEFAULT NULL,
  `biodata_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
;

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `biodata`
--
ALTER TABLE `biodata`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `keahlian`
--
ALTER TABLE `keahlian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biodata_id` (`biodata_id`);

--
-- Indeks untuk tabel `pendidikan`
--
ALTER TABLE `pendidikan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biodata_id` (`biodata_id`);

--
-- Indeks untuk tabel `pengalaman`
--
ALTER TABLE `pengalaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biodata_id` (`biodata_id`);

--
-- Indeks untuk tabel `portofolio`
--
ALTER TABLE `portofolio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biodata_id` (`biodata_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `biodata`
--
ALTER TABLE `biodata`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `keahlian`
--
ALTER TABLE `keahlian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `pendidikan`
--
ALTER TABLE `pendidikan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `pengalaman`
--
ALTER TABLE `pengalaman`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `portofolio`
--
ALTER TABLE `portofolio`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `keahlian`
--
ALTER TABLE `keahlian`
  ADD CONSTRAINT `keahlian_ibfk_1` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pendidikan`
--
ALTER TABLE `pendidikan`
  ADD CONSTRAINT `pendidikan_ibfk_1` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengalaman`
--
ALTER TABLE `pengalaman`
  ADD CONSTRAINT `pengalaman_ibfk_1` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `portofolio`
--
ALTER TABLE `portofolio`
  ADD CONSTRAINT `portofolio_ibfk_1` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
