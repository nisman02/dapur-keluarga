-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 28, 2026 at 03:40 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dapur_keluarga`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`, `nama_lengkap`) VALUES
(1, 'admin', '$2y$10$ESLonBulO3y0Y2dvsP8X9eHQUExRyy/wJvUB7OYFMZAbXjemMKqAm', 'Admin Dapur Keluarga');

-- --------------------------------------------------------

--
-- Table structure for table `bahan_resep`
--

CREATE TABLE `bahan_resep` (
  `id_bahan` int NOT NULL,
  `id_resep` int NOT NULL,
  `nama_bahan` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` decimal(8,2) NOT NULL DEFAULT '1.00',
  `satuan` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'secukupnya'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bahan_resep`
--

INSERT INTO `bahan_resep` (`id_bahan`, `id_resep`, `nama_bahan`, `jumlah`, `satuan`) VALUES
(86, 12, 'Teh celup', 2.00, 'kantong'),
(87, 12, 'Air panas', 400.00, 'mililiter'),
(88, 12, 'Gula pasir', 3.00, 'sendok makan'),
(89, 12, 'Lemon', 1.00, 'buah'),
(90, 12, 'Es batu', 1.00, 'secukupnya'),
(91, 11, 'Kentang', 500.00, 'gram'),
(92, 11, 'Telur', 2.00, 'butir'),
(93, 11, 'Bawang putih', 2.00, 'siung'),
(94, 11, 'Bawang goreng', 2.00, 'sendok makan'),
(95, 11, 'Seledri cincang', 1.00, 'sendok makan'),
(96, 11, 'Garam', 1.00, 'sendok teh'),
(97, 11, 'Pala bubuk', 0.25, 'sendok teh'),
(98, 11, 'Minyak goreng', 300.00, 'mililiter'),
(99, 10, 'Pisang kepok', 6.00, 'buah'),
(100, 10, 'Tepung terigu', 100.00, 'gram'),
(101, 10, 'Tepung beras', 2.00, 'sendok makan'),
(102, 10, 'Gula pasir', 2.00, 'sendok makan'),
(103, 10, 'Garam', 0.25, 'sendok teh'),
(104, 10, 'Air', 150.00, 'mililiter'),
(105, 10, 'Minyak goreng', 300.00, 'mililiter'),
(106, 9, 'Wortel', 1.00, 'buah'),
(107, 9, 'Kentang', 1.00, 'buah'),
(108, 9, 'Buncis', 100.00, 'gram'),
(109, 9, 'Bawang putih', 3.00, 'siung'),
(110, 9, 'Air', 800.00, 'mililiter'),
(111, 9, 'Garam', 1.00, 'sendok teh'),
(112, 9, 'Merica bubuk', 0.25, 'sendok teh'),
(113, 8, 'Ayam', 500.00, 'gram'),
(114, 8, 'Air', 1.50, 'liter'),
(115, 8, 'Bawang putih', 4.00, 'siung'),
(116, 8, 'Bawang merah', 5.00, 'siung'),
(117, 8, 'Kunyit', 2.00, 'ruas jari'),
(118, 8, 'Serai', 2.00, 'batang'),
(119, 8, 'Daun jeruk', 3.00, 'lembar'),
(120, 8, 'Soun', 50.00, 'gram'),
(121, 8, 'Telur rebus', 2.00, 'butir'),
(122, 8, 'Garam', 1.50, 'sendok teh'),
(123, 7, 'Telur', 2.00, 'butir'),
(124, 7, 'Wortel parut', 2.00, 'sendok makan'),
(125, 7, 'Tomat cincang', 2.00, 'sendok makan'),
(126, 7, 'Daun bawang', 1.00, 'batang'),
(127, 7, 'Garam', 0.25, 'sendok teh'),
(128, 7, 'Minyak goreng', 1.00, 'sendok makan'),
(129, 6, 'Beras', 150.00, 'gram'),
(130, 6, 'Air', 1.20, 'liter'),
(131, 6, 'Dada ayam', 200.00, 'gram'),
(132, 6, 'Daun bawang', 2.00, 'batang'),
(133, 6, 'Bawang goreng', 3.00, 'sendok makan'),
(134, 6, 'Garam', 1.00, 'sendok teh'),
(135, 6, 'Kaldu bubuk', 1.00, 'sendok teh'),
(136, 5, 'Ayam potong', 1.00, 'kilogram'),
(137, 5, 'Bawang putih', 4.00, 'siung'),
(138, 5, 'Bawang merah', 5.00, 'siung'),
(139, 5, 'Kunyit', 2.00, 'ruas jari'),
(140, 5, 'Ketumbar bubuk', 1.00, 'sendok teh'),
(141, 5, 'Garam', 1.00, 'sendok teh'),
(142, 5, 'Air', 400.00, 'mililiter'),
(143, 5, 'Minyak goreng', 300.00, 'mililiter'),
(162, 13, 'Agar-agar bubuk', 1.00, 'bungkus'),
(163, 13, 'Susu cair', 500.00, 'mililiter'),
(164, 13, 'Air', 300.00, 'mililiter'),
(165, 13, 'Cokelat bubuk', 3.00, 'sendok makan'),
(166, 13, 'Gula pasir', 100.00, 'gram'),
(167, 13, 'Garam', 1.00, 'secukupnya'),
(168, 16, 'Bawang', 1.00, '1');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_resep`
--

CREATE TABLE `kategori_resep` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori_resep`
--

INSERT INTO `kategori_resep` (`id_kategori`, `nama_kategori`) VALUES
(11, 'Camilan'),
(13, 'Dessert'),
(10, 'Gorengan'),
(5, 'Lauk Pauk'),
(16, 'Makanan'),
(15, 'Makanan Berat'),
(4, 'Makanan Utama'),
(7, 'Masakan Telur'),
(12, 'Minuman'),
(6, 'Sarapan'),
(9, 'Sayuran'),
(8, 'Sup dan Soto');

-- --------------------------------------------------------

--
-- Table structure for table `langkah_resep`
--

CREATE TABLE `langkah_resep` (
  `id_langkah` int NOT NULL,
  `id_resep` int NOT NULL,
  `nomor_urut` int NOT NULL,
  `instruksi` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `langkah_resep`
--

INSERT INTO `langkah_resep` (`id_langkah`, `id_resep`, `nomor_urut`, `instruksi`) VALUES
(65, 12, 1, 'Seduh teh celup dengan air panas selama 3 menit, lalu angkat kantong tehnya.'),
(66, 12, 2, 'Larutkan gula ke dalam teh selagi masih panas.'),
(67, 12, 3, 'Biarkan agak dingin, lalu peras lemon dan aduk.'),
(68, 12, 4, 'Tuang ke gelas berisi es batu dan sajikan.'),
(69, 11, 1, 'Kukus atau rebus kentang hingga empuk, kupas, lalu haluskan selagi hangat.'),
(70, 11, 2, 'Haluskan bawang putih, campurkan ke kentang bersama bawang goreng, seledri, garam, dan pala.'),
(71, 11, 3, 'Aduk rata, bentuk bulat pipih.'),
(72, 11, 4, 'Kocok telur, celupkan perkedel, lalu goreng hingga kuning keemasan.'),
(73, 11, 5, 'Tiriskan dan sajikan.'),
(74, 10, 1, 'Campur tepung terigu, tepung beras, gula, dan garam, lalu tuang air sedikit demi sedikit sambil diaduk hingga kental.'),
(75, 10, 2, 'Kupas pisang dan belah dua memanjang.'),
(76, 10, 3, 'Panaskan minyak dengan api sedang.'),
(77, 10, 4, 'Celupkan pisang ke dalam adonan, goreng hingga kuning keemasan dan renyah.'),
(78, 10, 5, 'Tiriskan dan sajikan selagi hangat.'),
(79, 9, 1, 'Potong wortel dan kentang dadu kecil, potong buncis sepanjang 3 cm.'),
(80, 9, 2, 'Tumis bawang putih cincang hingga harum, masukkan air dan didihkan.'),
(81, 9, 3, 'Masukkan wortel dan kentang, masak hingga setengah empuk.'),
(82, 9, 4, 'Tambahkan buncis, garam, dan merica, masak 5 menit lagi lalu sajikan.'),
(83, 8, 1, 'Rebus ayam dengan air hingga empuk, angkat, lalu suwir-suwir dagingnya.'),
(84, 8, 2, 'Haluskan bawang putih, bawang merah, dan kunyit, lalu tumis hingga harum.'),
(85, 8, 3, 'Masukkan tumisan bumbu, serai, dan daun jeruk ke dalam kaldu ayam.'),
(86, 8, 4, 'Didihkan kuah selama 15 menit dengan api kecil, beri garam.'),
(87, 8, 5, 'Seduh soun dengan air panas, tiriskan.'),
(88, 8, 6, 'Susun soun, suwiran ayam, dan telur dalam mangkuk, siram dengan kuah panas.'),
(89, 7, 1, 'Kocok telur dengan garam hingga rata.'),
(90, 7, 2, 'Campurkan wortel, tomat, dan daun bawang ke dalam kocokan telur.'),
(91, 7, 3, 'Panaskan minyak di wajan datar, tuang adonan, masak dengan api kecil.'),
(92, 7, 4, 'Lipat omelet setelah bagian bawahnya matang, angkat dan sajikan.'),
(93, 6, 1, 'Rebus ayam hingga matang, angkat, lalu suwir-suwir. Simpan air rebusannya.'),
(94, 6, 2, 'Masak beras dengan air rebusan ayam dan tambahan air sambil sesekali diaduk.'),
(95, 6, 3, 'Setelah bubur lembut dan mengental, beri garam dan kaldu bubuk.'),
(96, 6, 4, 'Sajikan bubur dalam mangkuk dengan suwiran ayam, irisan daun bawang, dan bawang goreng.'),
(97, 5, 1, 'Haluskan bawang putih, bawang merah, kunyit, ketumbar, dan garam.'),
(98, 5, 2, 'Lumuri ayam dengan bumbu halus, diamkan 15 menit.'),
(99, 5, 3, 'Rebus ayam beserta bumbunya dengan air hingga air menyusut dan ayam empuk.'),
(100, 5, 4, 'Panaskan minyak, goreng ayam hingga kuning kecokelatan.'),
(101, 5, 5, 'Tiriskan dan sajikan dengan nasi hangat.'),
(115, 13, 1, 'Campurkan agar-agar, gula, cokelat bubuk, dan garam dalam panci, aduk rata.'),
(116, 13, 2, 'Tuang susu dan air sedikit demi sedikit sambil diaduk agar tidak menggumpal.'),
(117, 13, 3, 'Masak dengan api sedang sambil diaduk hingga mendidih, lalu matikan api.'),
(118, 13, 4, 'Tuang ke cetakan, biarkan hingga hangat kuku.'),
(119, 13, 5, 'Dinginkan di kulkas sekitar 2 jam hingga set, lalu sajikan.'),
(120, 16, 1, 'TEST');

-- --------------------------------------------------------

--
-- Table structure for table `resep`
--

CREATE TABLE `resep` (
  `id_resep` int NOT NULL,
  `id_kategori` int NOT NULL,
  `slug` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_resep` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `porsi` int NOT NULL,
  `waktu_menit` int NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `favorit` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `resep`
--

INSERT INTO `resep` (`id_resep`, `id_kategori`, `slug`, `nama_resep`, `porsi`, `waktu_menit`, `deskripsi`, `gambar`, `favorit`, `created_at`) VALUES
(5, 5, 'ayam-goreng-bumbu-kuning-seed02', 'Ayam Goreng Bumbu Kuning', 4, 50, 'Ayam yang diungkep dengan bumbu kunyit lalu digoreng, bumbunya meresap sampai ke dalam.', 'uploads/1797855706_ayam_goreng.jpg', 0, '2026-12-19 14:13:35'),
(6, 6, 'bubur-ayam-sederhana-seed03', 'Bubur Ayam Sederhana', 3, 45, 'Bubur nasi lembut dengan suwiran ayam dan bawang goreng, hangat untuk memulai pagi.', 'uploads/1797855605_bubur_ayam.jpg', 0, '2026-12-19 14:13:35'),
(7, 7, 'omelet-sayur-seed04', 'Omelet Sayur', 1, 15, 'Sarapan kilat dari telur dan sayuran sisa di kulkas, praktis untuk anak kos.', 'uploads/1797855524_omelet_sayur.jpg', 0, '2026-12-19 14:13:35'),
(8, 8, 'soto-ayam-seed05', 'Soto Ayam', 4, 60, 'Soto kuah kuning bening yang segar dengan suwiran ayam, soun, dan telur rebus.', 'uploads/1797855243_soto_ayam.jpg', 1, '2026-12-19 14:13:35'),
(9, 9, 'sup-sayur-bening-seed06', 'Sup Sayur Bening', 3, 25, 'Sup ringan berisi wortel, kentang, dan buncis dengan kuah bening yang menyegarkan.', 'uploads/1797855006_sayur_bening.jpg', 1, '2026-12-19 14:13:35'),
(10, 10, 'pisang-goreng-crispy-seed07', 'Pisang Goreng Crispy', 4, 25, 'Pisang goreng bertepung renyah di luar dan manis lembut di dalam, enak untuk teman teh sore.', 'uploads/1797854941_pisang_goreng.jpg', 1, '2026-12-19 14:13:35'),
(11, 11, 'perkedel-kentang-seed08', 'Perkedel Kentang', 6, 40, 'Perkedel kentang lembut dengan aroma bawang goreng dan seledri, bisa jadi lauk atau camilan.', 'uploads/1797690004_perkedel_kentang.jpeg', 0, '2026-12-19 14:13:35'),
(12, 12, 'es-teh-lemon-seed09', 'Es Teh Lemon', 2, 10, 'Teh dingin dengan perasan lemon yang segar, pas untuk cuaca panas.', 'uploads/1797689916_es_teh_lemon.jpeg', 1, '2026-12-19 14:13:35'),
(13, 13, 'puding-cokelat-seed10', 'Puding Strobery', 6, 30, 'Puding cokelat lembut dari agar-agar dan susu, disajikan dingin setelah makan.', 'uploads/1798459607_coba_raise.py', 0, '2026-12-19 14:13:35'),
(16, 16, 'nasi-goreng-1798466107', 'Nasi Goreng', 1, 30, 'Makanan', 'uploads/1798466107_images.jpg', 0, '2026-12-28 13:55:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `bahan_resep`
--
ALTER TABLE `bahan_resep`
  ADD PRIMARY KEY (`id_bahan`),
  ADD KEY `fk_bahan_resep` (`id_resep`);

--
-- Indexes for table `kategori_resep`
--
ALTER TABLE `kategori_resep`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `langkah_resep`
--
ALTER TABLE `langkah_resep`
  ADD PRIMARY KEY (`id_langkah`),
  ADD KEY `fk_langkah_resep` (`id_resep`);

--
-- Indexes for table `resep`
--
ALTER TABLE `resep`
  ADD PRIMARY KEY (`id_resep`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `fk_resep_kategori` (`id_kategori`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bahan_resep`
--
ALTER TABLE `bahan_resep`
  MODIFY `id_bahan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=169;

--
-- AUTO_INCREMENT for table `kategori_resep`
--
ALTER TABLE `kategori_resep`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `langkah_resep`
--
ALTER TABLE `langkah_resep`
  MODIFY `id_langkah` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `resep`
--
ALTER TABLE `resep`
  MODIFY `id_resep` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bahan_resep`
--
ALTER TABLE `bahan_resep`
  ADD CONSTRAINT `fk_bahan_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `langkah_resep`
--
ALTER TABLE `langkah_resep`
  ADD CONSTRAINT `fk_langkah_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `resep`
--
ALTER TABLE `resep`
  ADD CONSTRAINT `fk_resep_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_resep` (`id_kategori`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
