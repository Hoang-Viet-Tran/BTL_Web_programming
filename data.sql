-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 14, 2026 at 05:26 PM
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
-- Database: `assignment_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Khô Cá', 'Các loại khô cá biển, cá đồng phơi khô tự nhiên.', '2026-05-14 21:16:01'),
(2, 'Khô Mực', 'Mực khô, mực một nắng chất lượng cao.', '2026-05-14 21:16:01'),
(3, 'Khô Thịt', 'Khô bò, khô gà lá chanh, khô heo cháy tỏi.', '2026-05-14 21:16:01'),
(4, 'Khô Hải Sản', 'Tôm khô, mực khô và các loại hải sản đặc sản.', '2026-05-14 21:16:01'),
(5, 'Combo Quà Tặng', 'Các gói sản phẩm kết hợp, thích hợp làm quà biếu.', '2026-05-14 21:16:01');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `content` text NOT NULL,
  `rating` int(11) DEFAULT 5,
  `status` enum('pending','approved','hidden') DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `user_id`, `product_id`, `content`, `rating`, `status`, `created_at`) VALUES
(1, 2, 5, 'ngon', 5, 'approved', '2026-05-14 22:10:36'),
(2, 2, 4, 'thịt quá khô', 4, 'approved', '2026-05-14 22:11:13');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('unread','read','replied') DEFAULT 'unread',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `message`, `status`, `created_at`) VALUES
(1, 'Nguyen A', 'a@gmailcom', 'test', 'unread', '2026-05-14 21:34:16');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int(11) NOT NULL,
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `created_at`) VALUES
(1, 'Sản phẩm có đảm bảo vệ sinh không?', 'Tất cả sản phẩm của chúng tôi đều được kiểm định an toàn thực phẩm, không sử dụng chất bảo quản độc hại.', '2026-05-14 21:16:02'),
(2, 'Giao hàng mất bao lâu?', 'Thời gian giao hàng nội thành HCM là 24h, các tỉnh khác từ 2-3 ngày làm việc.', '2026-05-14 21:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) DEFAULT 'placeholder.jpg',
  `author_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `content`, `image`, `author_id`, `created_at`) VALUES
