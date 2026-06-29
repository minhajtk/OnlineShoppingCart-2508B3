-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 18, 2026 at 02:17 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `online_shopping_cart`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '2026-06-15 10:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `added_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `phone`, `address`, `password`, `created_at`) VALUES
(1, 'Alice Customer', 'alice@example.com', '1234567890', '123 Main St, City', '$2y$10$8EanZzCTAN8V35MLKSWaxevqJlMrCGN0oz7FS5iA0yb9UR/8GMJnG', '2026-06-15 10:14:03'),
(2, 'saim', 'saim@gmail.com', '33123123123', 'asdasd', '$2y$10$aXfgIrJwSqgJ9w/o8di1yuXa95x0a9i1BltEssN5ztjzZRd/k6EdG', '2026-06-17 15:02:37');

-- --------------------------------------------------------

--
-- Table structure for table `delivery`
--

CREATE TABLE `delivery` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `dispatch_date` datetime DEFAULT NULL,
  `delivery_date` datetime DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('Not Dispatched','Dispatched','Out for Delivery','Delivered','Failed Delivery') DEFAULT 'Not Dispatched',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `delivery`
--

INSERT INTO `delivery` (`id`, `order_id`, `employee_id`, `dispatch_date`, `delivery_date`, `notes`, `status`, `created_at`) VALUES
(1, 1, NULL, '2026-06-16 09:38:00', '2026-06-17 09:38:00', 'good work', 'Delivered', '2026-06-15 10:17:15'),
(2, 2, NULL, NULL, NULL, NULL, 'Not Dispatched', '2026-06-15 10:57:33'),
(3, 3, NULL, NULL, NULL, NULL, 'Not Dispatched', '2026-06-17 16:12:32'),
(5, 5, NULL, '2026-06-17 16:35:00', '2026-06-19 16:35:00', 'Found it and delivered it on Time', 'Delivered', '2026-06-17 16:29:23'),
(6, 6, NULL, NULL, NULL, NULL, 'Not Dispatched', '2026-06-18 17:05:03');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `emp_code` varchar(10) NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `message` text NOT NULL,
  `rating` tinyint(1) DEFAULT NULL CHECK (`rating` between 1 and 5),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_number` varchar(16) NOT NULL COMMENT '1-delivery + 7-product_id + 8-random',
  `customer_id` int(11) NOT NULL,
  `payment_type` enum('Credit Card','Cheque','VPP') NOT NULL,
  `delivery_type` tinyint(1) NOT NULL COMMENT '1=Standard 2=Express 3=Self-Pickup',
  `status` enum('Pending','Processing','Dispatched','Delivered','Cancelled','Returned','Replaced','Failed Delivery') DEFAULT 'Pending',
  `total_price` decimal(10,2) NOT NULL,
  `shipping_address` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `customer_id`, `payment_type`, `delivery_type`, `status`, `total_price`, `shipping_address`, `created_at`) VALUES
(1, '1000000168788651', 1, 'VPP', 1, 'Delivered', 2400.00, '123 Main St, City', '2026-06-15 10:17:15'),
(2, '1000000119825127', 1, 'Cheque', 1, 'Processing', 1200.00, '123 Main St, City123 Test Street, Happy Valley', '2026-06-15 10:57:33'),
(3, '1000000190122629', 2, 'Credit Card', 1, 'Processing', 225.00, 'asdasd', '2026-06-17 16:12:32'),
(5, '2000000215881233', 2, 'VPP', 2, 'Delivered', 240.00, 'asdasd', '2026-06-17 16:29:23'),
(6, '2000000119163638', 2, 'VPP', 2, 'Processing', 950.00, 'asdasd', '2026-06-18 17:05:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(1, 1, 1, 2, 1200.00),
(2, 2, 1, 1, 1200.00),
(3, 3, 3, 3, 75.00),
(4, 5, 4, 2, 120.00),
(5, 6, 11, 1, 950.00);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('Pending','Cleared','Failed') DEFAULT 'Cleared',
  `method` enum('Credit Card','Cheque','VPP') NOT NULL,
  `cleared_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `payment_details` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `amount`, `status`, `method`, `cleared_at`, `created_at`, `payment_details`) VALUES
