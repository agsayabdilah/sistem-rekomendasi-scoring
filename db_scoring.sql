-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Jun 2026 pada 15.28
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_scoring`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Laptop'),
(2, 'Smartphone');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id_produk` int(11) NOT NULL,
  `id_kategori` int(11) DEFAULT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `brand` varchar(50) NOT NULL,
  `harga` int(11) NOT NULL,
  `spesifikasi` text NOT NULL,
  `tags` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `gambar` varchar(255) DEFAULT 'default.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id_produk`, `id_kategori`, `nama_produk`, `brand`, `harga`, `spesifikasi`, `tags`, `deskripsi`, `gambar`) VALUES
(1, 1, 'ASUS ROG Zephyrus G14', 'ASUS', 26500000, 'RTX 4060, RAM 16GB DDR5, Ryzen 7', 'gaming,editing', 'Laptop gaming premium yang tipis dan ringkas.', 'default.jpg'),
(2, 1, 'ASUS TUF Gaming A15', 'ASUS', 14200000, 'RTX 3050, RAM 8GB, Ryzen 5', 'gaming', 'Laptop gaming tangguh dengan sertifikasi militer.', 'default.jpg'),
(3, 1, 'ASUS Vivobook 14 Touch', 'ASUS', 6800000, 'Core i3, RAM 8GB, SSD 512GB', 'kuliah,kerja kantoran', 'Laptop harian dengan layar sentuh ekonomis.', 'default.jpg'),
(4, 1, 'ASUS Zenbook 14 OLED', 'ASUS', 17400000, 'Core Ultra 5, RAM 16GB, Layar OLED 3K', 'kerja kantoran,editing,kuliah', 'Laptop ultra-thin premium dengan layar OLED super tajam.', 'default.jpg'),
(5, 1, 'ASUS ExpertBook B1', 'ASUS', 8900000, 'Core i5, RAM 8GB, Win 11 Pro', 'kerja kantoran', 'Didesain khusus untuk kebutuhan admin bisnis.', 'default.jpg'),
(6, 1, 'ASUS ROG Strix SCAR 16', 'ASUS', 45000000, 'RTX 4080, RAM 32GB, Core i9', 'gaming,editing', 'Monster gaming mutlak untuk hardcore gamer.', 'default.jpg'),
(7, 1, 'Lenovo ThinkPad E14 Gen 5', 'Lenovo', 11500000, 'Core i5, RAM 8GB, SSD 512GB', 'kerja kantoran,kuliah', 'Laptop bisnis dengan keyboard ternyaman.', 'default.jpg'),
(8, 1, 'Lenovo IdeaPad Slim 3', 'Lenovo', 5400000, 'Ryzen 3, RAM 8GB, SSD 256GB', 'kuliah', 'Laptop basic hemat daya pas untuk skripsi.', 'default.jpg'),
(9, 1, 'Lenovo Legion Slim 5', 'Lenovo', 19800000, 'RTX 4060, RAM 16GB, Ryzen 7', 'gaming,editing', 'Laptop gaming dengan sistem pendingin kelas atas.', 'default.jpg'),
(10, 1, 'Lenovo Yoga Slim 7i Carbon', 'Lenovo', 18500000, 'Core i7, RAM 16GB, Berat 900g', 'kerja kantoran,kuliah', 'Sangat ringan terbuat dari serat karbon premium.', 'default.jpg'),
(11, 1, 'Lenovo LOQ 15', 'Lenovo', 12500000, 'RTX 2050, RAM 8GB, Core i5', 'gaming,kuliah', 'Seri gaming terjangkau turunan lini Legion.', 'default.jpg'),
(12, 1, 'Lenovo V14 G4', 'Lenovo', 4200000, 'Athlon Silver, RAM 8GB, SSD 256GB', 'kuliah', 'Pilihan paling ekonomis untuk sekadar mengetik.', 'default.jpg'),
(13, 1, 'Acer Aspire 5 Slim', 'Acer', 7200000, 'Ryzen 3, RAM 8GB, SSD 256GB', 'kuliah', 'Laptop ringkas dengan daya tahan baterai panjang.', 'default.jpg'),
(14, 1, 'Acer Nitro V 15', 'Acer', 10990000, 'RTX 2050, RAM 8GB, Core i5', 'gaming', 'Laptop gaming murah terlaris andalan e-sports.', 'default.jpg'),
(15, 1, 'Acer Predator Helios Neo 16', 'Acer', 22500000, 'RTX 4060, RAM 16GB, Core i7', 'gaming,editing', 'Performa buas dengan sistem pendingin liquid metal.', 'default.jpg'),
(16, 1, 'Acer Swift Go 14 OLED', 'Acer', 13490000, 'Core i5, RAM 16GB, Layar OLED', 'editing,kerja kantoran', 'Layar OLED akurat untuk content creator.', 'default.jpg'),
(17, 1, 'Acer Aspire Lite 14', 'Acer', 4800000, 'Intel N100, RAM 8GB, SSD 512GB', 'kuliah,kerja kantoran', 'Desain aluminium minimalis harga terjangkau.', 'default.jpg'),
(18, 1, 'MSI Cyborg 15 A12V', 'MSI', 14800000, 'RTX 4050, RAM 16GB, Core i5', 'gaming', 'Laptop gaming semi-transparan bergaya cyberpunk.', 'default.jpg'),
(19, 1, 'MSI Modern 14', 'MSI', 6500000, 'Ryzen 5, RAM 8GB, SSD 512GB', 'kuliah,kerja kantoran', 'Laptop kasual super tipis dan mudah dibawa.', 'default.jpg'),
(20, 1, 'MSI Katana 15', 'MSI', 18900000, 'RTX 4060, RAM 16GB, Core i7', 'gaming,editing', 'Keyboard RGB 4-zone dengan kartu grafis bertenaga.', 'default.jpg'),
(21, 1, 'MSI Stealth 16 Studio', 'MSI', 38000000, 'RTX 4070, RAM 32GB, Core i9', 'editing,gaming', 'Laptop tipis bersertifikasi NVIDIA Studio.', 'default.jpg'),
(22, 1, 'HP Victus 15', 'HP', 11900000, 'GTX 1650, RAM 8GB, Core i5', 'gaming,kuliah', 'Desain elegan bersih, multifungsi kuliah gaming.', 'default.jpg'),
(23, 1, 'HP Pavilion 14', 'HP', 9500000, 'Core i5, RAM 8GB, Audio B&O', 'kerja kantoran,kuliah', 'Dilengkapi audio Bang & Olufsen untuk rapat online.', 'default.jpg'),
(24, 1, 'HP Omen 16', 'HP', 24000000, 'RTX 4060, RAM 16GB, Ryzen 7', 'gaming,editing', 'Lini laptop gaming kasta tertinggi dari HP.', 'default.jpg'),
(25, 1, 'HP 14s', 'HP', 5100000, 'Intel Celeron, RAM 8GB, SSD 512GB', 'kuliah', 'Laptop andalan pelajar untuk tugas dasar.', 'default.jpg'),
(26, 1, 'Dell Inspiron 14', 'Dell', 10500000, 'Core i5, RAM 8GB, SSD 512GB', 'kerja kantoran', 'Menawarkan durabilitas mesin khas Dell yang awet.', 'default.jpg'),
(27, 1, 'Dell Alienware m16', 'Dell', 48500000, 'RTX 4080, RAM 32GB, Core i9', 'gaming', 'Kasta tertinggi laptop gaming premium build metal.', 'default.jpg'),
(28, 1, 'Axioo MyBook Hype 3', 'Axioo', 3600000, 'Core i3, RAM 8GB, SSD 256GB', 'kuliah', 'Laptop brand lokal paling terjangkau berprosesor Core i3.', 'default.jpg'),
(29, 1, 'Axioo Pongo 760', 'Axioo', 15500000, 'RTX 4060, RAM 16GB, Core i7', 'gaming,editing', 'Laptop lokal gaming penghancur harga pasar.', 'default.jpg'),
(30, 1, 'Gigabyte G5', 'Gigabyte', 13900000, 'RTX 4050, RAM 16GB, Core i5', 'gaming', 'Stabilitas performa gaming dari produsen hardware PC.', 'default.jpg'),
(31, 2, 'iPhone 14', 'Apple', 11500000, 'A15 Bionic, 128GB', 'kuliah,kerja kantoran', 'iPhone harian ringkas yang sangat stabil.', 'default.jpg'),
(32, 2, 'iPhone 14 Plus', 'Apple', 13500000, 'A15 Bionic, Layar 6.7 Inch', 'kuliah,kerja kantoran', 'Baterai badak dengan layar yang lega.', 'default.jpg'),
(33, 2, 'iPhone 14 Pro', 'Apple', 16000000, 'A16 Bionic, Kamera 48MP', 'editing,kerja kantoran', 'Seri pertama dengan fitur Dynamic Island.', 'default.jpg'),
(34, 2, 'iPhone 15', 'Apple', 14200000, 'A16 Bionic, USB Type-C', 'kuliah,kerja kantoran', 'iPhone standar pertama dengan port USB-C universal.', 'default.jpg'),
(35, 2, 'iPhone 15 Pro', 'Apple', 18500000, 'A17 Pro, Bodi Titanium', 'editing,gaming', 'Performa kencang dibalut material titanium ringan.', 'default.jpg'),
(36, 2, 'iPhone 15 Pro Max', 'Apple', 21500000, 'A17 Pro, 5x Optical Zoom', 'editing,kerja kantoran,gaming', 'Flagship layar besar dengan kamera periskop canggih.', 'default.jpg'),
(37, 2, 'iPhone 16 Pro', 'Apple', 21000000, 'A18 Pro, Apple Intelligence', 'editing,kerja kantoran', 'Lengkap dengan tombol mekanis kamera khusus.', 'default.jpg'),
(38, 2, 'iPhone 17 Pro Max', 'Apple', 25500000, 'A19 Pro, RAM 12GB', 'editing,gaming,kerja kantoran', 'Lini masa depan mutakhir dengan RAM raksasa.', 'default.jpg'),
(39, 2, 'Samsung Galaxy S26 Ultra', 'Samsung', 21900000, 'Snapdragon 8 Gen 5, Galaxy AI 3.0', 'kerja kantoran,editing,gaming', 'HP ultra-flagship mutakhir zoom 100x.', 'default.jpg'),
(40, 2, 'Samsung Galaxy S25+', 'Samsung', 16500000, 'Snapdragon 8 Gen 4, RAM 12GB', 'kerja kantoran,gaming', 'Performa flagship seimbang layar lega slim.', 'default.jpg'),
(41, 2, 'Samsung Galaxy S24 FE', 'Samsung', 9990000, 'Exynos 2400e, RAM 8GB', 'kuliah,gaming', 'Edisi fans dengan fitur AI komplit harga miring.', 'default.jpg'),
(42, 2, 'Samsung Galaxy A55 5G', 'Samsung', 5990000, 'Exynos 1480, RAM 8GB', 'kuliah,kerja kantoran', 'Pilihan kelas menengah paling kokoh tahan air.', 'default.jpg'),
(43, 2, 'Samsung Galaxy A35 5G', 'Samsung', 4500000, 'Exynos 1380, RAM 8GB', 'kuliah', 'Desain premium dengan layar amoled jernih.', 'default.jpg'),
(44, 2, 'Samsung Galaxy A15 5G', 'Samsung', 2900000, 'Dimensity 6100+, RAM 8GB', 'kuliah', 'HP 5G terjangkau untuk mahasiswa aktif.', 'default.jpg'),
(45, 2, 'Samsung Galaxy A05s', 'Samsung', 1900000, 'Snapdragon 680, RAM 6GB', 'kuliah', 'HP andalan murah meriah belajar online harian.', 'default.jpg'),
(46, 2, 'Samsung Galaxy Z Fold6', 'Samsung', 24900000, 'Snapdragon 8 Gen 3, Layar Lipat', 'kerja kantoran', 'HP lipat mewah penunjang produktivitas multitasking.', 'default.jpg'),
(47, 2, 'Samsung Galaxy Z Flip6', 'Samsung', 15900000, 'Snapdragon 8 Gen 3, Fleksibel', 'kuliah,kerja kantoran', 'HP lipat mungil modis digemari kalangan muda.', 'default.jpg'),
(48, 2, 'Samsung Galaxy M55 5G', 'Samsung', 5200000, 'Snapdragon 7 Gen 1, Baterai Besar', 'gaming,kuliah', 'Lini seri M yang mengunggulkan efisiensi baterai.', 'default.jpg'),
(49, 2, 'Xiaomi 14', 'Xiaomi', 11990000, 'Snapdragon 8 Gen 3, Kamera Leica', 'editing,gaming', 'Flagship compact dengan lensa optik legendaris Leica.', 'default.jpg'),
(50, 2, 'Xiaomi 14T Pro', 'Xiaomi', 8490000, 'Dimensity 9300+, Leica Master', 'gaming,editing', 'Perekaman malam hari super jernih harga terjangkau.', 'default.jpg'),
(51, 2, 'Xiaomi 13T', 'Xiaomi', 6100000, 'Dimensity 8200 Ultra, IP68', 'editing,kuliah', 'HP kamera Leica paling murah sertifikasi tahan air.', 'default.jpg'),
(52, 2, 'Redmi Note 13 Pro+ 5G', 'Xiaomi', 5390000, 'Dimensity 7200 Ultra, 200MP', 'kuliah,editing', 'Smartphone layar lengkung kamera resolusi monster.', 'default.jpg'),
(53, 2, 'Redmi Note 13 5G', 'Xiaomi', 2790000, 'Dimensity 6080, RAM 8GB', 'kuliah', 'HP 5G tipis dengan bezel layar sangat tipis.', 'default.jpg'),
(54, 2, 'Redmi 13C', 'Xiaomi', 1490000, 'Helio G85, RAM 6GB', 'kuliah', 'Pilihan terbaik budget satu jutaan RAM lega.', 'default.jpg'),
(55, 2, 'Redmi A3', 'Xiaomi', 1150000, 'Helio G36, Layar 90Hz Glass', 'kuliah', 'HP entry-level berdesain mewah bodi belakang kaca.', 'default.jpg'),
(56, 2, 'POCO X6 Pro 5G', 'POCO', 4890000, 'Dimensity 8300 Ultra, 512GB ROM', 'gaming', 'Raja performa kelas menengah skor antutu raksasa.', 'default.jpg'),
(57, 2, 'POCO F6', 'POCO', 6490000, 'Snapdragon 8s Gen 3, RAM 12GB', 'gaming,editing', 'Flagship killer sejati spesifikasi libas game berat.', 'default.jpg'),
(58, 2, 'POCO F6 Pro', 'POCO', 8490000, 'Snapdragon 8 Gen 2, Layar 2K', 'gaming', 'Kasta tertinggi POCO layar super tajam premium.', 'default.jpg'),
(59, 2, 'POCO X6 5G', 'POCO', 3690000, 'Snapdragon 7s Gen 2, RAM 12GB', 'gaming,kuliah', 'RAM 12GB paling terjangkau untuk multitasking lancar.', 'default.jpg'),
(60, 2, 'POCO M6 Pro', 'POCO', 2790000, 'Helio G99 Ultra, Layar AMOLED', 'kuliah,gaming', 'Seri M pertama yang mengadopsi layar AMOLED 120Hz.', 'default.jpg'),
(61, 2, 'POCO C65', 'POCO', 1390000, 'Helio G85, NFC, RAM 6GB', 'kuliah', 'Paling murah sudah dilengkapi fitur NFC.', 'default.jpg'),
(62, 2, 'Oppo Reno12 Pro 5G', 'Oppo', 8990000, 'Dimensity 7300 Energy, AI Portrait', 'editing,kerja kantoran', 'Pakar portrait studio dengan teknologi linkboost AI.', 'default.jpg'),
(63, 2, 'Oppo Reno11 Pro 5G', 'Oppo', 7990000, 'Dimensity 8200, Kamera 32MP', 'editing,kerja kantoran', 'Lensa telefoto tajam khusus foto objek manusia.', 'default.jpg'),
(64, 2, 'Oppo Reno12 F 5G', 'Oppo', 4290000, 'Dimensity 6300, Halo Light', 'kuliah,kerja kantoran', 'Desain ring kamera menyala estetik pelindung kokoh.', 'default.jpg'),
(65, 2, 'Oppo A60', 'Oppo', 2590000, 'Snapdragon 680, Tahan Banting', 'kerja kantoran,kuliah', 'Bodi bersertifikasi militer tahan benturan keras.', 'default.jpg'),
(66, 2, 'Oppo A3 Pro 5G', 'Oppo', 3990000, 'Dimensity 6300, Anti Air Total', 'kerja kantoran', 'Bisa dicuci air jika kotor cocok pekerja lapangan.', 'default.jpg'),
(67, 2, 'Oppo A79 5G', 'Oppo', 3490000, 'Dimensity 6020, Dual Speaker', 'kuliah', 'Desain bodi belakang berkilau mewah speaker lantang.', 'default.jpg'),
(68, 2, 'Oppo Find X7 Ultra', 'Oppo', 16500000, 'Snapdragon 8 Gen 3, Dual Periskop', 'editing,kerja kantoran', 'Kamera kolaborasi Hasselblad super premium.', 'default.jpg'),
(69, 2, 'Vivo V30 Pro 5G', 'Vivo', 8990000, 'Dimensity 8200, Lensa ZEISS', 'editing,kerja kantoran', 'Warna foto natural tuning premium dari pabrikan ZEISS.', 'default.jpg'),
(70, 2, 'Vivo V40 5G', 'Vivo', 6490000, 'Snapdragon 7 Gen 3, Aura Light', 'editing,kuliah', 'Pencahayaan pintar Aura Light lebih luas presisi.', 'default.jpg'),
(71, 2, 'Vivo Y100 5G', 'Vivo', 3690000, 'Snapdragon 4 Gen 2, Desain Kulit', 'kuliah,kerja kantoran', 'Bodi belakang dilapisi kulit fiber premium anti noda.', 'default.jpg'),
(72, 2, 'Vivo Y28', 'Vivo', 2390000, 'Helio G85, Baterai 6000mAh', 'kuliah', 'Kapasitas baterai masif tahan dua hari pemakaian.', 'default.jpg'),
(73, 2, 'Vivo Y03', 'Vivo', 1290000, 'Helio G85, RAM 4GB', 'kuliah', 'Pilihan murah meriah andalan belajar anak sekolah.', 'default.jpg'),
(74, 2, 'Vivo X100 Pro', 'Vivo', 15990000, 'Dimensity 9300, Chip V3 Imaging', 'editing,gaming', 'Kemampuan video cinematic setara kamera bioskop.', 'default.jpg'),
(75, 2, 'Vivo T3 Ultra', 'Vivo', 7200000, 'Dimensity 9200+, Slim Design', 'gaming,editing', 'Seri performa tangguh bodi super tipis modis.', 'default.jpg'),
(76, 2, 'Realme GT 6', 'Realme', 7990000, 'Snapdragon 7+ Gen 3, Layar 6000 nits', 'gaming,editing', 'Layar paling cerah di dunia performa killer AI.', 'default.jpg'),
(77, 2, 'Realme 13 Pro+ 5G', 'Realme', 6490000, 'Snapdragon 7s Gen 2, Kamera Periskop', 'editing,kuliah', 'Kamera sensor Sony LYTIA penjelajah jarak jauh.', 'default.jpg'),
(78, 2, 'Realme 13 5G', 'Realme', 3190000, 'Dimensity 6300, GT Mode', 'gaming,kuliah', 'Dilengkapi fitur akselerasi sistem game GT Mode.', 'default.jpg'),
(79, 2, 'Realme C67', 'Realme', 2390000, 'Snapdragon 685, 108MP Camera', 'kuliah', 'Kamera resolusi tinggi bodi ultra tipis stylish.', 'default.jpg'),
(80, 2, 'Realme Note 60', 'Realme', 1390000, 'Unisoc T612, Armor Shell bodi', 'kuliah', 'Struktur bodi kuat tahan bentur harga sejutaan.', 'default.jpg'),
(81, 2, 'Realme GT Neo6 SE', 'Realme', 5500000, 'Snapdragon 7+ Gen 3, RAM 12GB', 'gaming', 'Spesialis game berat efisiensi baterai jempolan.', 'default.jpg'),
(82, 2, 'Infinix GT 20 Pro 5G', 'Infinix', 4390000, 'Dimensity 8200 Ultimate, Dedicated Chip', 'gaming', 'Smartphone gaming resmi turnamen e-sports PMGC.', 'default.jpg'),
(83, 2, 'Infinix Zero 40 5G', 'Infinix', 4890000, 'Dimensity 8200, Vlog Mode', 'editing,kuliah', 'Bisa terhubung kendali langsung ke kamera GoPro.', 'default.jpg'),
(84, 2, 'Infinix Note 40 Pro', 'Infinix', 3190000, 'Helio G99 Ultimate, MagCharge', 'kuliah,gaming', 'Pengisian daya nirkabel magnetik ala iPhone harga murah.', 'default.jpg'),
(85, 2, 'Infinix Hot 50 Pro+', 'Infinix', 2490000, 'Helio G100, Bodi 6.8mm Slim', 'kuliah', 'Desain tertipis di dunia nyaman masuk kantong celana.', 'default.jpg'),
(86, 2, 'Tecno Pova 6 Pro 5G', 'Tecno', 2990000, 'Dimensity 6080, Baterai 6000mAh', 'gaming,kuliah', 'Desain mecha futuristik lampu LED dinamis belakang.', 'default.jpg'),
(87, 2, 'Tecno Camon 30 Premier', 'Tecno', 5990000, 'Dimensity 8200, Kamera Sony', 'editing,kerja kantoran', 'Desain retro kamera bulat ala kamera jurnalis kuno.', 'default.jpg'),
(88, 2, 'Tecno Spark 30 Pro', 'Tecno', 2050000, 'Helio G100, Edisi Transformers', 'kuliah', 'Kolaborasi desain robot bumblebee kesukaan pelajar.', 'default.jpg'),
(89, 2, 'iQOO 13', 'iQOO', 9490000, 'Snapdragon 8 Gen 4, Q1 Gaming Chip', 'gaming', 'Sub-brand Vivo fokus melibas game kompetitif turnamen.', 'default.jpg'),
(90, 2, 'iQOO Z9 5G', 'iQOO', 4190000, 'Snapdragon 7 Gen 3, Baterai Tipis', 'gaming,kuliah', 'Performa kencang baterai jumbo bodi tetap ramping.', 'default.jpg'),
(91, 2, 'iQOO Z9x', 'iQOO', 2990000, 'Snapdragon 6 Gen 1, Dual Speaker', 'kuliah,gaming', 'Baterai tahan lama harga bersahabat untuk ojek online.', 'default.jpg'),
(92, 2, 'Sony Xperia 1 VI', 'Sony', 18500000, 'Snapdragon 8 Gen 3, Layar Bravia', 'editing,kerja kantoran', 'Layar rasio sinematik akurasi warna monitor profesional.', 'default.jpg'),
(93, 2, 'Sony Xperia 5 V', 'Sony', 12900000, 'Snapdragon 8 Gen 2, Audio High-Res', 'editing,kuliah', 'Ukuran kecil mungil spesifikasi audio premium musisi.', 'default.jpg'),
(94, 2, 'Google Pixel 9 Pro', 'Google Pixel', 16800000, 'Tensor G4, Gemini AI Terintegrasi', 'kerja kantoran,editing', 'Kamera paling natural update android tercepat langsung Google.', 'default.jpg'),
(95, 2, 'Google Pixel 8a', 'Google Pixel', 8900000, 'Tensor G3, Magic Eraser', 'kuliah,kerja kantoran', 'Fitur kecerdasan buatan editing foto andalan Google versi murah.', 'default.jpg'),
(96, 2, 'Asus ROG Phone 9', 'ASUS', 16900000, 'Snapdragon 8 Gen 4, AirTrigger', 'gaming', 'Rajanya HP gaming tombol sentuh ultrasonik aksesoris pendingin.', 'default.jpg'),
(97, 2, 'Asus Zenfone 11 Ultra', 'ASUS', 13500000, 'Snapdragon 8 Gen 3, Gimbal Stabilizer', 'editing,kerja kantoran', 'Perekaman super stabil anti guncang stabilizer hardware.', 'default.jpg'),
(98, 2, 'OnePlus 12', 'OnePlus', 13900000, 'Snapdragon 8 Gen 3, Alert Slider', 'gaming,kerja kantoran', 'Flagship lancar tanpa bloatware sistem operasi bersih.', 'default.jpg'),
(99, 2, 'OnePlus Nord 4', 'OnePlus', 6900000, 'Snapdragon 7+ Gen 3, Full Metal', 'kerja kantoran,kuliah', 'Kembalinya era smartphone bodi besi unibody kokoh dinamis.', 'default.jpg'),
(100, 2, 'HMD Skyline', 'HMD', 7500000, 'Snapdragon 7s Gen 2, Mudah Diperbaiki', 'kerja kantoran,kuliah', 'Desain ikonik mirip Nokia Lumia mudah dibongkar pasang mandiri.', 'default.jpg');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
