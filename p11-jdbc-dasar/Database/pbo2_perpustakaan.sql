-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versi server:                 8.4.3 - MySQL Community Server - GPL
-- OS Server:                    Win64
-- HeidiSQL Versi:               12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Membuang struktur basisdata untuk pbo2_perpustakaan
CREATE DATABASE IF NOT EXISTS `pbo2_perpustakaan` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pbo2_perpustakaan`;

-- membuang struktur untuk table pbo2_perpustakaan.anggota
CREATE TABLE IF NOT EXISTS `anggota` (
  `id` int NOT NULL AUTO_INCREMENT,
  `npm` char(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `npm` (`npm`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel pbo2_perpustakaan.anggota: ~6 rows (lebih kurang)
INSERT INTO `anggota` (`id`, `npm`, `nama`, `prodi`, `email`) VALUES
	(1, '2410010001', 'Siti Rahmah', 'Teknik Informatika', 'siti@contoh.com'),
	(2, '2410010002', 'Budi Santoso', 'Sistem Informasi', 'budi@contoh.com'),
	(3, '2410010003', 'Nur Aisyah', 'Teknik Informatika', 'aisyah@contoh.com'),
	(4, '2410010004', 'Ahmad Fauzi', 'Teknik Informatika', NULL),
	(5, '2410020005', 'Rizky Pratama', 'Sistem Informasi', 'rizky@contoh.com'),
	(6, '2410020006', 'Dewi Lestari', 'Teknik Informatika', 'dewi@contoh.com');

-- membuang struktur untuk table pbo2_perpustakaan.buku
CREATE TABLE IF NOT EXISTS `buku` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `judul` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `penulis` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun` smallint NOT NULL,
  `stok` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`),
  CONSTRAINT `cek_stok` CHECK ((`stok` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel pbo2_perpustakaan.buku: ~8 rows (lebih kurang)
INSERT INTO `buku` (`id`, `kode`, `judul`, `penulis`, `tahun`, `stok`) VALUES
	(1, 'PBO-001', 'Core Java Fundamentals', 'Cay S. Horstmann', 2024, 2),
	(2, 'PBO-002', 'Java How to Program', 'Paul Deitel', 2017, 1),
	(3, 'RPL-001', 'UML Distilled', 'Martin Fowler', 2003, 2),
	(4, 'RPL-002', 'Clean Code', 'Robert C. Martin', 2008, 1),
	(5, 'HCI-001', 'Don\'t Make Me Think', 'Steve Krug', 2014, 1),
	(6, 'BD-001', 'Sistem Basis Data', 'Abdul Kadir', 2019, 3),
	(7, 'JRK-001', 'Jaringan Komputer', 'Andrew S. Tanenbaum', 2021, 2),
	(8, 'GIT-001', 'Pro Git', 'Scott Chacon', 2014, 3);

-- membuang struktur untuk table pbo2_perpustakaan.peminjaman
CREATE TABLE IF NOT EXISTS `peminjaman` (
  `id` int NOT NULL AUTO_INCREMENT,
  `anggota_id` int NOT NULL,
  `buku_id` int NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `denda` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_peminjaman_anggota` (`anggota_id`),
  KEY `fk_peminjaman_buku` (`buku_id`),
  CONSTRAINT `fk_peminjaman_anggota` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `fk_peminjaman_buku` FOREIGN KEY (`buku_id`) REFERENCES `buku` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel pbo2_perpustakaan.peminjaman: ~8 rows (lebih kurang)
INSERT INTO `peminjaman` (`id`, `anggota_id`, `buku_id`, `tanggal_pinjam`, `jatuh_tempo`, `tanggal_kembali`, `denda`) VALUES
	(1, 1, 1, '2026-09-01', '2026-09-08', '2026-09-07', 0),
	(2, 2, 3, '2026-09-02', '2026-09-09', '2026-09-12', 3000),
	(3, 3, 1, '2026-09-05', '2026-09-12', NULL, 0),
	(4, 4, 5, '2026-09-11', '2026-09-18', NULL, 0),
	(5, 1, 8, '2026-09-14', '2026-09-21', '2026-09-20', 0),
	(6, 5, 2, '2026-09-15', '2026-09-22', NULL, 0),
	(7, 6, 1, '2026-09-20', '2026-09-27', '2026-09-30', 3000),
	(8, 2, 6, '2026-09-25', '2026-10-02', NULL, 0);

-- membuang struktur untuk table pbo2_perpustakaan.pengguna
CREATE TABLE IF NOT EXISTS `pengguna` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel pbo2_perpustakaan.pengguna: ~2 rows (lebih kurang)
INSERT INTO `pengguna` (`id`, `username`, `password_hash`, `nama`) VALUES
	(1, 'admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'Administrator'),
	(2, 'petugas', '2dad904f71aa0dcf6ea1addaa084a5865ffe448e4d3f900668e1cc7e7b6153d7', 'Petugas Perpustakaan');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