(1, 1, 2400.00, 'Cleared', 'VPP', '2026-06-17 09:39:12', '2026-06-15 10:17:15', NULL),
(2, 2, 1200.00, 'Cleared', 'Cheque', '2026-06-18 17:08:04', '2026-06-15 10:57:33', NULL),
(3, 3, 225.00, 'Cleared', 'Credit Card', '2026-06-18 17:08:02', '2026-06-17 16:12:32', NULL),
(5, 5, 240.00, 'Cleared', 'VPP', '2026-06-17 16:40:11', '2026-06-17 16:29:23', 'VPP (Collect on Delivery)'),
(6, 6, 950.00, 'Cleared', 'VPP', '2026-06-18 17:05:03', '2026-06-18 17:05:03', 'VPP (Collect on Delivery)');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `product_id` varchar(7) NOT NULL COMMENT '2-digit category code + 5-digit number',
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `category` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT 'default.jpg',
  `stock` int(11) NOT NULL DEFAULT 0,
  `warranty` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_id`, `name`, `description`, `price`, `category`, `image`, `stock`, `warranty`, `created_at`) VALUES
(1, 'GA00001', 'Crystal Gift Box', 'Elegant crystal gift box with gold accents', 1200.00, 'Gift Articles', 'ga00001_1781782713.jpg', 47, NULL, '2026-06-15 10:09:47'),
(2, 'GA00002', 'Luxury Hamper Set', 'Premium hamper with assorted goodies', 2500.00, 'Gift Articles', 'ga00002_1781782902.jpg', 30, NULL, '2026-06-15 10:09:47'),
(3, 'GC00001', 'Birthday Greeting', 'Beautiful hand-crafted birthday greeting card', 75.00, 'Greeting Cards', 'gc00001_1781782963.webp', 197, NULL, '2026-06-15 10:09:47'),
(4, 'GC00002', 'Wedding Wishes Card', 'Elegant wedding wishes greeting card', 120.00, 'Greeting Cards', 'gc00002_1781783004.avif', 148, NULL, '2026-06-15 10:09:47'),
(5, 'DL00001', 'Cute Teddy Bear', 'Super soft 12-inch teddy bear, huggable & adorable', 550.00, 'Dolls', 'dl00001_1781783054.jpg', 80, NULL, '2026-06-15 10:09:47'),
(6, 'DL00002', 'Barbie Fashion Doll', 'Stylish fashion doll with accessories set', 850.00, 'Dolls', 'dl00002_1781783098.webp', 60, NULL, '2026-06-15 10:09:47'),
(7, 'FL00001', 'Document Folder A4', 'Premium leather-look A4 document folder', 350.00, 'Files', 'fl00001_1781783143.jpg', 120, '1 year', '2026-06-15 10:09:47'),
(8, 'FL00002', 'Spiral Notebook Set', 'Set of 3 spiral notebooks, 200 pages each', 290.00, 'Files', 'fl00002_1781783273.webp', 100, NULL, '2026-06-15 10:09:47'),
(9, 'HB00001', 'Leather Tote Bag', 'Genuine leather tote bag with zip closure', 3200.00, 'Hand Bags', 'hb00001_1781783381.webp', 40, '2 years', '2026-06-15 10:09:47'),
(10, 'HB00002', 'Canvas Shoulder Bag', 'Stylish canvas shoulder bag, multiple compartments', 1800.00, 'Hand Bags', 'hb00002_1781783466.jpg', 55, '1 year', '2026-06-15 10:09:47'),
(11, 'WL00001', 'Slim Leather Wallet', 'Slim genuine leather wallet, RFID protected', 950.00, 'Wallets', 'wl00001_1781783562.jpg', 69, '1 year', '2026-06-15 10:09:47'),
(12, 'WL00002', 'Ladies Purse', 'Elegant ladies purse with card slots', 750.00, 'Wallets', 'wl00002_1781783599.jpg', 90, NULL, '2026-06-15 10:09:47'),
(13, 'BP00001', 'Lipstick Collection', 'Set of 6 premium matte lipsticks', 1100.00, 'Beauty Products', 'bp00001_1781784025.jpeg', 60, NULL, '2026-06-15 10:09:47'),
(14, 'BP00002', 'Skin Care Gift Set', 'Complete skin care gift set with moisturiser & serum', 2200.00, 'Beauty Products', 'bp00002_1781784059.jpg', 45, NULL, '2026-06-15 10:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `returns`
--

CREATE TABLE `returns` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `type` enum('Return','Replacement') NOT NULL,
  `reason` text NOT NULL,
  `status` enum('Requested','Approved','Rejected','Completed') DEFAULT 'Requested',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `returns`
--

INSERT INTO `returns` (`id`, `order_id`, `customer_id`, `type`, `reason`, `status`, `created_at`) VALUES
(1, 5, 2, 'Return', 'i just dont Like it', 'Completed', '2026-06-17 16:36:36');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cart` (`customer_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `delivery`
--
ALTER TABLE `delivery`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `emp_code` (`emp_code`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_id` (`product_id`);

--
-- Indexes for table `returns`
--
ALTER TABLE `returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `delivery`
--
ALTER TABLE `delivery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `returns`
--
ALTER TABLE `returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery`
--
ALTER TABLE `delivery`
  ADD CONSTRAINT `delivery_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `returns`
--
ALTER TABLE `returns`
  ADD CONSTRAINT `returns_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `returns_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
