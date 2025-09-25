-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 19, 2025 at 11:22 AM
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
-- Database: `bobsi_inventory_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `item_categories`
--

CREATE TABLE `item_categories` (
  `id` int(11) NOT NULL,
  `category_no` varchar(3) NOT NULL,
  `name` varchar(255) NOT NULL,
  `model` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `long_description` text DEFAULT NULL,
  `is_archived` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `item_categories`
--

INSERT INTO `item_categories` (`id`, `category_no`, `name`, `model`, `stock`, `short_description`, `long_description`, `is_archived`, `created_at`, `updated_at`) VALUES
(1, '001', 'Modem', 'EG8120L', 3, 'XPON ONU', '1GE + 1FE + 1 POTS SC UPC/APC Interface', 1, '2025-07-07 03:07:26', '2025-08-19 09:17:52'),
(2, '002', 'WiFi Router', 'MercuySYS MR20', 3, 'Dual Band', 'AC750 Dual Band Power 9V - 0.6A', 1, '2025-07-11 01:06:19', '2025-08-19 09:17:55'),
(3, '003', 'Fiber Case Protector', '', 0, '86mmx86mm', '', 1, '2025-07-11 01:11:47', '2025-08-07 02:12:26'),
(4, '004', 'Patch Cord', 'SC/UPC-SC/UPC', 0, 'Length: 3m', '', 1, '2025-07-11 05:25:04', '2025-08-19 08:07:46'),
(5, '005', 'Fiber Sleeves', 'L: 6m ID: 1.7mm', 1, '100 pcs', '', 1, '2025-07-14 02:04:24', '2025-08-19 09:17:58'),
(6, '006', 'LAN Cable', '', 8, 'Length: 1m', '', 1, '2025-08-05 22:00:59', '2025-08-19 09:18:00'),
(7, '007', 'Starlink Dish', 'UTA-212', 1, 'Starlink Gen 2', 'Standard Actuated', 1, '2025-08-06 01:04:57', '2025-08-19 09:18:03'),
(8, '008', 'Starlink Router', 'UTR-211', NULL, 'WiFi 5 Dualband', 'With Starlink Standard Actuated;\r\nCoverage up to 185m² (2000sqft);\r\nCompatible with up to 3 Starlink Mesh nodes', 1, '2025-08-06 02:32:37', '2025-08-19 09:18:06');

-- --------------------------------------------------------

--
-- Table structure for table `item_details`
--

CREATE TABLE `item_details` (
  `id` int(11) NOT NULL,
  `stock_management_process` enum('Replenishment','Warehouse','Defective','Pullout') NOT NULL,
  `purchase_date` varchar(6) NOT NULL,
  `category_id` int(11) NOT NULL,
  `duplicate_counter` varchar(2) NOT NULL DEFAULT '01',
  `item_code` varchar(50) NOT NULL,
  `serial_number` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `mac_address` varchar(255) DEFAULT NULL,
  `product_id` varchar(255) DEFAULT NULL,
  `tf` varchar(255) DEFAULT NULL,
  `job_order_no` varchar(255) DEFAULT NULL,
  `client` varchar(255) DEFAULT NULL,
  `item_status` enum('in','out','for delivery') NOT NULL,
  `is_archived` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `item_categories`
--
ALTER TABLE `item_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_no` (`category_no`);

--
-- Indexes for table `item_details`
--
ALTER TABLE `item_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_code` (`item_code`),
  ADD KEY `idx_item_details_category_id` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `item_categories`
--
ALTER TABLE `item_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `item_details`
--
ALTER TABLE `item_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `item_details`
--
ALTER TABLE `item_details`
  ADD CONSTRAINT `item_details_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `item_categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
