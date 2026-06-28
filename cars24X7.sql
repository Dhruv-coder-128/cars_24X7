-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 08, 2026 at 07:53 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cars24`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123'),
(2, 'dhruv', 'dhruv123');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `id` int(3) NOT NULL,
  `nm` varchar(100) NOT NULL,
  `cno` varchar(100) NOT NULL,
  `car_id` int(11) NOT NULL,
  `car_name` varchar(100) NOT NULL,
  `price_day` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `days` int(2) NOT NULL,
  `final-price` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`id`, `nm`, `cno`, `car_id`, `car_name`, `price_day`, `start_date`, `days`, `final-price`) VALUES
(10, 'divyang', '1102024611', 1, 'mg hector', 2499, '2026-02-17', 10, 24990),
(11, 'dhruv', '9099973740', 1, 'mg hector', 2499, '2026-02-24', 4, 9996),
(12, 'dhruv', '6767676767', 1, 'mg hector', 2499, '2026-02-24', 4, 9996),
(13, 'Rutvi Shah', '8866039007', 1, 'mg hector', 2499, '2026-02-17', 3, 7497);

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(3) NOT NULL,
  `car_name` varchar(100) NOT NULL,
  `price_day` int(11) NOT NULL,
  `model` varchar(100) NOT NULL,
  `power` varchar(50) NOT NULL,
  `gear` varchar(50) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `car_name`, `price_day`, `model`, `power`, `gear`, `image`) VALUES
(1, 'mg hector', 2499, '', '', '', ''),
(2, 'ford endeavour', 4499, '', '', '', ''),
(3, 'honda civic', 2499, '', '', '', ''),
(4, 'jeep compass', 3599, '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `cno` varchar(20) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_us`
--

INSERT INTO `contact_us` (`id`, `name`, `cno`, `message`) VALUES
(1, 'Shah Dhruv', '1234567890', 'this is for testing'),
(2, 'Sujal', '9879253857', 'i am sujal i want to drive swift\r\n'),
(3, 'bacho', '9054541906', 'i am karan i want to drive toyota innova crista pls contact back'),
(5, 'dhruv', '8866039007', 'hello');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `cno` varchar(100) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `rating` varchar(100) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `cno`, `brand`, `model`, `rating`, `message`) VALUES
(1, 'dhruv', 'dushah2007@gmail.com', '1234567890', 'Hyundai', 'i20', '5', 'this is testing demo'),
(2, 'Dhruv2', 'dushah2007@gmail.com', '8866039007', 'Toyota', 'Glanza', '4', 'i like this website, concept is very good it helped me a lot'),
(3, 'sujal', 'sujalserathiyan2004@gmail.com', '9879253857', 'Toyota', 'Innova', '4', 'this website is amaizing but, needs improvement in some aspects'),
(4, 'bacho', 'karansanghvi7143@gmail.com', '9054541906', 'Mahindra', 'XUV700', '5', 'website is very good car is also good'),
(5, 'dhruv', 'jahah@gmail.com', '8866039007', 'Mahindra', 'Scorpio', '5', 'good website'),
(7, 'dhruv', 'jahah@gmail.com', '8888888888', 'Tata', 'Punch', '2', 'Good project');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int(11) NOT NULL,
  `offer_text` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `offer_text`, `is_active`) VALUES
(1, '🔥 Flat 20% OFF on Weekend Bookings!', 1),
(2, '🚗 Free Pickup & Drop on Premium Plans', 1),
(3, '🎉 Book 3 Days & Get 1 Day FREE', 1),
(4, 'Flat 20% Discount on Cars above 3000rs.', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
