-- Backup x
-- Date: 2026-01-27T18:18:30.475Z

DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `telegram_id` bigint(20) NOT NULL,
  `added_by` bigint(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `telegram_id` (`telegram_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `categories` VALUES (3, 'CHATGPT', '2026-01-23 03:48:26');

DROP TABLE IF EXISTS `deposits`;
CREATE TABLE `deposits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` varchar(100) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` enum('pending','completed','expired') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `deposits` VALUES (1, 'DEP2601232FGRX3', 6501087981, 500, 'completed', '2026-01-23 02:53:26');
INSERT INTO `deposits` VALUES (2, 'DEP260125E3NUFQ', 1975333536, 20000, 'pending', '2026-01-26 07:45:40');

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `snk` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `products` VALUES (2, 3, 'gpt1', 'CHATGPT BUSINES', 4000, '- FULL PRIVATE - NO GARANSI - AKSES (generator.email) 👌', '2026-01-23 03:50:10', 'Syarat dan ketentuan  .\n-Akses gunakan generator.email\n-Password : terusingat.321');
INSERT INTO `products` VALUES (3, 3, 'gpt2', 'CHATGPT BUSINES GARANSI', 10000, '- FULLPRIVATE - FULL GARANSI - STRONG ACC - AKSES (generator.email)', '2026-01-23 03:53:43', 'Syarat dan ketentuan  .\n-Claim garansi bisa chat admin ya\n-Akses gunakan generator.email\n-Password : terusingat.321');
INSERT INTO `products` VALUES (4, 3, 'gpt3', 'CHATGPT PLUS', 4000, '- FULLPRIVATE - NO GARANSI - STRONG ACC - AKSES (generator.email)', '2026-01-23 03:55:34', 'Syarat dan ketentuan  .\n-Akses gunakan generator.email\n-Password : terusingat.321');
INSERT INTO `products` VALUES (5, 3, 'gpt4', 'CHATGPT PLUS GARANSI', 10000, '- FULLPRIVATE - FULL GARANSI - STRONG ACC - AKSES (generator.email)', '2026-01-23 03:55:51', 'Syarat dan ketentuan  .\n-Claim garansi bisa chat admin ya\n-Akses gunakan generator.email\n-Password : terusingat.321');

DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `photo_enabled` tinyint(1) DEFAULT 0,
  `photo_id` varchar(255) DEFAULT NULL,
  `welcome_message` text DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 5.0,
  `reviews` int(11) DEFAULT 0,
  `pakasir_slug` varchar(255) DEFAULT 'fastx',
  `pakasir_apikey` varchar(255) DEFAULT 't49xriyZJgGFC02PvgXJX5KreOa03fYJ',
  `trxall` int(11) DEFAULT 0,
  `alluser` int(11) DEFAULT 0,
  `backup_interval` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `settings` VALUES (1, 1, 'AgACAgUAAxkBAAEBCE1pdGfVcze6ip_dhkYsVr7Co2V2mwACQw5rG5h1oFc2GrLnJInozAEAAwIAA3gAAzgE', 'Halo {name} 👋🏼\n{tanggal}\n\n" {motiv} "\n\nUser Info :\n└ ID : {id}\n└ Username : {username}\n└ Transaksi : {trx}\n└ Saldo Pengguna : Rp. {saldo}\n\nBOT Stats :\n└ Terjual : {trxall} pcs\n└ Total User : {alluser}\n\nShortcuts :\n/start – Mulai bot\n/produk - mulai order\n/saldo – Cek saldo', '4.8', 239, 'fastx', 't49xriyZJgGFC02PvgXJX5KreOa03fYJ', 56876, 4670, '1h');

DROP TABLE IF EXISTS `stocks`;
CREATE TABLE `stocks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `data` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `stocks_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=293 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `stocks` VALUES (283, 2, 'lobsterxl@sobatprem.web.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (284, 2, 'cuco9575@jagopay.biz.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (285, 2, '36233623@sobatprem.web.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (286, 2, 'vandalismelolokz@jagopay.biz.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (287, 2, 'choco1@sobatprem.web.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (288, 2, 'scottydk@jagopay.biz.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (289, 2, 'anavilla51@sobatprem.web.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (290, 2, 'epochasp1@sobatprem.web.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (291, 2, 'aridontian@sobatprem.web.id', '2026-01-26 17:39:50');
INSERT INTO `stocks` VALUES (292, 2, 'rover67@jagopay.biz.id', '2026-01-26 17:39:50');

DROP TABLE IF EXISTS `transactions`;
CREATE TABLE `transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` varchar(100) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` enum('pending','completed','expired') DEFAULT 'pending',
  `payment_method` varchar(50) DEFAULT 'qris',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `transactions` VALUES (1, '260123XU2HKX', 6501087981, 1, 1, 100, 'pending', 'qris', '2026-01-23 01:53:55');
INSERT INTO `transactions` VALUES (2, '2601233CHWYI', 6501087981, 1, 5, 500, 'pending', 'qris', '2026-01-23 01:58:40');
INSERT INTO `transactions` VALUES (3, '260123HH3XIT', 6501087981, 1, 1, 500, 'pending', 'qris', '2026-01-23 02:00:53');
INSERT INTO `transactions` VALUES (4, '260123I0DJ6G', 6501087981, 1, 1, 500, 'completed', 'qris', '2026-01-23 02:04:05');
INSERT INTO `transactions` VALUES (5, '260123YXHKMN', 6501087981, 1, 1, 500, 'completed', 'qris', '2026-01-23 02:18:01');
INSERT INTO `transactions` VALUES (6, '260122ML4HW6', 906701385, 2, 3, 12000, 'completed', 'qris', '2026-01-23 08:50:27');
INSERT INTO `transactions` VALUES (7, '260122KVNRJ2', 7301335818, 2, 1, 4000, 'completed', 'qris', '2026-01-23 08:57:44');
INSERT INTO `transactions` VALUES (8, '260122CSU943', 906701385, 2, 4, 16000, 'completed', 'qris', '2026-01-23 09:04:57');
INSERT INTO `transactions` VALUES (9, '260122Y0X2A0', 1995415043, 4, 1, 4000, 'completed', 'qris', '2026-01-23 10:13:37');
INSERT INTO `transactions` VALUES (10, '260122UM2928', 1212063779, 3, 1, 10000, 'completed', 'qris', '2026-01-23 10:16:07');
INSERT INTO `transactions` VALUES (11, '2601220LJTXZ', 400399482, 2, 1, 4000, 'completed', 'qris', '2026-01-23 10:39:24');
INSERT INTO `transactions` VALUES (12, '260122WFPTM2', 400399482, 2, 1, 4000, 'completed', 'qris', '2026-01-23 10:56:51');
INSERT INTO `transactions` VALUES (13, '260122Z0UGMF', 7587303225, 2, 1, 4000, 'pending', 'qris', '2026-01-23 11:03:19');
INSERT INTO `transactions` VALUES (14, '260122AKX8X9', 7600008581, 3, 1, 10000, 'completed', 'qris', '2026-01-23 11:28:16');
INSERT INTO `transactions` VALUES (15, '260122LXLOKD', 6552920584, 3, 1, 10000, 'pending', 'qris', '2026-01-23 11:33:26');
INSERT INTO `transactions` VALUES (16, '260122U7XS09', 7874817909, 4, 1, 4000, 'pending', 'qris', '2026-01-23 11:45:04');
INSERT INTO `transactions` VALUES (17, '260122D9XTZM', 1138075822, 2, 1, 4000, 'completed', 'qris', '2026-01-23 11:55:12');
INSERT INTO `transactions` VALUES (18, '2601227D5MP3', 2134987288, 3, 1, 10000, 'pending', 'qris', '2026-01-23 12:40:36');
INSERT INTO `transactions` VALUES (19, '260122F8PFB3', 7188733717, 2, 4, 16000, 'completed', 'qris', '2026-01-23 13:54:39');
INSERT INTO `transactions` VALUES (20, '260122593MVM', 865264581, 3, 1, 10000, 'completed', 'qris', '2026-01-23 15:13:55');
INSERT INTO `transactions` VALUES (21, '260122AU750J', 400399482, 3, 1, 10000, 'completed', 'qris', '2026-01-23 15:46:27');
INSERT INTO `transactions` VALUES (22, '260123ZJ9IH9', 6365622419, 3, 1, 10000, 'pending', 'qris', '2026-01-23 19:25:22');
INSERT INTO `transactions` VALUES (23, '260123DEHVNK', 7435241444, 2, 1, 4000, 'completed', 'qris', '2026-01-23 21:29:45');
INSERT INTO `transactions` VALUES (24, '2601231O6WA6', 5018858575, 2, 1, 4000, 'completed', 'qris', '2026-01-23 21:46:23');
INSERT INTO `transactions` VALUES (25, '2601239AH0RH', 1212063779, 3, 1, 10000, 'completed', 'qris', '2026-01-24 05:04:54');
INSERT INTO `transactions` VALUES (26, '2601234XANJK', 8138279196, 2, 1, 4000, 'completed', 'qris', '2026-01-24 06:04:00');
INSERT INTO `transactions` VALUES (27, '26012304O589', 7435241444, 2, 1, 4000, 'completed', 'qris', '2026-01-24 06:46:29');
INSERT INTO `transactions` VALUES (28, '260123XJUMQD', 7188733717, 2, 3, 12000, 'completed', 'qris', '2026-01-24 06:46:43');
INSERT INTO `transactions` VALUES (29, '2601247EC91D', 6977096764, 3, 1, 10000, 'pending', 'qris', '2026-01-24 15:05:33');
INSERT INTO `transactions` VALUES (30, '260124PBCY6I', 6977096764, 2, 1, 4000, 'completed', 'qris', '2026-01-24 15:06:17');
INSERT INTO `transactions` VALUES (31, '2601248MVK2P', 8174996958, 4, 1, 4000, 'pending', 'qris', '2026-01-25 06:07:17');
INSERT INTO `transactions` VALUES (32, '2601242ZRR04', 8174996958, 2, 1, 4000, 'completed', 'qris', '2026-01-25 06:44:44');
INSERT INTO `transactions` VALUES (33, '260125VRXTZE', 7167770377, 3, 1, 10000, 'completed', 'qris', '2026-01-25 14:17:27');
INSERT INTO `transactions` VALUES (34, '260126BTD0I1', 7188733717, 2, 3, 12000, 'pending', 'qris', '2026-01-26 09:01:46');
INSERT INTO `transactions` VALUES (35, '260126I1LIQH', 7188733717, 2, 5, 20000, 'completed', 'qris', '2026-01-26 09:03:40');
INSERT INTO `transactions` VALUES (36, '260126K7QU6X', 906701385, 2, 4, 16000, 'completed', 'qris', '2026-01-27 02:38:22');

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `telegram_id` bigint(20) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `role` enum('owner','admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `balance` decimal(15,2) DEFAULT 0.00,
  `saldo` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `telegram_id` (`telegram_id`)
) ENGINE=InnoDB AUTO_INCREMENT=640 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `users` VALUES (1, 8005821151, 'nuroela', 'user', '2026-01-23 00:11:37', '0.00', 0);
INSERT INTO `users` VALUES (2, 6501087981, 'csfastcell', 'user', '2026-01-23 00:11:51', '0.00', 392000);
INSERT INTO `users` VALUES (48, 2833381, 'Uncleney', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (49, 108596958, 'Evergreen_Kaskus', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (50, 163335047, 'banirisset', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (51, 176968631, 'sigitrahardjo', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (52, 199098234, 'wirayuda_pra', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (53, 237899540, 'Ariskisan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (54, 265500639, 'nurhadiarian', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (55, 266267960, 'Patrickjabrik', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (56, 293394755, 'ahmad_hidayat27', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (57, 310836143, 'beamingturtle', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (58, 389770285, 'layerdouble', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (59, 400399482, 'Zorch5768', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (60, 419334694, 'Arif00zeo', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (61, 425134037, 'amirun_rayan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (62, 441913881, 'arjun_nurdiansyah', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (63, 457946890, 'masekodigital', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (64, 470450888, 'irwancp', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (65, 477319843, 'Adiqnasy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (66, 491111393, 'abhjek', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (67, 496364901, 'Ravputra', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (68, 508077278, 'dhiyan1826', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (69, 613345520, 'zriken', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (70, 620019983, 'roverbrush', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (71, 643201142, 'Brv_dk', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (72, 652240716, 'dwinug25', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (73, 655330431, 'psraw', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (74, 695315531, 'ulfarisw', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (75, 710876434, 'rifkyramdhani', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (76, 768713979, 'Tegarrohim', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (77, 812826573, 'kacanglemon', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (78, 816545639, 'sidiqalfi', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (79, 823104897, 'alpi_muh', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (80, 824350680, 'Geshia_Chan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (81, 847252180, 'rzvm13', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (82, 852396375, 'Manunisa', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (83, 865264581, 'LexBeatting', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (84, 902492390, 'nurfitriyan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (85, 906701385, 'marshepollo', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (86, 910303112, 'nightsly', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (87, 911787524, 'chalkunxd', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (88, 914309701, 'alianawawi', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (89, 915433147, 'wafi0205', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (90, 920188621, 'Rizav19', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (91, 922123541, 'rzzdk', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (92, 935576455, 'FarkySet', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (93, 942088392, 'Riil13', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (94, 955211356, 'adityahadin', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (95, 965503024, 'alifm66', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (96, 971398440, 'almaslur', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (97, 981145661, 'nyankofficial', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (98, 983157193, 'frmnsyhmjd', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (99, 988616171, 'ssaapppppbeach', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (100, 1000271892, 'amanajalabang', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (101, 1000691950, 'iamimawnx', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (102, 1010653912, 'syl_chn', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (103, 1028557063, 'P3RUS4KC0D3', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (104, 1036450005, 'Sixmaid', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (105, 1053404549, 'adamm021', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (106, 1088241926, 'zuko077', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (107, 1107590299, 'Riady_A', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (108, 1110314962, 'kingfastbuy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (109, 1118867382, 'FauzanMugi', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (110, 1135776628, 'freemansyah', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (111, 1138075822, 'bangpeey', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (112, 1146205420, 'SUPERnasidinginRD', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (113, 1154294214, 'xxcyy7', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (114, 1168396969, 'Adam_webdev', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (115, 1172184504, 'CookiePan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (116, 1181458151, 'vinspedia888', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (117, 1188090074, 'mhassanfuadd', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (118, 1197913610, 'dekastoria', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (119, 1202425609, 'JoestarMojo', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (120, 1212063779, 'Bb4yxz', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (121, 1212530904, 'aufab', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (122, 1212833646, 'MolarImpaksi', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (123, 1218211824, 'awstores', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (124, 1226579764, 'tsxlt', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (125, 1243597871, 'dectechnical', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (126, 1251110730, 'alifmiaw', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (127, 1263276153, 'REZEEE1', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (128, 1287217432, 'FarrasZ', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (129, 1298731874, 'HARIS_99', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (130, 1314067688, 'NurrahmanDwiAnggodo', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (131, 1314140811, 'devitaanm', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (132, 1318963531, 'Hanzou99', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (133, 1321153912, 'flourie000', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (134, 1321569435, 'faisxD', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (135, 1355555399, 'LitleMan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (136, 1366449602, 'bintangrizky', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (137, 1393062400, 'Fdlnwq', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (138, 1402074133, 'dimas_rrqevos', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (139, 1428308018, 'Junabdulfajar', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (140, 1435111789, 'mralien_id', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (141, 1471472060, 'Pinkyid', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (142, 1479616960, 'Brrrskuy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (143, 1482652813, 'pekalongans', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (144, 1487057962, 'mamaemados', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (145, 1501259609, 'HanaMacchia', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (146, 1512894450, 'ryygna', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (147, 1522648679, 'IkraamDjufri', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (148, 1579421919, 'danissswara', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (149, 1580781241, 'irfandii', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (150, 1610804468, 'CS Digital Marketing', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (151, 1612355924, 'Aldiansyahputra0', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (152, 1616486065, 'XIERAFIM', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (153, 1638630409, 'inurl007', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (154, 1655029601, 'ripkonsol', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (155, 1710531894, 'resqeiy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (156, 1723372235, 'mecaittt', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (157, 1733772042, 'PiediensME', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (158, 1741651006, 'Fratungga', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (159, 1752237444, 'faisalutnugraha', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (160, 1758665028, 'arfaisya', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (161, 1807235898, 'ceeeems', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (162, 1825312171, 'Aromasukses', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (163, 1847743567, 'piyo_xz', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (164, 1869084853, 'opname21', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (165, 1889905339, 'akuhamsan', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (166, 1897922816, 'zdansyah', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (167, 1913699208, 'Gamers_indo1223', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (168, 1956251593, 'xezaa45', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (169, 1975333536, 'faikrrr', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (170, 2030209046, 'hidayatimurr', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (171, 2075863010, 'nomales69', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (172, 2079880834, 'FdLnStore', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (173, 2134987288, 'useobject', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (174, 6511470350, 'pejabatnegeriRI', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (176, 5018858575, 'birulaut0', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (177, 6288953556, 'IndiXbiz', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (178, 7453901183, 'ChochoPiss', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (179, 8235819300, 'antastoreid', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (180, 7078001626, 'Pshy2103', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (181, 7600008581, 'uuiiaa12', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (182, 6466499098, 'familysetiawanfbgreen', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (183, 6275327822, 'sierraechopapa', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (184, 6856056210, 'Gppputraa', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (185, 5042712778, 'infinitumfx', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (186, 7216147603, 'Cloudfrare', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (187, 5820060148, 'FreedaCloud', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (188, 5620553297, 'setiawanfbgreen01', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (189, 6988892214, 'Evoguee', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (190, 8292236592, 'hijkyu12', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (191, 5726866374, 'Faisalfatih', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (192, 7301335818, 'karapearly', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (193, 5065537786, 'chaleeda_sol', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (194, 6613484476, 'aristotlesss', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (195, 8280969596, 'Atharrazka', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (196, 7030434207, 'greenawatterson', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (197, 7372687085, 'Pukidoki', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (198, 5905006656, 'wibuglowup', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (199, 6943830709, 'ryanfajarss', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (200, 5240883625, 'shuriza76', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (201, 7188733717, 'Maratusuuu', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (202, 6853483349, 'Shine_officia', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (203, 6747725579, 'LHEN_XD', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (204, 7429827184, 'sinkayuvi', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (205, 7766691744, 'XccVccVn', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (206, 6005918651, 'pejuangpbbb', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (207, 7352640131, 'keennan1', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (208, 5981263145, 'Arlenegrce', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (209, 6886529931, 'xsrtxg', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (210, 8168215436, 'Ib', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (211, 7460553836, 'mhmd_fikri14', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (212, 7456806701, 'MyAgoks', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (213, 6545249105, 'galaxygameid', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (214, 7113697936, 'Zilongnew', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (215, 5439470956, 'x2yxn', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (216, 5171079162, 'fatk_06', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (217, 6019217122, 'Bisjhop', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (218, 7247082971, 'luzyaja', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (219, 6955804107, 'hajetzu', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (220, 6824817983, 'keboturu4', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (221, 7619341949, 'xygals', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (222, 6598416616, 'Kebalcorwod', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (224, 7030021318, 'hidupdikampung', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (225, 7476499296, 'cleeron', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (226, 7156150710, 'Iamkurniawann', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (227, 7121558922, 'Hudzzzzzzzzzzzzzz', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (228, 5446371049, 'marcsidzz', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (229, 7319656437, 'rherean', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (230, 5911552584, 'Azahamandah', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (231, 6977096764, 'isaqq11', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (232, 5542361049, 'zekksparow', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (233, 8294177900, 'Hansstrong', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (234, 7782231634, '', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (235, 7103179153, 'gocode_id', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (236, 5913046687, 'Rockygerung122', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (237, 6276225881, 'deakjs', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (238, 6196784375, 'Syaa_store', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (239, 7784158377, 'kaiiiaa', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (240, 6361355342, 'florync3', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (241, 5316317443, 'HIPOCRITICAL', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (242, 8001494070, 'nndaaa123', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (243, 5523377887, 'Daren4492', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (244, 5798612399, 'Lmnthroe', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (245, 8473291435, 'bondjol_care', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (246, 5664711712, 'Mohammad Sholikhin', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (247, 5088838235, 'Samsulpersib', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (248, 6858267528, 'bluersfiee', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (249, 5860788355, 'eclairemy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (250, 6071439387, 'MaULzSTORE', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (251, 6634699146, 'clementinesbaru', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (252, 6259964934, 'Rayzell23', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (253, 6207127602, 'Niskay_store', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (254, 6621279407, 'Xvituz666', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (255, 6432383398, 'icecreemmm', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (256, 8290234728, 'interlakenf', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (257, 8138279196, 'morgannboyy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (258, 5867743936, 'AlfaRizi29', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (259, 7349565085, 'kirkog99', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (260, 7824538006, 'lawliet_0909', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (261, 6108495154, 'ninostrn', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (262, 6675089726, 'zekistore21', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (263, 6072904376, 'dimnans', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (264, 6506025791, 'premiumysy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (265, 5854017651, 'QuinYukie', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (266, 6742008418, 'Dikzz917', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (267, 7712834912, 'tuguarca', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (268, 5277617103, 'imengreal', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (269, 5015071347, 'robinnn8', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (270, 7258189949, 'pratiwii16', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (271, 7167770377, 'ranynur97', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (272, 7729174640, 'Adamsanout', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (273, 7432124467, 'sycrientdigital_bot', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (274, 6829175553, 'Dazelinos', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (275, 7324916833, 'vinstorre', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (276, 6341798611, 'sisecto', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (277, 7928412285, 'divandraa', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (278, 6160424551, 'Drosek', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (279, 8449846829, 'Sarnawi', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (280, 6268235380, 'nReiinn', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (281, 6324582689, 'Hyukasfaka', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (282, 7435241444, 'binsikboyzz', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (283, 6365622419, 'Hashkey1007', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (284, 7050383711, 'ndayra', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (285, 7929698593, 'najogix', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (286, 8074111220, 'RambolOffc', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (287, 6933824677, 'Firmxn_N4t0x', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (288, 7450277566, 'aditya_daryata', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (289, 6079446904, 'Ngaworciy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (290, 8088136691, 'Jeri', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (291, 8399594316, 'Ciputraa28', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (292, 8391692889, 'blankuname', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (293, 8174996958, 'Adullllah', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (294, 5204395667, 'grimmjowjeager', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (295, 7150052716, 'Fall', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (296, 5499696229, 'Dienthea', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (297, 7559830499, 'basakerr', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (298, 7649353668, 'Artgoldseds', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (299, 5472091804, 'goxshe', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (300, 7132630322, 'Mssspod', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (301, 7048006692, 'AlwiMewing', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (302, 6657268174, 'rianxhu', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (303, 7251635476, 'Zeiyki', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (304, 8515743494, 'Bomen99', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (305, 6963912563, 'aangkg', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (306, 6279121065, 'fhrlzy', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (307, 6846012376, 'YusufOfficial_id', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (308, 5173307688, 'youreiky', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (309, 8365244979, 'roosterfly', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (310, 6250133033, 'R', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (311, 6059775462, 'Ziwak56', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (312, 7717971834, 'h2flood', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (313, 8521075720, 'ganiguard999', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (314, 7031670553, 'fahrixdxd', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (315, 6219993459, 'zayn00713', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (316, 6858782883, 'secretpremium7', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (317, 8518345749, 'nstorexdc', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (318, 7855649153, 'cleivana69', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (319, 8422277840, 'arthurauv', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (320, 8328865082, 'veloxpay_top', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (321, 5572657542, 'mchmh1', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (322, 8211110114, 'karladip', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (323, 7874817909, 'windigitals_id', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (324, 5489652482, 'Si_Dompul', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (325, 5965689451, 'ownerhkstore1', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (326, 7959303329, 'Kocheeeeng', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (327, 7168635121, 'SaffiBailee', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (328, 6074463370, 'shuvohassan00', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (329, 8129195112, 'kwiddd', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (330, 8536849809, 'Selaaprillia', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (331, 8478729652, 'markxplorer9699', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (332, 6164692068, 'R4J1B_ID', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (333, 5867301097, 'nl0af', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (334, 5742642785, 'ragilq', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (335, 6472544292, 'juugostore', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (336, 6636273319, 'Yazz0712', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (337, 6934811639, 'xxxabaraa', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (338, 8064645192, 'jafvierpena', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (339, 6552920584, 'Mikoch_uu', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (340, 8576426980, 'Dennis0712', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (341, 5505115894, 'ietes', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (342, 7821918442, 'daffaheroikzre', 'user', '2026-01-23 03:11:20', '0.00', 0);
INSERT INTO `users` VALUES (343, 8191591312, 'Arip', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (344, 6798849736, 'charIesleklerc', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (345, 5506668960, 'noztech7', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (346, 5541516607, 'rickyeeez', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (347, 6852852045, 'pTyphoon', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (348, 5360966020, 'ouvertly', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (349, 6556525215, 'Farizzmee', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (350, 6179105341, 'bondjol_care2', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (351, 5509077569, 'ai7n4w7ocrde', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (352, 7546772599, 'maudisayang', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (353, 5179485652, 'Seriuskaan', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (354, 7421510499, 'pengenngec', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (355, 6870621970, 'si_unyiIl', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (356, 8284050954, 'ReyyPlus', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (357, 6758768314, 'aruuuygy', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (358, 5322523525, 'Isnaenifebrianti', 'user', '2026-01-23 03:11:21', '0.00', 0);
INSERT INTO `users` VALUES (365, 8154382949, 'Indramawan1', 'user', '2026-01-23 04:35:27', '0.00', 0);
INSERT INTO `users` VALUES (405, 6433792507, 'Steve22938', 'user', '2026-01-23 09:14:58', '0.00', 0);
INSERT INTO `users` VALUES (418, 1995415043, 'RudiiE199X', 'user', '2026-01-23 10:11:55', '0.00', 0);
INSERT INTO `users` VALUES (432, 7587303225, 'Novabot403', 'user', '2026-01-23 11:02:24', '0.00', 0);
INSERT INTO `users` VALUES (486, 5851934765, 'wibuvpn', 'user', '2026-01-23 15:42:15', '0.00', 0);
INSERT INTO `users` VALUES (529, 374913371, 'pile1103', 'user', '2026-01-24 04:18:32', '0.00', 0);
INSERT INTO `users` VALUES (532, 370878241, 'miminfunky', 'user', '2026-01-24 04:18:32', '0.00', 0);
INSERT INTO `users` VALUES (558, 1762606014, 'Denjaka10', 'user', '2026-01-24 15:15:39', '0.00', 0);
INSERT INTO `users` VALUES (596, 7446987101, '', 'user', '2026-01-26 03:15:35', '0.00', 0);

