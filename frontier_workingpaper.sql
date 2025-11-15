-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 20, 2025 at 03:28 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `frontier_workingpaper`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `id_registrasi` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `id_registrasi`, `email`, `password`) VALUES
(1, 1, 'admin@ti.ac.id', 'admin123'),
(2, 1, 'admin@ti.ac.id', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `arsip_workingpaper`
--

CREATE TABLE `arsip_workingpaper` (
  `id_arsip` int(11) NOT NULL,
  `id_draft` int(11) NOT NULL,
  `id_review` int(11) DEFAULT NULL,
  `id_publish` int(11) DEFAULT NULL,
  `id_profil_dosen` int(11) DEFAULT NULL,
  `id_profil_mahasiswa` int(11) DEFAULT NULL,
  `status` enum('draft','reviewed','published','final') DEFAULT 'draft',
  `tanggal_arsip` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `arsip_workingpaper`
--

INSERT INTO `arsip_workingpaper` (`id_arsip`, `id_draft`, `id_review`, `id_publish`, `id_profil_dosen`, `id_profil_mahasiswa`, `status`, `tanggal_arsip`) VALUES
(1, 1, 1, 1, 1, 1, 'published', '2025-10-18 11:31:41');

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id_dosen` int(11) NOT NULL,
  `id_registrasi` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id_dosen`, `id_registrasi`, `email`, `password`) VALUES
(2, 2, 'dosen1@ti.ac.id', 'dosen123');

-- --------------------------------------------------------

--
-- Table structure for table `draft_workingpaper`
--

CREATE TABLE `draft_workingpaper` (
  `id_draft` int(11) NOT NULL,
  `id_mahasiswa` int(11) NOT NULL,
  `id_dosen` int(11) NOT NULL,
  `id_profil_mahasiswa` int(11) NOT NULL,
  `id_profil_dosen` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `abstrak` text DEFAULT NULL,
  `afiliasi` varchar(255) DEFAULT NULL,
  `referensi` text DEFAULT NULL,
  `file` longblob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `draft_workingpaper`
--

INSERT INTO `draft_workingpaper` (`id_draft`, `id_mahasiswa`, `id_dosen`, `id_profil_mahasiswa`, `id_profil_dosen`, `judul`, `abstrak`, `afiliasi`, `referensi`, `file`) VALUES
(1, 3, 2, 1, 1, 'Analisis Penerapan Sistem Informasi Publikasi Ilmiah pada Koperasi Mahasiswa', 'Penelitian ini membahas penerapan sistem informasi dalam pengelolaan working paper berbasis digital.', 'Universitas Teknologi Frontier', 'Undang-Undang Koperasi No.25/1992; Peraturan Menteri Pendidikan dan Kebudayaan No.3/2020.', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `id_login` int(11) NOT NULL,
  `id_registrasi` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `jabatan` enum('dosen','mahasiswa','admin','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`id_login`, `id_registrasi`, `email`, `password`, `jabatan`) VALUES
(1, 1, 'admin@ti.ac.id', 'admin123', 'admin'),
(2, 2, 'dosen1@ti.ac.id', 'dosen123', 'dosen'),
(3, 3, 'mahasiswa1@ti.ac.id', 'mhs123', 'mahasiswa'),
(4, 4, 'mahasiswa2@ti.ac.id', 'mhs456', 'mahasiswa');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_mahasiswa` int(11) NOT NULL,
  `id_registrasi` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `id_registrasi`, `email`, `password`) VALUES
(3, 3, 'mahasiswa1@ti.ac.id', 'mhs123'),
(4, 4, 'mahasiswa2@ti.ac.id', 'mhs456');

-- --------------------------------------------------------

--
-- Table structure for table `profil_dosen`
--

CREATE TABLE `profil_dosen` (
  `id_profil_dosen` int(11) NOT NULL,
  `id_dosen` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nip` varchar(30) NOT NULL,
  `bidang_keahlian` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profil_dosen`
--

INSERT INTO `profil_dosen` (`id_profil_dosen`, `id_dosen`, `nama`, `nip`, `bidang_keahlian`) VALUES
(1, 2, 'Dr. Budi Santosa', '19750112 200501 1 001', 'Manajemen Riset dan Publikasi Ilmiah');

-- --------------------------------------------------------

--
-- Table structure for table `profil_mahasiswa`
--

CREATE TABLE `profil_mahasiswa` (
  `id_profil_mahasiswa` int(11) NOT NULL,
  `id_mahasiswa` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `angkatan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profil_mahasiswa`
--

INSERT INTO `profil_mahasiswa` (`id_profil_mahasiswa`, `id_mahasiswa`, `nama`, `nim`, `angkatan`) VALUES
(1, 3, 'Andi Pratama', '21051001', 2021),
(2, 4, 'Siti Rahma', '21051002', 2021);

-- --------------------------------------------------------

--
-- Table structure for table `publish_workingpaper`
--

CREATE TABLE `publish_workingpaper` (
  `id_publish` int(11) NOT NULL,
  `id_draft` int(11) NOT NULL,
  `id_review` int(11) NOT NULL,
  `id_profil_mahasiswa` int(11) NOT NULL,
  `id_profil_dosen` int(11) NOT NULL,
  `id_admin` int(11) DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `tipe` enum('workingpaper','jurnal') DEFAULT 'workingpaper',
  `tanggal_publish` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `publish_workingpaper`
--

INSERT INTO `publish_workingpaper` (`id_publish`, `id_draft`, `id_review`, `id_profil_mahasiswa`, `id_profil_dosen`, `id_admin`, `judul`, `tipe`, `tanggal_publish`) VALUES
(1, 1, 1, 1, 1, 1, 'Analisis Penerapan Sistem Informasi Publikasi Ilmiah pada Koperasi Mahasiswa', 'workingpaper', '2025-10-18');

-- --------------------------------------------------------

--
-- Table structure for table `registrasi`
--

CREATE TABLE `registrasi` (
  `id_registrasi` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `jabatan` enum('Mahasiswa','Dosen','Admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registrasi`
--

INSERT INTO `registrasi` (`id_registrasi`, `email`, `password`, `jabatan`) VALUES
(1, 'admin@ti.ac.id', 'admin123', 'Admin'),
(2, 'dosen1@ti.ac.id', 'dosen123', 'Dosen'),
(3, 'mahasiswa1@ti.ac.id', 'mhs123', 'Mahasiswa'),
(4, 'mahasiswa2@ti.ac.id', 'mhs456', 'Mahasiswa');

-- --------------------------------------------------------

--
-- Table structure for table `review_draft`
--

CREATE TABLE `review_draft` (
  `id_review` int(11) NOT NULL,
  `id_draft` int(11) NOT NULL,
  `id_profil_dosen` int(11) NOT NULL,
  `komentar` text DEFAULT NULL,
  `approval_draft` enum('approve','rejected','revisi','published') DEFAULT 'revisi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review_draft`
--

INSERT INTO `review_draft` (`id_review`, `id_draft`, `id_profil_dosen`, `komentar`, `approval_draft`) VALUES
(1, 1, 1, 'Perlu revisi pada metodologi dan penambahan data kuantitatif.', 'revisi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD KEY `fk_admin_registrasi` (`id_registrasi`);

--
-- Indexes for table `arsip_workingpaper`
--
ALTER TABLE `arsip_workingpaper`
  ADD PRIMARY KEY (`id_arsip`),
  ADD KEY `id_draft` (`id_draft`),
  ADD KEY `id_review` (`id_review`),
  ADD KEY `id_publish` (`id_publish`),
  ADD KEY `id_profil_dosen` (`id_profil_dosen`),
  ADD KEY `id_profil_mahasiswa` (`id_profil_mahasiswa`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_dosen`),
  ADD KEY `fk_dosen_registrasi` (`id_registrasi`);

--
-- Indexes for table `draft_workingpaper`
--
ALTER TABLE `draft_workingpaper`
  ADD PRIMARY KEY (`id_draft`),
  ADD KEY `id_mahasiswa` (`id_mahasiswa`),
  ADD KEY `id_dosen` (`id_dosen`),
  ADD KEY `id_profil_mahasiswa` (`id_profil_mahasiswa`),
  ADD KEY `id_profil_dosen` (`id_profil_dosen`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id_login`),
  ADD KEY `id_registrasi` (`id_registrasi`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_mahasiswa`),
  ADD KEY `fk_mahasiswa_registrasi` (`id_registrasi`);

--
-- Indexes for table `profil_dosen`
--
ALTER TABLE `profil_dosen`
  ADD PRIMARY KEY (`id_profil_dosen`),
  ADD KEY `id_dosen` (`id_dosen`);

--
-- Indexes for table `profil_mahasiswa`
--
ALTER TABLE `profil_mahasiswa`
  ADD PRIMARY KEY (`id_profil_mahasiswa`),
  ADD KEY `id_mahasiswa` (`id_mahasiswa`);

--
-- Indexes for table `publish_workingpaper`
--
ALTER TABLE `publish_workingpaper`
  ADD PRIMARY KEY (`id_publish`),
  ADD KEY `id_draft` (`id_draft`),
  ADD KEY `id_review` (`id_review`),
  ADD KEY `id_profil_mahasiswa` (`id_profil_mahasiswa`),
  ADD KEY `id_profil_dosen` (`id_profil_dosen`),
  ADD KEY `id_admin` (`id_admin`);

--
-- Indexes for table `registrasi`
--
ALTER TABLE `registrasi`
  ADD PRIMARY KEY (`id_registrasi`);

--
-- Indexes for table `review_draft`
--
ALTER TABLE `review_draft`
  ADD PRIMARY KEY (`id_review`),
  ADD KEY `id_draft` (`id_draft`),
  ADD KEY `id_profil_dosen` (`id_profil_dosen`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `arsip_workingpaper`
--
ALTER TABLE `arsip_workingpaper`
  MODIFY `id_arsip` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id_dosen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `draft_workingpaper`
--
ALTER TABLE `draft_workingpaper`
  MODIFY `id_draft` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `login`
--
ALTER TABLE `login`
  MODIFY `id_login` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id_mahasiswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `profil_dosen`
--
ALTER TABLE `profil_dosen`
  MODIFY `id_profil_dosen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `profil_mahasiswa`
--
ALTER TABLE `profil_mahasiswa`
  MODIFY `id_profil_mahasiswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `publish_workingpaper`
--
ALTER TABLE `publish_workingpaper`
  MODIFY `id_publish` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `registrasi`
--
ALTER TABLE `registrasi`
  MODIFY `id_registrasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `review_draft`
--
ALTER TABLE `review_draft`
  MODIFY `id_review` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `fk_admin_registrasi` FOREIGN KEY (`id_registrasi`) REFERENCES `registrasi` (`id_registrasi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `arsip_workingpaper`
--
ALTER TABLE `arsip_workingpaper`
  ADD CONSTRAINT `arsip_workingpaper_ibfk_1` FOREIGN KEY (`id_draft`) REFERENCES `draft_workingpaper` (`id_draft`) ON DELETE CASCADE,
  ADD CONSTRAINT `arsip_workingpaper_ibfk_2` FOREIGN KEY (`id_review`) REFERENCES `review_draft` (`id_review`) ON DELETE SET NULL,
  ADD CONSTRAINT `arsip_workingpaper_ibfk_3` FOREIGN KEY (`id_publish`) REFERENCES `publish_workingpaper` (`id_publish`) ON DELETE SET NULL,
  ADD CONSTRAINT `arsip_workingpaper_ibfk_4` FOREIGN KEY (`id_profil_dosen`) REFERENCES `profil_dosen` (`id_profil_dosen`) ON DELETE SET NULL,
  ADD CONSTRAINT `arsip_workingpaper_ibfk_5` FOREIGN KEY (`id_profil_mahasiswa`) REFERENCES `profil_mahasiswa` (`id_profil_mahasiswa`) ON DELETE SET NULL;

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `dosen_ibfk_1` FOREIGN KEY (`id_dosen`) REFERENCES `login` (`id_login`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dosen_registrasi` FOREIGN KEY (`id_registrasi`) REFERENCES `registrasi` (`id_registrasi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `draft_workingpaper`
--
ALTER TABLE `draft_workingpaper`
  ADD CONSTRAINT `draft_workingpaper_ibfk_1` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE CASCADE,
  ADD CONSTRAINT `draft_workingpaper_ibfk_2` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE,
  ADD CONSTRAINT `draft_workingpaper_ibfk_3` FOREIGN KEY (`id_profil_mahasiswa`) REFERENCES `profil_mahasiswa` (`id_profil_mahasiswa`) ON DELETE CASCADE,
  ADD CONSTRAINT `draft_workingpaper_ibfk_4` FOREIGN KEY (`id_profil_dosen`) REFERENCES `profil_dosen` (`id_profil_dosen`) ON DELETE CASCADE;

--
-- Constraints for table `login`
--
ALTER TABLE `login`
  ADD CONSTRAINT `login_ibfk_1` FOREIGN KEY (`id_registrasi`) REFERENCES `registrasi` (`id_registrasi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `fk_mahasiswa_registrasi` FOREIGN KEY (`id_registrasi`) REFERENCES `registrasi` (`id_registrasi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_mahasiswa`) REFERENCES `login` (`id_login`) ON DELETE CASCADE;

--
-- Constraints for table `profil_dosen`
--
ALTER TABLE `profil_dosen`
  ADD CONSTRAINT `profil_dosen_ibfk_1` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE;

--
-- Constraints for table `profil_mahasiswa`
--
ALTER TABLE `profil_mahasiswa`
  ADD CONSTRAINT `profil_mahasiswa_ibfk_1` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE CASCADE;

--
-- Constraints for table `publish_workingpaper`
--
ALTER TABLE `publish_workingpaper`
  ADD CONSTRAINT `publish_workingpaper_ibfk_1` FOREIGN KEY (`id_draft`) REFERENCES `draft_workingpaper` (`id_draft`) ON DELETE CASCADE,
  ADD CONSTRAINT `publish_workingpaper_ibfk_2` FOREIGN KEY (`id_review`) REFERENCES `review_draft` (`id_review`) ON DELETE CASCADE,
  ADD CONSTRAINT `publish_workingpaper_ibfk_3` FOREIGN KEY (`id_profil_mahasiswa`) REFERENCES `profil_mahasiswa` (`id_profil_mahasiswa`) ON DELETE CASCADE,
  ADD CONSTRAINT `publish_workingpaper_ibfk_4` FOREIGN KEY (`id_profil_dosen`) REFERENCES `profil_dosen` (`id_profil_dosen`) ON DELETE CASCADE,
  ADD CONSTRAINT `publish_workingpaper_ibfk_5` FOREIGN KEY (`id_admin`) REFERENCES `admin` (`id_admin`) ON DELETE SET NULL;

--
-- Constraints for table `review_draft`
--
ALTER TABLE `review_draft`
  ADD CONSTRAINT `review_draft_ibfk_1` FOREIGN KEY (`id_draft`) REFERENCES `draft_workingpaper` (`id_draft`) ON DELETE CASCADE,
  ADD CONSTRAINT `review_draft_ibfk_2` FOREIGN KEY (`id_profil_dosen`) REFERENCES `profil_dosen` (`id_profil_dosen`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
