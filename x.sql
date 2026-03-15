-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 22 Jan 2026 pada 20.12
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
-- Database: `x`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `telegram_id` bigint(20) NOT NULL,
  `added_by` bigint(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`) VALUES
(2, 'NETFLIX', '2026-01-22 17:00:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `deposits`
--

CREATE TABLE `deposits` (
  `id` int(11) NOT NULL,
  `order_id` varchar(100) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` enum('pending','completed','expired') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `deposits`
--

INSERT INTO `deposits` (`id`, `order_id`, `user_id`, `amount`, `status`, `created_at`) VALUES
(1, 'DEP2601232FGRX3', 6501087981, 500, 'completed', '2026-01-22 18:53:26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `category_id`, `code`, `name`, `price`, `description`, `created_at`) VALUES
(1, 2, 'net', 'NETFLIX 1BULAN', 500, 'FULL', '2026-01-22 17:01:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `photo_enabled` tinyint(1) DEFAULT 0,
  `photo_id` varchar(255) DEFAULT NULL,
  `welcome_message` text DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 5.0,
  `reviews` int(11) DEFAULT 0,
  `pakasir_slug` varchar(255) DEFAULT 'fastx',
  `pakasir_apikey` varchar(255) DEFAULT 't49xriyZJgGFC02PvgXJX5KreOa03fYJ',
  `trxall` int(11) DEFAULT 0,
  `alluser` int(11) DEFAULT 0,
  `backup_interval` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `settings`
--

INSERT INTO `settings` (`id`, `photo_enabled`, `photo_id`, `welcome_message`, `rating`, `reviews`, `pakasir_slug`, `pakasir_apikey`, `trxall`, `alluser`, `backup_interval`) VALUES
(1, 1, 'AgACAgUAAxkBAAIrFmlyVhie9WVclnxmjZw24Sh1Np37AAKODGsbG7OZV-e4EkIqo5evAQADAgADeAADOAQ', 'Halo {name} 👋🏼\n{tanggal}\n\n\" {motiv} \"\n\nUser Info :\n└ ID : {id}\n└ Username : {username}\n└ Transaksi : {trx}\n└ Saldo Pengguna : Rp. {saldo}\n\nBOT Stats :\n└ Terjual : {trxall} pcs\n└ Total User : {alluser}\n\nShortcuts :\n/start – Mulai bot\n/produk - mulai order\n/saldo – Cek saldo', 4.8, 239, 'fastx', 't49xriyZJgGFC02PvgXJX5KreOa03fYJ', 56876, 4670, '1h');

-- --------------------------------------------------------

--
-- Struktur dari tabel `stocks`
--

CREATE TABLE `stocks` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `data` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `stocks`
--

INSERT INTO `stocks` (`id`, `product_id`, `data`, `created_at`) VALUES
(14, 1, '6', '2026-01-22 17:03:32'),
(15, 1, '7', '2026-01-22 17:03:32'),
(16, 1, '8', '2026-01-22 17:03:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `order_id` varchar(100) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` enum('pending','completed','expired') DEFAULT 'pending',
  `payment_method` varchar(50) DEFAULT 'qris',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transactions`
--

INSERT INTO `transactions` (`id`, `order_id`, `user_id`, `product_id`, `qty`, `amount`, `status`, `payment_method`, `created_at`) VALUES
(1, '260123XU2HKX', 6501087981, 1, 1, 100, 'pending', 'qris', '2026-01-22 17:53:55'),
(2, '2601233CHWYI', 6501087981, 1, 5, 500, 'pending', 'qris', '2026-01-22 17:58:40'),
(3, '260123HH3XIT', 6501087981, 1, 1, 500, 'pending', 'qris', '2026-01-22 18:00:53'),
(4, '260123I0DJ6G', 6501087981, 1, 1, 500, 'completed', 'qris', '2026-01-22 18:04:05'),
(5, '260123YXHKMN', 6501087981, 1, 1, 500, 'completed', 'qris', '2026-01-22 18:18:01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `telegram_id` bigint(20) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `role` enum('owner','admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `balance` decimal(15,2) DEFAULT 0.00,
  `saldo` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `telegram_id`, `username`, `role`, `created_at`, `balance`, `saldo`) VALUES
(1, 8005821151, 'nuroela', 'user', '2026-01-22 16:11:37', 0.00, 0),
(2, 6501087981, 'csfastcell', 'user', '2026-01-22 16:11:51', 0.00, 1400),
(48, 2833381, 'Uncleney', 'user', '2026-01-22 19:11:20', 0.00, 0),
(49, 108596958, 'Evergreen_Kaskus', 'user', '2026-01-22 19:11:20', 0.00, 0),
(50, 163335047, 'banirisset', 'user', '2026-01-22 19:11:20', 0.00, 0),
(51, 176968631, 'sigitrahardjo', 'user', '2026-01-22 19:11:20', 0.00, 0),
(52, 199098234, 'wirayuda_pra', 'user', '2026-01-22 19:11:20', 0.00, 0),
(53, 237899540, 'Ariskisan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(54, 265500639, 'nurhadiarian', 'user', '2026-01-22 19:11:20', 0.00, 0),
(55, 266267960, 'Patrickjabrik', 'user', '2026-01-22 19:11:20', 0.00, 0),
(56, 293394755, 'ahmad_hidayat27', 'user', '2026-01-22 19:11:20', 0.00, 0),
(57, 310836143, 'beamingturtle', 'user', '2026-01-22 19:11:20', 0.00, 0),
(58, 389770285, 'layerdouble', 'user', '2026-01-22 19:11:20', 0.00, 0),
(59, 400399482, 'Zorch5768', 'user', '2026-01-22 19:11:20', 0.00, 0),
(60, 419334694, 'Arif00zeo', 'user', '2026-01-22 19:11:20', 0.00, 0),
(61, 425134037, 'amirun_rayan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(62, 441913881, 'arjun_nurdiansyah', 'user', '2026-01-22 19:11:20', 0.00, 0),
(63, 457946890, 'masekodigital', 'user', '2026-01-22 19:11:20', 0.00, 0),
(64, 470450888, 'irwancp', 'user', '2026-01-22 19:11:20', 0.00, 0),
(65, 477319843, 'Adiqnasy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(66, 491111393, 'abhjek', 'user', '2026-01-22 19:11:20', 0.00, 0),
(67, 496364901, 'Ravputra', 'user', '2026-01-22 19:11:20', 0.00, 0),
(68, 508077278, 'dhiyan1826', 'user', '2026-01-22 19:11:20', 0.00, 0),
(69, 613345520, 'zriken', 'user', '2026-01-22 19:11:20', 0.00, 0),
(70, 620019983, 'roverbrush', 'user', '2026-01-22 19:11:20', 0.00, 0),
(71, 643201142, 'Brv_dk', 'user', '2026-01-22 19:11:20', 0.00, 0),
(72, 652240716, 'dwinug25', 'user', '2026-01-22 19:11:20', 0.00, 0),
(73, 655330431, 'psraw', 'user', '2026-01-22 19:11:20', 0.00, 0),
(74, 695315531, 'ulfarisw', 'user', '2026-01-22 19:11:20', 0.00, 0),
(75, 710876434, 'rifkyramdhani', 'user', '2026-01-22 19:11:20', 0.00, 0),
(76, 768713979, 'Tegarrohim', 'user', '2026-01-22 19:11:20', 0.00, 0),
(77, 812826573, 'kacanglemon', 'user', '2026-01-22 19:11:20', 0.00, 0),
(78, 816545639, 'sidiqalfi', 'user', '2026-01-22 19:11:20', 0.00, 0),
(79, 823104897, 'alpi_muh', 'user', '2026-01-22 19:11:20', 0.00, 0),
(80, 824350680, 'Geshia_Chan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(81, 847252180, 'rzvm13', 'user', '2026-01-22 19:11:20', 0.00, 0),
(82, 852396375, 'Manunisa', 'user', '2026-01-22 19:11:20', 0.00, 0),
(83, 865264581, 'LexBeatting', 'user', '2026-01-22 19:11:20', 0.00, 0),
(84, 902492390, 'nurfitriyan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(85, 906701385, 'marshepollo', 'user', '2026-01-22 19:11:20', 0.00, 0),
(86, 910303112, 'nightsly', 'user', '2026-01-22 19:11:20', 0.00, 0),
(87, 911787524, 'chalkunxd', 'user', '2026-01-22 19:11:20', 0.00, 0),
(88, 914309701, 'alianawawi', 'user', '2026-01-22 19:11:20', 0.00, 0),
(89, 915433147, 'wafi0205', 'user', '2026-01-22 19:11:20', 0.00, 0),
(90, 920188621, 'Rizav19', 'user', '2026-01-22 19:11:20', 0.00, 0),
(91, 922123541, 'rzzdk', 'user', '2026-01-22 19:11:20', 0.00, 0),
(92, 935576455, 'FarkySet', 'user', '2026-01-22 19:11:20', 0.00, 0),
(93, 942088392, 'Riil13', 'user', '2026-01-22 19:11:20', 0.00, 0),
(94, 955211356, 'adityahadin', 'user', '2026-01-22 19:11:20', 0.00, 0),
(95, 965503024, 'alifm66', 'user', '2026-01-22 19:11:20', 0.00, 0),
(96, 971398440, 'almaslur', 'user', '2026-01-22 19:11:20', 0.00, 0),
(97, 981145661, 'nyankofficial', 'user', '2026-01-22 19:11:20', 0.00, 0),
(98, 983157193, 'frmnsyhmjd', 'user', '2026-01-22 19:11:20', 0.00, 0),
(99, 988616171, 'ssaapppppbeach', 'user', '2026-01-22 19:11:20', 0.00, 0),
(100, 1000271892, 'amanajalabang', 'user', '2026-01-22 19:11:20', 0.00, 0),
(101, 1000691950, 'iamimawnx', 'user', '2026-01-22 19:11:20', 0.00, 0),
(102, 1010653912, 'syl_chn', 'user', '2026-01-22 19:11:20', 0.00, 0),
(103, 1028557063, 'P3RUS4KC0D3', 'user', '2026-01-22 19:11:20', 0.00, 0),
(104, 1036450005, 'Sixmaid', 'user', '2026-01-22 19:11:20', 0.00, 0),
(105, 1053404549, 'adamm021', 'user', '2026-01-22 19:11:20', 0.00, 0),
(106, 1088241926, 'zuko077', 'user', '2026-01-22 19:11:20', 0.00, 0),
(107, 1107590299, 'Riady_A', 'user', '2026-01-22 19:11:20', 0.00, 0),
(108, 1110314962, 'kingfastbuy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(109, 1118867382, 'FauzanMugi', 'user', '2026-01-22 19:11:20', 0.00, 0),
(110, 1135776628, 'freemansyah', 'user', '2026-01-22 19:11:20', 0.00, 0),
(111, 1138075822, 'bangpeey', 'user', '2026-01-22 19:11:20', 0.00, 0),
(112, 1146205420, 'SUPERnasidinginRD', 'user', '2026-01-22 19:11:20', 0.00, 0),
(113, 1154294214, 'xxcyy7', 'user', '2026-01-22 19:11:20', 0.00, 0),
(114, 1168396969, 'Adam_webdev', 'user', '2026-01-22 19:11:20', 0.00, 0),
(115, 1172184504, 'CookiePan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(116, 1181458151, 'vinspedia888', 'user', '2026-01-22 19:11:20', 0.00, 0),
(117, 1188090074, 'mhassanfuadd', 'user', '2026-01-22 19:11:20', 0.00, 0),
(118, 1197913610, 'dekastoria', 'user', '2026-01-22 19:11:20', 0.00, 0),
(119, 1202425609, 'JoestarMojo', 'user', '2026-01-22 19:11:20', 0.00, 0),
(120, 1212063779, 'Bb4yxz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(121, 1212530904, 'aufab', 'user', '2026-01-22 19:11:20', 0.00, 0),
(122, 1212833646, 'MolarImpaksi', 'user', '2026-01-22 19:11:20', 0.00, 0),
(123, 1218211824, 'awstores', 'user', '2026-01-22 19:11:20', 0.00, 0),
(124, 1226579764, 'tsxlt', 'user', '2026-01-22 19:11:20', 0.00, 0),
(125, 1243597871, 'dectechnical', 'user', '2026-01-22 19:11:20', 0.00, 0),
(126, 1251110730, 'alifmiaw', 'user', '2026-01-22 19:11:20', 0.00, 0),
(127, 1263276153, 'REZEEE1', 'user', '2026-01-22 19:11:20', 0.00, 0),
(128, 1287217432, 'FarrasZ', 'user', '2026-01-22 19:11:20', 0.00, 0),
(129, 1298731874, 'HARIS_99', 'user', '2026-01-22 19:11:20', 0.00, 0),
(130, 1314067688, 'NurrahmanDwiAnggodo', 'user', '2026-01-22 19:11:20', 0.00, 0),
(131, 1314140811, 'devitaanm', 'user', '2026-01-22 19:11:20', 0.00, 0),
(132, 1318963531, 'Hanzou99', 'user', '2026-01-22 19:11:20', 0.00, 0),
(133, 1321153912, 'flourie000', 'user', '2026-01-22 19:11:20', 0.00, 0),
(134, 1321569435, 'faisxD', 'user', '2026-01-22 19:11:20', 0.00, 0),
(135, 1355555399, 'LitleMan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(136, 1366449602, 'bintangrizky', 'user', '2026-01-22 19:11:20', 0.00, 0),
(137, 1393062400, 'Fdlnwq', 'user', '2026-01-22 19:11:20', 0.00, 0),
(138, 1402074133, 'dimas_rrqevos', 'user', '2026-01-22 19:11:20', 0.00, 0),
(139, 1428308018, 'Junabdulfajar', 'user', '2026-01-22 19:11:20', 0.00, 0),
(140, 1435111789, 'mralien_id', 'user', '2026-01-22 19:11:20', 0.00, 0),
(141, 1471472060, 'Pinkyid', 'user', '2026-01-22 19:11:20', 0.00, 0),
(142, 1479616960, 'Brrrskuy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(143, 1482652813, 'pekalongans', 'user', '2026-01-22 19:11:20', 0.00, 0),
(144, 1487057962, 'mamaemados', 'user', '2026-01-22 19:11:20', 0.00, 0),
(145, 1501259609, 'HanaMacchia', 'user', '2026-01-22 19:11:20', 0.00, 0),
(146, 1512894450, 'ryygna', 'user', '2026-01-22 19:11:20', 0.00, 0),
(147, 1522648679, 'IkraamDjufri', 'user', '2026-01-22 19:11:20', 0.00, 0),
(148, 1579421919, 'danissswara', 'user', '2026-01-22 19:11:20', 0.00, 0),
(149, 1580781241, 'irfandii', 'user', '2026-01-22 19:11:20', 0.00, 0),
(150, 1610804468, 'CS Digital Marketing', 'user', '2026-01-22 19:11:20', 0.00, 0),
(151, 1612355924, 'Aldiansyahputra0', 'user', '2026-01-22 19:11:20', 0.00, 0),
(152, 1616486065, 'XIERAFIM', 'user', '2026-01-22 19:11:20', 0.00, 0),
(153, 1638630409, 'inurl007', 'user', '2026-01-22 19:11:20', 0.00, 0),
(154, 1655029601, 'ripkonsol', 'user', '2026-01-22 19:11:20', 0.00, 0),
(155, 1710531894, 'resqeiy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(156, 1723372235, 'mecaittt', 'user', '2026-01-22 19:11:20', 0.00, 0),
(157, 1733772042, 'PiediensME', 'user', '2026-01-22 19:11:20', 0.00, 0),
(158, 1741651006, 'Fratungga', 'user', '2026-01-22 19:11:20', 0.00, 0),
(159, 1752237444, 'faisalutnugraha', 'user', '2026-01-22 19:11:20', 0.00, 0),
(160, 1758665028, 'arfaisya', 'user', '2026-01-22 19:11:20', 0.00, 0),
(161, 1807235898, 'ceeeems', 'user', '2026-01-22 19:11:20', 0.00, 0),
(162, 1825312171, 'Aromasukses', 'user', '2026-01-22 19:11:20', 0.00, 0),
(163, 1847743567, 'piyo_xz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(164, 1869084853, 'opname21', 'user', '2026-01-22 19:11:20', 0.00, 0),
(165, 1889905339, 'akuhamsan', 'user', '2026-01-22 19:11:20', 0.00, 0),
(166, 1897922816, 'zdansyah', 'user', '2026-01-22 19:11:20', 0.00, 0),
(167, 1913699208, 'Gamers_indo1223', 'user', '2026-01-22 19:11:20', 0.00, 0),
(168, 1956251593, 'xezaa45', 'user', '2026-01-22 19:11:20', 0.00, 0),
(169, 1975333536, 'faikrrr', 'user', '2026-01-22 19:11:20', 0.00, 0),
(170, 2030209046, 'hidayatimurr', 'user', '2026-01-22 19:11:20', 0.00, 0),
(171, 2075863010, 'nomales69', 'user', '2026-01-22 19:11:20', 0.00, 0),
(172, 2079880834, 'FdLnStore', 'user', '2026-01-22 19:11:20', 0.00, 0),
(173, 2134987288, 'useobject', 'user', '2026-01-22 19:11:20', 0.00, 0),
(174, 6511470350, 'pejabatnegeriRI', 'user', '2026-01-22 19:11:20', 0.00, 0),
(176, 5018858575, 'birulaut0', 'user', '2026-01-22 19:11:20', 0.00, 0),
(177, 6288953556, 'IndiXbiz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(178, 7453901183, 'ChochoPiss', 'user', '2026-01-22 19:11:20', 0.00, 0),
(179, 8235819300, 'antastoreid', 'user', '2026-01-22 19:11:20', 0.00, 0),
(180, 7078001626, 'Pshy2103', 'user', '2026-01-22 19:11:20', 0.00, 0),
(181, 7600008581, 'uuiiaa12', 'user', '2026-01-22 19:11:20', 0.00, 0),
(182, 6466499098, 'familysetiawanfbgreen', 'user', '2026-01-22 19:11:20', 0.00, 0),
(183, 6275327822, 'sierraechopapa', 'user', '2026-01-22 19:11:20', 0.00, 0),
(184, 6856056210, 'Gppputraa', 'user', '2026-01-22 19:11:20', 0.00, 0),
(185, 5042712778, 'infinitumfx', 'user', '2026-01-22 19:11:20', 0.00, 0),
(186, 7216147603, 'Cloudfrare', 'user', '2026-01-22 19:11:20', 0.00, 0),
(187, 5820060148, 'FreedaCloud', 'user', '2026-01-22 19:11:20', 0.00, 0),
(188, 5620553297, 'setiawanfbgreen01', 'user', '2026-01-22 19:11:20', 0.00, 0),
(189, 6988892214, 'Evoguee', 'user', '2026-01-22 19:11:20', 0.00, 0),
(190, 8292236592, 'hijkyu12', 'user', '2026-01-22 19:11:20', 0.00, 0),
(191, 5726866374, 'Faisalfatih', 'user', '2026-01-22 19:11:20', 0.00, 0),
(192, 7301335818, 'BoabAbdulAziz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(193, 5065537786, 'chaleeda_sol', 'user', '2026-01-22 19:11:20', 0.00, 0),
(194, 6613484476, 'aristotlesss', 'user', '2026-01-22 19:11:20', 0.00, 0),
(195, 8280969596, 'Atharrazka', 'user', '2026-01-22 19:11:20', 0.00, 0),
(196, 7030434207, 'greenawatterson', 'user', '2026-01-22 19:11:20', 0.00, 0),
(197, 7372687085, 'Pukidoki', 'user', '2026-01-22 19:11:20', 0.00, 0),
(198, 5905006656, 'wibuglowup', 'user', '2026-01-22 19:11:20', 0.00, 0),
(199, 6943830709, 'ryanfajarss', 'user', '2026-01-22 19:11:20', 0.00, 0),
(200, 5240883625, 'shuriza76', 'user', '2026-01-22 19:11:20', 0.00, 0),
(201, 7188733717, 'Maratusuuu', 'user', '2026-01-22 19:11:20', 0.00, 0),
(202, 6853483349, 'Shine_officia', 'user', '2026-01-22 19:11:20', 0.00, 0),
(203, 6747725579, 'LHEN_XD', 'user', '2026-01-22 19:11:20', 0.00, 0),
(204, 7429827184, 'sinkayuvi', 'user', '2026-01-22 19:11:20', 0.00, 0),
(205, 7766691744, 'XccVccVn', 'user', '2026-01-22 19:11:20', 0.00, 0),
(206, 6005918651, 'pejuangpbbb', 'user', '2026-01-22 19:11:20', 0.00, 0),
(207, 7352640131, 'keennan1', 'user', '2026-01-22 19:11:20', 0.00, 0),
(208, 5981263145, 'Enryuuz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(209, 6886529931, 'xsrtxg', 'user', '2026-01-22 19:11:20', 0.00, 0),
(210, 8168215436, 'Ib', 'user', '2026-01-22 19:11:20', 0.00, 0),
(211, 7460553836, 'mhmd_fikri14', 'user', '2026-01-22 19:11:20', 0.00, 0),
(212, 7456806701, 'MyAgoks', 'user', '2026-01-22 19:11:20', 0.00, 0),
(213, 6545249105, 'galaxygameid', 'user', '2026-01-22 19:11:20', 0.00, 0),
(214, 7113697936, 'Zilongnew', 'user', '2026-01-22 19:11:20', 0.00, 0),
(215, 5439470956, 'x2yxn', 'user', '2026-01-22 19:11:20', 0.00, 0),
(216, 5171079162, 'fatk_06', 'user', '2026-01-22 19:11:20', 0.00, 0),
(217, 6019217122, 'Sutacy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(218, 7247082971, 'luzyaja', 'user', '2026-01-22 19:11:20', 0.00, 0),
(219, 6955804107, 'hajetzu', 'user', '2026-01-22 19:11:20', 0.00, 0),
(220, 6824817983, 'keboturu4', 'user', '2026-01-22 19:11:20', 0.00, 0),
(221, 7619341949, 'xygals', 'user', '2026-01-22 19:11:20', 0.00, 0),
(222, 6598416616, 'Kebalcorwod', 'user', '2026-01-22 19:11:20', 0.00, 0),
(224, 7030021318, 'hidupdikampung', 'user', '2026-01-22 19:11:20', 0.00, 0),
(225, 7476499296, 'cleeron', 'user', '2026-01-22 19:11:20', 0.00, 0),
(226, 7156150710, 'Iamkurniawann', 'user', '2026-01-22 19:11:20', 0.00, 0),
(227, 7121558922, 'Hudzzzzzzzzzzzzzz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(228, 5446371049, 'marcsidzz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(229, 7319656437, 'rherean', 'user', '2026-01-22 19:11:20', 0.00, 0),
(230, 5911552584, 'Azahamandah', 'user', '2026-01-22 19:11:20', 0.00, 0),
(231, 6977096764, 'isaqq11', 'user', '2026-01-22 19:11:20', 0.00, 0),
(232, 5542361049, 'zekksparow', 'user', '2026-01-22 19:11:20', 0.00, 0),
(233, 8294177900, 'Hansstrong', 'user', '2026-01-22 19:11:20', 0.00, 0),
(234, 7782231634, 'bunda2207', 'user', '2026-01-22 19:11:20', 0.00, 0),
(235, 7103179153, 'gocode_id', 'user', '2026-01-22 19:11:20', 0.00, 0),
(236, 5913046687, 'Rockygerung122', 'user', '2026-01-22 19:11:20', 0.00, 0),
(237, 6276225881, 'deakjs', 'user', '2026-01-22 19:11:20', 0.00, 0),
(238, 6196784375, 'Syaa_store', 'user', '2026-01-22 19:11:20', 0.00, 0),
(239, 7784158377, 'kaiiiaa', 'user', '2026-01-22 19:11:20', 0.00, 0),
(240, 6361355342, 'florync3', 'user', '2026-01-22 19:11:20', 0.00, 0),
(241, 5316317443, 'HIPOCRITICAL', 'user', '2026-01-22 19:11:20', 0.00, 0),
(242, 8001494070, 'nndaaa123', 'user', '2026-01-22 19:11:20', 0.00, 0),
(243, 5523377887, 'Daren4492', 'user', '2026-01-22 19:11:20', 0.00, 0),
(244, 5798612399, 'Lmnthroe', 'user', '2026-01-22 19:11:20', 0.00, 0),
(245, 8473291435, 'bondjol_care', 'user', '2026-01-22 19:11:20', 0.00, 0),
(246, 5664711712, 'Mohammad Sholikhin', 'user', '2026-01-22 19:11:20', 0.00, 0),
(247, 5088838235, 'Samsulpersib', 'user', '2026-01-22 19:11:20', 0.00, 0),
(248, 6858267528, 'bluersfiee', 'user', '2026-01-22 19:11:20', 0.00, 0),
(249, 5860788355, 'eclairemy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(250, 6071439387, 'MaULzSTORE', 'user', '2026-01-22 19:11:20', 0.00, 0),
(251, 6634699146, 'Clementinesbaru', 'user', '2026-01-22 19:11:20', 0.00, 0),
(252, 6259964934, 'Rayzell23', 'user', '2026-01-22 19:11:20', 0.00, 0),
(253, 6207127602, 'Niskay_store', 'user', '2026-01-22 19:11:20', 0.00, 0),
(254, 6621279407, 'Xvituz666', 'user', '2026-01-22 19:11:20', 0.00, 0),
(255, 6432383398, 'icecreemmm', 'user', '2026-01-22 19:11:20', 0.00, 0),
(256, 8290234728, 'interlakenf', 'user', '2026-01-22 19:11:20', 0.00, 0),
(257, 8138279196, 'morgannboyy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(258, 5867743936, 'AlfaRizi29', 'user', '2026-01-22 19:11:20', 0.00, 0),
(259, 7349565085, 'kirkog99', 'user', '2026-01-22 19:11:20', 0.00, 0),
(260, 7824538006, 'lawliet_0909', 'user', '2026-01-22 19:11:20', 0.00, 0),
(261, 6108495154, 'ninostrn', 'user', '2026-01-22 19:11:20', 0.00, 0),
(262, 6675089726, 'zekistore21', 'user', '2026-01-22 19:11:20', 0.00, 0),
(263, 6072904376, 'dimnans', 'user', '2026-01-22 19:11:20', 0.00, 0),
(264, 6506025791, 'premiumysy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(265, 5854017651, 'QuinYukie', 'user', '2026-01-22 19:11:20', 0.00, 0),
(266, 6742008418, 'Dikzz917', 'user', '2026-01-22 19:11:20', 0.00, 0),
(267, 7712834912, 'tuguarca', 'user', '2026-01-22 19:11:20', 0.00, 0),
(268, 5277617103, 'imengreal', 'user', '2026-01-22 19:11:20', 0.00, 0),
(269, 5015071347, 'robinnn8', 'user', '2026-01-22 19:11:20', 0.00, 0),
(270, 7258189949, 'pratiwii16', 'user', '2026-01-22 19:11:20', 0.00, 0),
(271, 7167770377, 'ranynur97', 'user', '2026-01-22 19:11:20', 0.00, 0),
(272, 7729174640, 'Adamsanout', 'user', '2026-01-22 19:11:20', 0.00, 0),
(273, 7432124467, 'sycrientdigital_bot', 'user', '2026-01-22 19:11:20', 0.00, 0),
(274, 6829175553, 'Dazelinos', 'user', '2026-01-22 19:11:20', 0.00, 0),
(275, 7324916833, 'Kim', 'user', '2026-01-22 19:11:20', 0.00, 0),
(276, 6341798611, 'sisecto', 'user', '2026-01-22 19:11:20', 0.00, 0),
(277, 7928412285, 'divandraa', 'user', '2026-01-22 19:11:20', 0.00, 0),
(278, 6160424551, 'Drosek', 'user', '2026-01-22 19:11:20', 0.00, 0),
(279, 8449846829, 'Sarnawi', 'user', '2026-01-22 19:11:20', 0.00, 0),
(280, 6268235380, 'nReiinn', 'user', '2026-01-22 19:11:20', 0.00, 0),
(281, 6324582689, 'Hyukasfaka', 'user', '2026-01-22 19:11:20', 0.00, 0),
(282, 7435241444, 'binsikboyzz', 'user', '2026-01-22 19:11:20', 0.00, 0),
(283, 6365622419, 'Hashkey1007', 'user', '2026-01-22 19:11:20', 0.00, 0),
(284, 7050383711, 'ndayra', 'user', '2026-01-22 19:11:20', 0.00, 0),
(285, 7929698593, 'najogix', 'user', '2026-01-22 19:11:20', 0.00, 0),
(286, 8074111220, 'RambolOffc', 'user', '2026-01-22 19:11:20', 0.00, 0),
(287, 6933824677, 'Firmxn_N4t0x', 'user', '2026-01-22 19:11:20', 0.00, 0),
(288, 7450277566, 'aditya_daryata', 'user', '2026-01-22 19:11:20', 0.00, 0),
(289, 6079446904, 'Ngaworciy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(290, 8088136691, 'Jeri', 'user', '2026-01-22 19:11:20', 0.00, 0),
(291, 8399594316, 'Ciputraa28', 'user', '2026-01-22 19:11:20', 0.00, 0),
(292, 8391692889, 'blankuname', 'user', '2026-01-22 19:11:20', 0.00, 0),
(293, 8174996958, 'Adullllah', 'user', '2026-01-22 19:11:20', 0.00, 0),
(294, 5204395667, 'grimmjowjeager', 'user', '2026-01-22 19:11:20', 0.00, 0),
(295, 7150052716, 'Fall', 'user', '2026-01-22 19:11:20', 0.00, 0),
(296, 5499696229, 'Dienthea', 'user', '2026-01-22 19:11:20', 0.00, 0),
(297, 7559830499, 'basakerr', 'user', '2026-01-22 19:11:20', 0.00, 0),
(298, 7649353668, 'Artgoldseds', 'user', '2026-01-22 19:11:20', 0.00, 0),
(299, 5472091804, 'goxshe', 'user', '2026-01-22 19:11:20', 0.00, 0),
(300, 7132630322, 'Colyu_12', 'user', '2026-01-22 19:11:20', 0.00, 0),
(301, 7048006692, 'AlwiMewing', 'user', '2026-01-22 19:11:20', 0.00, 0),
(302, 6657268174, 'rianxhu', 'user', '2026-01-22 19:11:20', 0.00, 0),
(303, 7251635476, 'Zeiyki', 'user', '2026-01-22 19:11:20', 0.00, 0),
(304, 8515743494, 'Bomen99', 'user', '2026-01-22 19:11:20', 0.00, 0),
(305, 6963912563, 'aangkg', 'user', '2026-01-22 19:11:20', 0.00, 0),
(306, 6279121065, 'fhrlzy', 'user', '2026-01-22 19:11:20', 0.00, 0),
(307, 6846012376, 'YusufOfficial_id', 'user', '2026-01-22 19:11:20', 0.00, 0),
(308, 5173307688, 'youreiky', 'user', '2026-01-22 19:11:20', 0.00, 0),
(309, 8365244979, 'roosterfly', 'user', '2026-01-22 19:11:20', 0.00, 0),
(310, 6250133033, 'R', 'user', '2026-01-22 19:11:20', 0.00, 0),
(311, 6059775462, 'Ziwak56', 'user', '2026-01-22 19:11:20', 0.00, 0),
(312, 7717971834, 'h2flood', 'user', '2026-01-22 19:11:20', 0.00, 0),
(313, 8521075720, 'ganiguard999', 'user', '2026-01-22 19:11:20', 0.00, 0),
(314, 7031670553, 'fahrixdxd', 'user', '2026-01-22 19:11:20', 0.00, 0),
(315, 6219993459, 'zayn00713', 'user', '2026-01-22 19:11:20', 0.00, 0),
(316, 6858782883, 'secretpremium7', 'user', '2026-01-22 19:11:20', 0.00, 0),
(317, 8518345749, 'nstorexdc', 'user', '2026-01-22 19:11:20', 0.00, 0),
(318, 7855649153, 'cleivana69', 'user', '2026-01-22 19:11:20', 0.00, 0),
(319, 8422277840, 'arthurauv', 'user', '2026-01-22 19:11:20', 0.00, 0),
(320, 8328865082, 'alexsanderaje', 'user', '2026-01-22 19:11:20', 0.00, 0),
(321, 5572657542, 'mchmh1', 'user', '2026-01-22 19:11:20', 0.00, 0),
(322, 8211110114, 'Karladian', 'user', '2026-01-22 19:11:20', 0.00, 0),
(323, 7874817909, 'windigitals_id', 'user', '2026-01-22 19:11:20', 0.00, 0),
(324, 5489652482, 'Si_Dompul', 'user', '2026-01-22 19:11:20', 0.00, 0),
(325, 5965689451, 'ownerhkstore1', 'user', '2026-01-22 19:11:20', 0.00, 0),
(326, 7959303329, 'Kocheeeeng', 'user', '2026-01-22 19:11:20', 0.00, 0),
(327, 7168635121, 'SaffiBailee', 'user', '2026-01-22 19:11:20', 0.00, 0),
(328, 6074463370, 'shuvohassan00', 'user', '2026-01-22 19:11:20', 0.00, 0),
(329, 8129195112, 'kwiddd', 'user', '2026-01-22 19:11:20', 0.00, 0),
(330, 8536849809, 'Selaaprillia', 'user', '2026-01-22 19:11:20', 0.00, 0),
(331, 8478729652, 'markxplorer9699', 'user', '2026-01-22 19:11:20', 0.00, 0),
(332, 6164692068, 'R4J1B_ID', 'user', '2026-01-22 19:11:20', 0.00, 0),
(333, 5867301097, 'nl0af', 'user', '2026-01-22 19:11:20', 0.00, 0),
(334, 5742642785, 'ragilq', 'user', '2026-01-22 19:11:20', 0.00, 0),
(335, 6472544292, 'juugostore', 'user', '2026-01-22 19:11:20', 0.00, 0),
(336, 6636273319, 'Yazz0712', 'user', '2026-01-22 19:11:20', 0.00, 0),
(337, 6934811639, 'xxxabaraa', 'user', '2026-01-22 19:11:20', 0.00, 0),
(338, 8064645192, 'jafvierpena', 'user', '2026-01-22 19:11:20', 0.00, 0),
(339, 6552920584, 'Mikoch_uu', 'user', '2026-01-22 19:11:20', 0.00, 0),
(340, 8576426980, 'D', 'user', '2026-01-22 19:11:20', 0.00, 0),
(341, 5505115894, 'ietes', 'user', '2026-01-22 19:11:20', 0.00, 0),
(342, 7821918442, 'daffaheroikzre', 'user', '2026-01-22 19:11:20', 0.00, 0),
(343, 8191591312, 'Arip', 'user', '2026-01-22 19:11:21', 0.00, 0),
(344, 6798849736, 'charIesleklerc', 'user', '2026-01-22 19:11:21', 0.00, 0),
(345, 5506668960, 'noztech7', 'user', '2026-01-22 19:11:21', 0.00, 0),
(346, 5541516607, 'rickyeeez', 'user', '2026-01-22 19:11:21', 0.00, 0),
(347, 6852852045, 'pTyphoon', 'user', '2026-01-22 19:11:21', 0.00, 0),
(348, 5360966020, 'ouvertly', 'user', '2026-01-22 19:11:21', 0.00, 0),
(349, 6556525215, 'Farizzmee', 'user', '2026-01-22 19:11:21', 0.00, 0),
(350, 6179105341, 'bondjol_care2', 'user', '2026-01-22 19:11:21', 0.00, 0),
(351, 5509077569, 'ai7n4w7ocrde', 'user', '2026-01-22 19:11:21', 0.00, 0),
(352, 7546772599, 'maudisayang', 'user', '2026-01-22 19:11:21', 0.00, 0),
(353, 5179485652, 'Seriuskaan', 'user', '2026-01-22 19:11:21', 0.00, 0),
(354, 7421510499, 'pengenngec', 'user', '2026-01-22 19:11:21', 0.00, 0),
(355, 6870621970, 'si_unyiIl', 'user', '2026-01-22 19:11:21', 0.00, 0),
(356, 8284050954, 'ReyyPlus', 'user', '2026-01-22 19:11:21', 0.00, 0),
(357, 6758768314, 'aruuuygy', 'user', '2026-01-22 19:11:21', 0.00, 0),
(358, 5322523525, 'Isnaenifebrianti', 'user', '2026-01-22 19:11:21', 0.00, 0);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `telegram_id` (`telegram_id`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeks untuk tabel `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `category_id` (`category_id`);

--
-- Indeks untuk tabel `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `stocks`
--
ALTER TABLE `stocks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `telegram_id` (`telegram_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `stocks`
--
ALTER TABLE `stocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=359;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `stocks`
--
ALTER TABLE `stocks`
  ADD CONSTRAINT `stocks_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
