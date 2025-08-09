-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: May 11, 2025 at 07:52 PM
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
-- Database: `pharmacy`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `name`) VALUES
(1, 'admin', 'admin123', 'Admin User');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `ID` int(11) NOT NULL,
  `NAME` varchar(50) NOT NULL,
  `ADDRESS` varchar(100) NOT NULL,
  `EMAIL` varchar(100) NOT NULL,
  `PASSWORD` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`ID`, `NAME`, `ADDRESS`, `EMAIL`, `PASSWORD`, `phone`) VALUES
(1, 'Zai', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar', 'zai12@gmail.com', '123', '03320599499'),
(10, 'Zaid Rahim', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar', 'zaid162@gmail.com', '123', '03439863954'),
(11, 'Abdullah', 'mardan', 'abd@gmail.com', '1122', '0439863954'),
(12, 'Za', 'Bazar Area Dabgari , Mohalla Teelyian, Peshawar', 'z@gmail.com', '11', '0349863954'),
(13, 'Abdullah abd', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar', 'aaa@gmail.com', 'admin123', '03439863954'),
(14, 'Rahim', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar', 'rz@gmail.com', '113', '034398954'),
(15, 'ahim', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar', 'a@gmail.com', '123', '0343963954');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_medicines`
--

CREATE TABLE `invoice_medicines` (
  `invoice_id` int(11) NOT NULL,
  `invoice_number` varchar(50) NOT NULL,
  `medicine_name` varchar(255) DEFAULT NULL,
  `medicine_price` decimal(10,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice_medicines`
--

INSERT INTO `invoice_medicines` (`invoice_id`, `invoice_number`, `medicine_name`, `medicine_price`, `quantity`, `total_price`, `customer_email`) VALUES
(8, 'INV-1746984187', 'ss', 11.00, 1, 11.00, 'zai12@gmail.com'),
(9, 'INV-1746984556', 'ss', 11.00, 1, 11.00, 'zai12@gmail.com'),
(10, 'INV-1746984556', 'ss', 11.00, 1, 11.00, 'zai12@gmail.com'),
(11, 'INV-1746984556', 'ss', 11.00, 2, 22.00, 'zai12@gmail.com'),
(12, 'INV-1746985884', 'penadol', 120.00, 1, 120.00, 'zaid162@gmail.com'),
(13, 'INV-1746985884', 'ss', 11.00, 1, 11.00, 'zaid162@gmail.com'),
(14, 'INV-1746985884', 'penadol', 120.00, 3, 360.00, 'zaid162@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `medicines`
--

CREATE TABLE `medicines` (
  `ID` int(11) NOT NULL,
  `NAME` varchar(100) NOT NULL,
  `GENERIC_NAME` varchar(100) DEFAULT NULL,
  `MANUFACTURER_NAME` varchar(100) DEFAULT NULL,
  `SUPPLIER_ID` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicines`
--

INSERT INTO `medicines` (`ID`, `NAME`, `GENERIC_NAME`, `MANUFACTURER_NAME`, `SUPPLIER_ID`, `price`) VALUES
(7, 'ss', 'aa', 'sa', 4, 11.00),
(8, 'penadol', 'paracetamol', 'GSK', 5, 120.00);

-- --------------------------------------------------------

--
-- Table structure for table `medicines_stock`
--

CREATE TABLE `medicines_stock` (
  `stock_id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `expiry_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicines_stock`
--

INSERT INTO `medicines_stock` (`stock_id`, `medicine_id`, `quantity`, `expiry_date`) VALUES
(1, 7, 8, '2025-05-15'),
(2, 8, 100, '2027-09-13');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `ID` int(11) NOT NULL,
  `NAME` varchar(100) NOT NULL,
  `EMAIL` varchar(100) DEFAULT NULL,
  `CONTACT_NUMBER` varchar(15) DEFAULT NULL,
  `ADDRESS` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`ID`, `NAME`, `EMAIL`, `CONTACT_NUMBER`, `ADDRESS`) VALUES
(4, 'Zaid Rahim', 'zaidrahim162@gmail.com', '03439863954', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar'),
(5, 'Abdullah', 'abdullah101@gmail.com', '03439823954', 'Ramdas Bazar Area Dabgari , Mohalla Teelyian, Peshawar');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `EMAIL` (`EMAIL`);

--
-- Indexes for table `invoice_medicines`
--
ALTER TABLE `invoice_medicines`
  ADD PRIMARY KEY (`invoice_id`);

--
-- Indexes for table `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `medicines_ibfk_1` (`SUPPLIER_ID`);

--
-- Indexes for table `medicines_stock`
--
ALTER TABLE `medicines_stock`
  ADD PRIMARY KEY (`stock_id`),
  ADD KEY `medicine_id` (`medicine_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `invoice_medicines`
--
ALTER TABLE `invoice_medicines`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `medicines`
--
ALTER TABLE `medicines`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `medicines_stock`
--
ALTER TABLE `medicines_stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `medicines`
--
ALTER TABLE `medicines`
  ADD CONSTRAINT `medicines_ibfk_1` FOREIGN KEY (`SUPPLIER_ID`) REFERENCES `suppliers` (`ID`) ON DELETE SET NULL;

--
-- Constraints for table `medicines_stock`
--
ALTER TABLE `medicines_stock`
  ADD CONSTRAINT `medicines_stock_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`ID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;