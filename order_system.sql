-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 11:26 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `order_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `phone`, `address`, `password_hash`, `created_at`) VALUES
(1, 'Jackie M', 'jackie@gmail.com', '0772266283', 'Kanyanya', '$2y$12$fi6jASmMNe.Rh4oHRMdyl.E3p/l8BgTEq7fSWXoVbXz8V4jxv799S', '2026-11-19 09:39:29'),
(2, 'pierre', 'pierre@gmail.com', '0776403902', 'Mutungo', '$2y$12$0q.FALrm4hivlfRYrRU4k.N2Lss4.CsmpiJtUbjUPmv2JqubpFGUm', '2026-11-20 08:27:10');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `category` enum('Food','Drinks','Desserts') NOT NULL DEFAULT 'Food',
  `price` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `available` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `restaurant_id`, `name`, `category`, `price`, `image`, `available`) VALUES
(1, 1, 'Crispy chicken drumstick and regular chips 4 pieces', 'Food', 22000, '535f5b303854eca8.jpg', 1),
(2, 1, 'Crispy chicken drumstick and regular chips 2 pieces', 'Food', 16000, 'bfefb402fa9d0a48.jpg', 1),
(3, 1, 'Crispy chicken drumstick and regular chips 1 piece', 'Food', 10000, 'f3d1ea977aee48e6.jpg', 1),
(4, 1, 'Chicken nuggets, chips and a sauce', 'Food', 20000, 'd75c469179a29c4c.jpg', 1),
(5, 1, 'Burger and fries', 'Food', 12000, 'a25d5490ccb22605.webp', 1),
(6, 1, 'Crispy wings 6', 'Food', 14000, 'f4bed574733f74fc.jpg', 1),
(7, 1, 'Rolex', 'Food', 8000, '7713356bad68b2dc.jpg', 1),
(8, 1, 'Pepperoni pizza', 'Food', 35000, '709dc4dfbc3e4d6e.jpg', 1),
(9, 1, 'Margerita pizza', 'Food', 34000, '2d6b36752c4149f9.jpg', 1),
(10, 1, 'Soda', 'Drinks', 1000, '49f8ddd9d1656c90.jpg', 1),
(11, 1, 'Smoothie', 'Drinks', 10000, 'b920868d3c3573b3.jpg', 1),
(12, 2, 'All food beef', 'Food', 6000, 'cb0aea0b597eff89.jpg', 1),
(13, 2, 'All food chicken', 'Food', 8000, 'cb8dac534e0de966.jpg', 1),
(14, 2, 'All food fish', 'Food', 7000, 'c094b5107b6ba3af.jpg', 1),
(15, 2, 'All food g-nuts', 'Food', 4500, 'cd2ed4d258ef9173.jpg', 1),
(16, 2, 'Chappati and gravy', 'Food', 3000, 'b97f2ee1c0067e82.jpg', 1),
(17, 2, 'Beef katogo', 'Food', 5000, '28eb6f8ea67eebef.jpg', 1),
(18, 2, 'Beans kikomando', 'Food', 3000, 'a9dd012341cb764e.jpg', 1),
(19, 2, 'Soda', 'Drinks', 1000, '245b615f00551da9.jpg', 1),
(20, 2, 'Water', 'Drinks', 500, '5c3c7ecf4679a7d9.jpg', 1),
(21, 3, 'All food chicken', 'Food', 10000, '54099748fdec2d60.jpg', 1),
(22, 3, 'Chicken luwombo', 'Food', 25000, 'e4e2a2f0a1279a2a.jpg', 1),
(23, 3, 'All food beef', 'Food', 8000, 'ff3f5f81b6e0a18b.jpg', 1),
(24, 3, 'All food fish', 'Food', 7000, 'f098b89c3e4bd087.jpg', 1),
(25, 3, 'Lusaniya', 'Food', 40000, '9238a6bf3314ba54.jpg', 1),
(26, 3, 'All food g-nuts', 'Food', 5000, '2dc0b6344ac580eb.jpg', 1),
(27, 3, 'All local food', 'Food', 4000, 'a08be4bc7ab6b9b3.jpg', 1),
(28, 3, 'Kalo and ghee', 'Food', 8000, '292124444fa638d2.jpg', 1),
(29, 3, 'Milk tea', 'Drinks', 3000, 'd40a2da1257b7059.jpg', 1),
(30, 3, 'African tea', 'Drinks', 2000, '27c814442f6b8937.jpg', 1),
(31, 4, 'Pork ribs', 'Food', 20000, '0f1f67f01f91f8f2.jpg', 1),
(32, 4, 'Fried pork(kikalayi)', 'Food', 24000, '97ddcbb018ca6353.jpg', 1),
(33, 4, 'Lusaniya', 'Food', 40000, 'b62a1ff319580ca0.jpg', 1),
(34, 4, 'Roasted pork (muchomo)', 'Food', 5000, '11b6096d6270e830.jpg', 1),
(35, 4, 'Plantain', 'Food', 6000, 'cd442b7ced67f146.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `token` int(11) NOT NULL,
  `order_type` enum('dine_in','take_away','delivery') NOT NULL,
  `status` enum('pending','preparing','ready','collected','out_for_delivery','delivered') NOT NULL DEFAULT 'pending',
  `total` int(11) NOT NULL,
  `delivery_fee` int(11) NOT NULL DEFAULT 0,
  `delivery_address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `payment_method` enum('cash','mtn_momo','airtel_money','card') NOT NULL DEFAULT 'cash',
  `payment_status` enum('unpaid','paid') NOT NULL DEFAULT 'unpaid',
  `payment_ref` varchar(20) DEFAULT NULL,
  `called_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `restaurant_id`, `customer_id`, `token`, `order_type`, `status`, `total`, `delivery_fee`, `delivery_address`, `phone`, `payment_method`, `payment_status`, `payment_ref`, `called_at`, `created_at`) VALUES
(1, 3, NULL, 1, 'take_away', 'collected', 12000, 0, NULL, NULL, 'cash', 'unpaid', NULL, '2026-11-19 09:36:28', '2026-11-19 09:35:43'),
(2, 1, 1, 1, 'delivery', 'pending', 35000, 3000, 'Kanyanya', '0772266283', 'mtn_momo', 'paid', '43D6DA9A31', NULL, '2026-11-19 09:40:31'),
(3, 1, 2, 1, 'delivery', 'delivered', 45000, 3000, 'Mutungo', '0776403902', 'mtn_momo', 'paid', '13F4DBC7CB', '2026-11-20 08:30:11', '2026-11-20 08:27:38'),
(4, 2, NULL, 1, 'dine_in', 'pending', 7500, 0, NULL, NULL, 'cash', 'unpaid', NULL, NULL, '2026-11-20 08:33:37'),
(5, 1, 2, 1, 'delivery', 'pending', 45000, 3000, 'Mutungo', '0776403902', 'mtn_momo', 'paid', '06E731A617', NULL, '2026-11-22 08:54:23'),
(6, 2, NULL, 1, 'dine_in', 'collected', 9000, 0, NULL, NULL, 'cash', 'unpaid', NULL, '2026-11-27 22:09:48', '2026-11-27 22:08:36');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `name` varchar(120) NOT NULL,
  `price` int(11) NOT NULL,
  `qty` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `item_id`, `name`, `price`, `qty`) VALUES
(1, 1, 21, 'All food chicken', 10000, 1),
(2, 1, 30, 'African tea', 2000, 1),
(3, 2, 1, 'Crispy chicken drumstick and regular chips 4 pieces', 22000, 1),
(4, 2, 11, 'Smoothie', 10000, 1),
(5, 3, 4, 'Chicken nuggets, chips and a sauce', 20000, 1),
(6, 3, 5, 'Burger and fries', 12000, 1),
(7, 3, 11, 'Smoothie', 10000, 1),
(8, 4, 14, 'All food fish', 7000, 1),
(9, 4, 20, 'Water', 500, 1),
(10, 5, 4, 'Chicken nuggets, chips and a sauce', 20000, 1),
(11, 5, 5, 'Burger and fries', 12000, 1),
(12, 5, 11, 'Smoothie', 10000, 1),
(13, 6, 13, 'All food chicken', 8000, 1),
(14, 6, 19, 'Soda', 1000, 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `account` enum('user','customer') NOT NULL,
  `account_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `account`, `account_id`, `token_hash`, `expires_at`) VALUES
