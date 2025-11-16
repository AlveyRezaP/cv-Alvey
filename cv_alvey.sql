-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 16, 2025 at 05:24 AM
-- Server version: 11.4.4-MariaDB-log
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cv_alvey`
--

-- --------------------------------------------------------

--
-- Table structure for table `biodata`
--

CREATE TABLE `biodata` (
  `id` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `foto_profil` varchar(100) NOT NULL,
  `tagline` varchar(100) NOT NULL,
  `tentang_saya` text NOT NULL,
  `telepon` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `alamat` varchar(100) NOT NULL,
  `tgl_lahir` date NOT NULL,
  `link_linkedin` varchar(255) DEFAULT NULL,
  `link_github` varchar(255) DEFAULT NULL,
  `link_instagram` varchar(255) DEFAULT NULL,
  `link_facebook` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `biodata`
--

INSERT INTO `biodata` (`id`, `nama_lengkap`, `foto_profil`, `tagline`, `tentang_saya`, `telepon`, `email`, `alamat`, `tgl_lahir`, `link_linkedin`, `link_github`, `link_instagram`, `link_facebook`) VALUES
(1, 'Alvey Reza Pahlevi', 'profile.png', 'Mahasiswa Teknik Informatika & Junior Web Developer', 'Saya adalah mahasiswa Teknik Informatika di Universitas Muhammadiyah Sukabumi dengan fokus kuat pada pengembangan web. Saya memiliki pengalaman praktis dalam membangun aplikasi, termasuk proyek e-commerce menggunakan Laravel 8 dan MySQL. Saya antusias untuk terus belajar dan menerapkan teknologi web modern untuk menciptakan solusi digital yang fungsional dan efektif.', '08987544093', 'rezapahlevialvey@gmail.com', 'Sukabumi, Indonesia', '2006-01-02', 'https://www.linkedin.com/in/alvey-reza-pahlevi-7b3999293/', 'https://github.com/AlveyRezaP', 'https://www.instagram.com/alvey_reza_pahlevi/', 'https://www.facebook.com/alvey.alvey.923');

-- --------------------------------------------------------

--
-- Table structure for table `keahlian`
--

CREATE TABLE `keahlian` (
  `id` int(11) NOT NULL,
  `nama_keahlian` varchar(50) NOT NULL,
  `tingkat` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `keahlian`
--

INSERT INTO `keahlian` (`id`, `nama_keahlian`, `tingkat`) VALUES
(1, 'Laravel 8', 'Proficient (Cukup Mahir)'),
(2, 'MySQL', 'Proficient (Cukup Mahir)'),
(3, 'HTML', 'Proficient (Cukup Mahir)'),
(4, 'CSS', 'Proficient (Cukup Mahir)'),
(5, 'JavaScript', 'Familiar (Dasar)'),
(6, 'Bahasa Inggris', 'Familiar (Dasar/Pasif)');

-- --------------------------------------------------------

--
-- Table structure for table `pendidikan`
--

CREATE TABLE `pendidikan` (
  `id` int(11) NOT NULL,
  `nama_institusi` varchar(100) NOT NULL,
  `jenjang` varchar(100) NOT NULL,
  `tahun` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pendidikan`
--

INSERT INTO `pendidikan` (`id`, `nama_institusi`, `jenjang`, `tahun`, `deskripsi`) VALUES
(1, 'Universitas Muhammadiyah Sukabumi', 'S1 Teknik Informatika', '2023 - Sekarang', 'Mendalami fundamental dan lanjutan pengembangan web, termasuk framework PHP modern dan manajemen basis data.'),
(2, 'SMKN 2 Sukabumi', 'Rekayasa Perangkat Lunak (RPL)', '2020 - 2023', 'Mempelajari dasar-dasar rekayasa perangkat lunak, algoritma, dan pengembangan aplikasi web.');

-- --------------------------------------------------------

--
-- Table structure for table `pengalaman`
--

CREATE TABLE `pengalaman` (
  `id` int(11) NOT NULL,
  `posisi` varchar(100) NOT NULL,
  `perusahaan` varchar(100) NOT NULL,
  `tahun` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengalaman`
--

INSERT INTO `pengalaman` (`id`, `posisi`, `perusahaan`, `tahun`, `deskripsi`) VALUES
(1, 'Web Developer (Internship)', 'DISKOMINFO Kota Sukabumi', 'Feb 2022 - Apr 2022', 'Terlibat dalam pengembangan dan pemeliharaan website e-commerce internal.\nMenerapkan framework Laravel 8 untuk membangun fitur-fitur utama.\nBerkontribusi dalam slicing desain (HTML/CSS) dan pengelolaan basis data.'),
(2, 'Peserta Uji Kompetensi (BNSP)', 'LSP SMKN 2 Sukabumi', 'Okt 2022', 'Mengikuti dan menyelesaikan Uji Kompetensi Keahlian (UKK) klaster Pemrograman Web.\nDisertifikasi oleh BNSP (Badan Nasional Sertifikasi Profesi) untuk standar kompetensi pengembangan web.');

-- --------------------------------------------------------

--
-- Table structure for table `portofolio`
--

CREATE TABLE `portofolio` (
  `id` int(11) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portofolio`
--

INSERT INTO `portofolio` (`id`, `judul`, `deskripsi`) VALUES
(1, 'Web Development (E-Commerce)', 'Berpengalaman membangun aplikasi e-commerce fungsional dari awal menggunakan framework Laravel 8, PHP, dan basis data MySQL.'),
(2, 'Database Management', 'Mampu merancang, mengimplementasikan, dan mengelola struktur basis data relasional menggunakan MySQL untuk mendukung kebutuhan aplikasi.'),
(3, 'Responsive Slicing (HTML/CSS)', 'Mampu mengkonversi desain UI/UX menjadi halaman web yang responsive dan fungsional menggunakan HTML5 dan CSS3.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `biodata`
--
ALTER TABLE `biodata`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `keahlian`
--
ALTER TABLE `keahlian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pendidikan`
--
ALTER TABLE `pendidikan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengalaman`
--
ALTER TABLE `pengalaman`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portofolio`
--
ALTER TABLE `portofolio`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `biodata`
--
ALTER TABLE `biodata`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `keahlian`
--
ALTER TABLE `keahlian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pendidikan`
--
ALTER TABLE `pendidikan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pengalaman`
--
ALTER TABLE `pengalaman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `portofolio`
--
ALTER TABLE `portofolio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
