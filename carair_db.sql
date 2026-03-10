-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 10, 2026 at 05:51 PM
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
-- Database: `carair_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `Customer_ID` int(11) NOT NULL,
  `FullName` varchar(40) DEFAULT NULL,
  `PhoneNumber` varchar(20) DEFAULT NULL,
  `Email` varchar(40) DEFAULT NULL,
  `Address` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`Customer_ID`, `FullName`, `PhoneNumber`, `Email`, `Address`) VALUES
(17, 'arvy alarcon', '054218512', 'alarcon@gmail.com', 'tilapas');

-- --------------------------------------------------------

--
-- Table structure for table `inventorypart`
--

CREATE TABLE `inventorypart` (
  `Part_ID` int(11) NOT NULL,
  `PartName` varchar(40) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `QuantityInStock` int(11) DEFAULT NULL,
  `SupplierName` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inventorypart`
--

INSERT INTO `inventorypart` (`Part_ID`, `PartName`, `Description`, `QuantityInStock`, `SupplierName`) VALUES
(1, 'Compressor', 'foryourcoldlove', 2, 'Jeric');

-- --------------------------------------------------------

--
-- Table structure for table `servicerequests`
--

CREATE TABLE `servicerequests` (
  `SR_ID` int(11) NOT NULL,
  `Customer_ID` int(11) NOT NULL,
  `Vehicle_ID` int(11) NOT NULL,
  `Description` text DEFAULT NULL,
  `AppointmentDate` datetime DEFAULT NULL,
  `Status` varchar(40) DEFAULT NULL,
  `ServiceHistory` text DEFAULT NULL,
  `Part_ID` int(11) DEFAULT NULL,
  `User_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `servicerequests`
--

INSERT INTO `servicerequests` (`SR_ID`, `Customer_ID`, `Vehicle_ID`, `Description`, `AppointmentDate`, `Status`, `ServiceHistory`, `Part_ID`, `User_ID`) VALUES
(2, 17, 4, 'wdsdsdsds', '2026-03-10 00:00:00', 'In Progress', 'dsdsdsd', 1, 1),
(3, 17, 4, 'sffsd', '2026-03-03 02:20:00', 'Completed', 'sdsdscxaca', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `User_ID` int(11) NOT NULL,
  `UserName` varchar(40) DEFAULT NULL,
  `Password` varchar(255) DEFAULT NULL,
  `Role` varchar(40) DEFAULT NULL,
  `FullName` varchar(40) DEFAULT NULL,
  `PhoneNumber` varchar(20) DEFAULT NULL,
  `Email` varchar(40) DEFAULT NULL,
  `ServiceRecords` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`User_ID`, `UserName`, `Password`, `Role`, `FullName`, `PhoneNumber`, `Email`, `ServiceRecords`) VALUES
(1, 'admin', '$2y$10$e6UJscJqR6J6j90si1Qaz.xUsiV/WlI4vITNCLWJ7sYEdDyV.zBD2', 'Admin', 'Rio Pacteres', NULL, 'pacteres@gmail.com', NULL),
(2, 'staff', '$2y$10$GZl6cCiU5rlWDPr1IMlS3uxOKtxm3URl74S29orb59kxfP/R4FSmu', 'Staff', 'Grace Bucio', '09666666666', 'Bucio@gmail.com', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `Vehicle_ID` int(11) NOT NULL,
  `Customer_ID` int(11) NOT NULL,
  `Model` varchar(40) DEFAULT NULL,
  `PlateNumber` varchar(40) DEFAULT NULL,
  `Brand` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicle`
--

INSERT INTO `vehicle` (`Vehicle_ID`, `Customer_ID`, `Model`, `PlateNumber`, `Brand`) VALUES
(4, 17, '2019', 'r234y', 'toyota'),
(5, 17, '2022', '133f', 'hilux');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`Customer_ID`);

--
-- Indexes for table `inventorypart`
--
ALTER TABLE `inventorypart`
  ADD PRIMARY KEY (`Part_ID`);

--
-- Indexes for table `servicerequests`
--
ALTER TABLE `servicerequests`
  ADD PRIMARY KEY (`SR_ID`),
  ADD KEY `Customer_ServiceRequests` (`Customer_ID`),
  ADD KEY `Vehicle_ServiceRequests` (`Vehicle_ID`),
  ADD KEY `InventoryPart_ServiceRequests` (`Part_ID`),
  ADD KEY `User_ServiceRequests` (`User_ID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`User_ID`);

--
-- Indexes for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`Vehicle_ID`),
  ADD KEY `Customer_Vehicle` (`Customer_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `Customer_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `inventorypart`
--
ALTER TABLE `inventorypart`
  MODIFY `Part_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `servicerequests`
--
ALTER TABLE `servicerequests`
  MODIFY `SR_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vehicle`
--
ALTER TABLE `vehicle`
  MODIFY `Vehicle_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `servicerequests`
--
ALTER TABLE `servicerequests`
  ADD CONSTRAINT `Customer_ServiceRequests` FOREIGN KEY (`Customer_ID`) REFERENCES `customer` (`Customer_ID`),
  ADD CONSTRAINT `InventoryPart_ServiceRequests` FOREIGN KEY (`Part_ID`) REFERENCES `inventorypart` (`Part_ID`),
  ADD CONSTRAINT `User_ServiceRequests` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`),
  ADD CONSTRAINT `Vehicle_ServiceRequests` FOREIGN KEY (`Vehicle_ID`) REFERENCES `vehicle` (`Vehicle_ID`),
  ADD CONSTRAINT `servicerequests_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `customer` (`Customer_ID`),
  ADD CONSTRAINT `servicerequests_ibfk_2` FOREIGN KEY (`Vehicle_ID`) REFERENCES `vehicle` (`Vehicle_ID`),
  ADD CONSTRAINT `servicerequests_ibfk_3` FOREIGN KEY (`Part_ID`) REFERENCES `inventorypart` (`Part_ID`),
  ADD CONSTRAINT `servicerequests_ibfk_4` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`);

--
-- Constraints for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD CONSTRAINT `Customer_Vehicle` FOREIGN KEY (`Customer_ID`) REFERENCES `customer` (`Customer_ID`),
  ADD CONSTRAINT `vehicle_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `customer` (`Customer_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