(1, 'user', 1, '092a39c95f52714377213de9e78bcea7653e48cfe2b8d29504088b6bca388c85', '2026-11-22 12:12:11');

-- --------------------------------------------------------

--
-- Table structure for table `restaurants`
--

CREATE TABLE `restaurants` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `location` varchar(160) DEFAULT NULL,
  `delivery_fee` int(11) NOT NULL DEFAULT 3000,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `restaurants`
--

INSERT INTO `restaurants` (`id`, `name`, `location`, `delivery_fee`, `created_at`) VALUES
(1, 'MR. HUNGRY FRIED CHICKEN', 'Old portbell road, Akamwesi complex', 3000, '2026-11-19 08:58:39'),
(2, 'JOJO\'s FOODIES', 'Kataza', 3000, '2026-11-19 09:10:00'),
(3, 'AFRICAN HOTPOT', 'Katazamiti Lane, Bugolobi', 3000, '2026-11-19 09:24:13'),
(4, 'ZIZA\'s RESTAURANT AND PORK JOINT', 'Mutungo', 3000, '2026-11-22 08:29:24');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('owner','waiter') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `restaurant_id`, `name`, `email`, `password_hash`, `role`) VALUES
(1, 1, 'Jacob', 'cobzja548@gmail.com', '$2y$12$e7xJEsD11yNKG/idXfoYjekEUoaaV5KRf7rbwLIu8BpGqASCCZ/zW', 'owner'),
(2, 1, 'Annest', 'annest@gmail.com', '$2y$12$RoiIYDko6ErOHFU6t0j.QuqM2Bsvt0GYii88pBMWpa.KGb5KUKLnq', 'waiter'),
(3, 2, 'Angel', 'angel@gmail.com', '$2y$12$aiF64u.eZjdFBD.dYYZPwuvyBVZ4CzsyWAedKzaDf1k5LF5gRC0i2', 'owner'),
(4, 2, 'Clinton', 'clinton@gmail.com', '$2y$12$vA3T25m/6JkV.ot2IrR7IeIp4wiHMLNxgvHJf85Esu.TiXOaNnSha', 'waiter'),
(5, 3, 'Devis', 'devis@gmail.com', '$2y$12$aqrGYfBVc6ytFlfwuiRc8uu4n.tmK5d4qY0qHagqyxvOm/TOAfjjO', 'owner'),
(6, 3, 'Sherfrah', 'sherfrah@gmail.com', '$2y$12$l2Jsz5wB/b5yZ7fOqi616.eLAIIk5jcN9.fTGPHfnqEdrIAPYPN.S', 'waiter'),
(7, 4, 'Alvin', 'alvin@gmail.com', '$2y$12$uK00ZO7buLLFs6gezB6EzuRsO27wLt9ZZnOQf6VypJ7nxeYieoJy.', 'owner'),
(8, 4, 'joan', 'joan@gmail.com', '$2y$12$wLvl70OqpaOOPWCfmkdB/OKZBGftIHZh6GFlU6QWhY8iFiZyBujya', 'waiter');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`,`created_at`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `token_hash` (`token_hash`),
  ADD KEY `account` (`account`,`account_id`);

--
-- Indexes for table `restaurants`
--
ALTER TABLE `restaurants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `restaurants`
--
ALTER TABLE `restaurants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