(1, 'Cách chọn mực khô ngon', 'Cách chọn mực khô ngon, chất lượng và không bị tẩm hóa chất\r\n1. Quan sát màu sắc của mực\r\n\r\nMực khô ngon thường có:\r\n\r\nMàu hồng nhạt tự nhiên\r\nPhần lưng hơi sẫm màu\r\nPhần bụng trắng sáng\r\n\r\nNếu mực quá trắng hoặc bóng bất thường thì có thể đã bị xử lý hóa chất.\r\n\r\n2. Kiểm tra lớp phấn trên thân mực\r\n\r\nMực ngon thường có lớp phấn trắng phủ nhẹ bên ngoài. Đây là lớp muối tự nhiên hình thành trong quá trình phơi nắng.\r\n\r\nMực có lớp phấn đều thường:\r\n\r\nThịt săn chắc\r\nNgọt hơn\r\nBảo quản lâu hơn\r\n3. Chọn mực có thân dày và chắc\r\n\r\nNên ưu tiên:\r\n\r\nMực thân dày\r\nThịt chắc tay\r\nĐầu dính chặt vào thân\r\n\r\nMực mỏng thường ít thịt và khi nướng dễ bị dai.\r\n\r\n4. Ngửi mùi để kiểm tra độ tươi\r\n\r\nMực khô ngon sẽ có:\r\n\r\nMùi thơm nhẹ đặc trưng của hải sản\r\nKhông có mùi hôi hoặc mùi hóa chất\r\n\r\nNếu mực có mùi khai mạnh hoặc mùi lạ thì không nên mua.\r\n\r\n5. Dùng tay kiểm tra độ khô\r\n\r\nKhi cầm lên:\r\n\r\nMực ngon sẽ khô ráo vừa phải\r\nCó độ dẻo nhẹ\r\nKhông quá cứng hoặc quá ẩm\r\n\r\nMực quá ẩm dễ bị mốc trong quá trình bảo quản.\r\n\r\n6. Ưu tiên mực phơi nắng tự nhiên\r\n\r\nMực phơi nắng tự nhiên thường:\r\n\r\nThơm hơn\r\nThịt ngọt hơn\r\nGiữ được hương vị đặc trưng\r\n\r\nĐây là loại được nhiều người tiêu dùng lựa chọn.\r\n\r\n7. Cách bảo quản mực khô\r\n\r\nSau khi mua về nên:\r\n\r\nCho vào túi kín\r\nBảo quản ngăn mát hoặc ngăn đông\r\n\r\nĐiều này giúp mực giữ được chất lượng và tránh bị ẩm mốc.', 'news_1778768372.png', NULL, '2026-05-14 21:16:02'),
(2, 'Bí quyết làm khô cá lóc tại nhà', 'Bí quyết làm khô cá lóc tại nhà chuẩn vị miền Tây\r\n\r\nKhô cá lóc từ lâu đã trở thành một trong những món đặc sản quen thuộc của miền Tây Nam Bộ nhờ hương vị đậm đà, dễ bảo quản và chế biến được nhiều món ăn hấp dẫn. Hiện nay, nhiều gia đình lựa chọn tự làm khô cá lóc tại nhà để đảm bảo chất lượng và phù hợp khẩu vị.\r\n\r\n1. Chọn cá tươi – yếu tố quan trọng nhất\r\n\r\nTheo kinh nghiệm của nhiều hộ làm khô lâu năm, cá lóc ngon nên có trọng lượng từ 500g đến 1kg. Cá phải còn tươi, thịt săn chắc và không có mùi lạ. Sau khi làm sạch, cá thường được xẻ dọc theo sống lưng rồi ép dẹp để dễ thấm gia vị và phơi nhanh khô hơn.\r\n\r\n2. Công thức ướp tạo nên hương vị đặc trưng\r\n\r\nMột mẻ khô cá lóc ngon thường được ướp với:\r\n\r\nNước mắm\r\nMuối\r\nĐường\r\nTiêu\r\nTỏi\r\nỚt\r\n\r\nTỉ lệ gia vị cần vừa phải để tránh cá bị quá mặn sau khi phơi. Nhiều người còn cho biết nên ướp cá qua đêm trong ngăn mát tủ lạnh để gia vị thấm đều vào thịt cá.\r\n\r\n3. Phơi đúng cách giúp cá đẹp màu\r\n\r\nKhô cá lóc ngon thường được phơi khoảng 2–3 nắng. Người làm cần trở đều hai mặt cá và che lưới tránh ruồi bụi. Nếu nắng quá gắt, cá dễ bị khô cứng và mất màu đẹp tự nhiên.\r\n\r\nNhiều gia đình hiện nay còn sử dụng máy sấy thực phẩm để đảm bảo vệ sinh trong mùa mưa.\r\n\r\n4. Thành phẩm đạt chuẩn\r\n\r\nKhô cá lóc ngon có màu vàng nâu tự nhiên, thịt dẻo, thơm và không quá cứng. Khi nướng trên than hồng hoặc chiên vàng, cá có mùi thơm đặc trưng, thường được ăn kèm cơm nóng, xoài xanh hoặc nước mắm me.\r\n\r\n5. Món ăn dân dã ngày càng được ưa chuộng\r\n\r\nKhông chỉ phổ biến ở miền Tây, khô cá lóc hiện được nhiều người thành phố yêu thích nhờ hương vị đậm đà và tiện lợi. Đây cũng là món quà quê được nhiều du khách lựa chọn khi ghé thăm các tỉnh Đồng bằng sông Cửu Long.', 'news_1778768357.png', NULL, '2026-05-14 21:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT 'cod',
  `shipping_name` varchar(255) DEFAULT NULL,
  `shipping_phone` varchar(20) DEFAULT NULL,
  `shipping_address` text DEFAULT NULL,
  `status` enum('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total_amount`, `payment_method`, `shipping_name`, `shipping_phone`, `shipping_address`, `status`, `created_at`) VALUES
(1, 2, 600000.00, 'cod', 'thong', '1', '1', 'delivered', '2026-05-14 21:17:20'),
(2, 3, 830000.00, 'cod', 'hoàng', '2', '2', 'delivered', '2026-05-14 21:18:08');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 5, 1, 450000.00),
(2, 1, 4, 1, 150000.00),
(3, 2, 9, 1, 350000.00),
(4, 2, 10, 1, 480000.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT 'placeholder.jpg',
  `stock` int(11) DEFAULT 0,
  `is_featured` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `image`, `stock`, `is_featured`, `created_at`) VALUES
(1, 1, 'Khô Cá Lóc Đồng', 'Khô cá lóc đồng chính gốc miền Tây, thịt thơm ngọt, dai ngon tự nhiên.', 250000.00, 'khô cá lóc.png', 0, 1, '2026-05-14 21:16:02'),
(2, 1, 'Khô Cá Đuối', 'Khô cá đuối đen thơm nồng, thích hợp nướng chấm mắm me.', 280000.00, 'khô cá đuối.png', 0, 0, '2026-05-14 21:16:02'),
(3, 2, 'Mực Khô Loại 1', 'Mực khô Phan Thiết size lớn, thịt dày, ngọt lịm, nướng lên cực thơm.', 850000.00, 'khô mực.png', 0, 1, '2026-05-14 21:16:02'),
(4, 3, 'Khô Gà Lá Chanh', 'Khô gà xé cay giòn rụm, thơm nồng mùi lá chanh tươi.', 150000.00, 'khô gà.png', 0, 1, '2026-05-14 21:16:02'),
(5, 3, 'Khô Bò Sợi', 'Khô bò sợi cao cấp, tẩm ướp gia vị đậm đà, cay cay ngọt ngọt.', 450000.00, 'khô bò.png', 0, 0, '2026-05-14 21:16:02'),
(6, 4, 'Tôm Khô Đất', 'Tôm khô đất Cà Mau chính gốc, màu đỏ tự nhiên, vị ngọt thanh.', 650000.00, 'tôm khô.png', 0, 1, '2026-05-14 21:16:02'),
(7, 5, 'Combo Tiết Kiệm', 'Sự kết hợp hoàn hảo của các loại khô bán chạy nhất, tiết kiệm hơn khi mua lẻ.', 1200000.00, 'combo.png', 0, 1, '2026-05-14 21:16:02'),
(8, 1, 'Khô Cá Sặc', 'Khô cá sặc rằn (sặc bổi) béo ngậy, thịt thơm, đặc sản nổi tiếng miền Tây.', 220000.00, 'khô cá sặc.png', 0, 0, '2026-05-14 21:16:02'),
(9, 1, 'Khô Cá Chạch', 'Khô cá chạch đồng, món ăn dân dã nhưng cực kỳ đưa cơm, giàu dinh dưỡng.', 350000.00, 'khô cá chạch.png', 0, 0, '2026-05-14 21:16:02'),
(10, 1, 'Khô Cá Dứa', 'Khô cá dứa 1 nắng cao cấp, thịt trắng, vị béo bùi đặc trưng.', 480000.00, 'khô cá dứa.png', 0, 0, '2026-05-14 21:16:02'),
(11, 1, 'Khô Cá Lưỡi Trâu', 'Khô cá lưỡi trâu tẩm vị, giòn ngon, thích hợp làm món nhắm hoặc ăn với cơm.', 190000.00, 'khô cá lưỡi trâu.png', 0, 0, '2026-05-14 21:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `key` varchar(100) DEFAULT NULL,
  `value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`) VALUES
(1, 'site_name', 'Khô Đặc Sản - Tinh Hoa Đồ Khô'),
(2, 'phone', '0988 123 456'),
(3, 'address', '123 Đường ABC, Quận 1, TP. HCM'),
(4, 'homepage_content', 'Chúng tôi cung cấp các loại khô đặc sản chất lượng nhất từ khắp mọi miền đất nước.'),
(5, 'about_us', 'Với hơn 10 năm kinh nghiệm, chúng tôi tự hào mang đến những sản phẩm khô sạch, an toàn và đậm đà hương vị truyền thống.'),
(6, 'about_page_full', 'Hành trình của chúng tôi bắt đầu từ niềm đam mê với ẩm thực vùng miền. Khô Đặc Sản cam kết mang đến những sản phẩm được tuyển chọn kỹ lưỡng, phơi khô tự nhiên và bảo quản đúng tiêu chuẩn vệ sinh an toàn thực phẩm.'),
(9, 'email', 'b.@gmail.com'),
(11, 'logo', 'logo_1778769595.png');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT 'default_avatar.png',
  `role` enum('admin','user') DEFAULT 'user',
  `status` enum('active','locked') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `avatar`, `role`, `status`, `created_at`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 'System Administrator', NULL, NULL, 'default_avatar.png', 'admin', 'active', '2026-05-14 21:16:01'),
(2, 'thong', 'e10adc3949ba59abbe56e057f20f883e', 'thong', 'thong@gmail.com', NULL, 'default_avatar.png', 'user', 'active', '2026-05-14 21:16:44'),
(3, 'hoang', 'e10adc3949ba59abbe56e057f20f883e', 'hoàng', 'hoang@gmai.com', NULL, 'default_avatar.png', 'user', 'active', '2026-05-14 21:17:42');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key` (`key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `news`
--
ALTER TABLE `news`
  ADD CONSTRAINT `news_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
