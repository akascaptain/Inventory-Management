-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 19, 2025 at 03:30 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventorydb`
--

-- --------------------------------------------------------

--
-- Table structure for table `issuepromat`
--

CREATE TABLE `issuepromat` (
  `pId` int(11) NOT NULL,
  `pProDate` varchar(255) DEFAULT NULL,
  `pProId` int(11) NOT NULL,
  `pProName` varchar(255) DEFAULT NULL,
  `pProTime` varchar(255) DEFAULT NULL,
  `pProUserName` varchar(255) DEFAULT NULL,
  `pProquantity` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issuepromat`
--

INSERT INTO `issuepromat` (`pId`, `pProDate`, `pProId`, `pProName`, `pProTime`, `pProUserName`, `pProquantity`) VALUES
(2, '2024-07-06', 2, 'necklace', '23:09', 'akash', 10),
(9, '2923-07-28', 1, 'ring', '23:09', 'akash', 29);

-- --------------------------------------------------------

--
-- Table structure for table `issuerawmat`
--

CREATE TABLE `issuerawmat` (
  `iId` int(11) NOT NULL,
  `iRawDate` varchar(255) DEFAULT NULL,
  `iRawName` varchar(255) DEFAULT NULL,
  `iRawTime` varchar(255) DEFAULT NULL,
  `iRawUserName` varchar(255) DEFAULT NULL,
  `iRawquantity` float NOT NULL,
  `rawId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issuerawmat`
--

INSERT INTO `issuerawmat` (`iId`, `iRawDate`, `iRawName`, `iRawTime`, `iRawUserName`, `iRawquantity`, `rawId`) VALUES
(6, '2024-07-31', 'Gold', '18:00', 'akash', 3000, 2),
(12, '2024-08-28', 'Gold', '08:07', 'akash ', 10, 2),
(13, '2024-08-29', 'plastic ', '18:09', 'akash ', 5, 10),
(14, '2024-08-31', 'Gold', '23:09', 'akash ', 230, 2),
(111, '3223-03-23', 'Diamond', '23:03', 'akash ', 200, 1),
(201, '2024-07-27', 'Diamond', '23:00', 'Akash Shinde', 50, 1),
(202, '2024-07-27', 'Gold', '23:10', 'Akash Shinde', 2000, 2);

-- --------------------------------------------------------

--
-- Table structure for table `manager`
--

CREATE TABLE `manager` (
  `cemail` varchar(255) NOT NULL,
  `cpasword` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `processmaterial`
--

CREATE TABLE `processmaterial` (
  `ProMatId` int(11) NOT NULL,
  `ProMatCostPerUnit` float NOT NULL,
  `ProMatName` varchar(255) DEFAULT NULL,
  `ProMatQuantity` int(11) NOT NULL,
  `ProMatUnit` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `processmaterial`
--

INSERT INTO `processmaterial` (`ProMatId`, `ProMatCostPerUnit`, `ProMatName`, `ProMatQuantity`, `ProMatUnit`) VALUES
(1, 7000, 'Ring', 230, 'grams'),
(2, 7000, 'necklace', 0, 'pcs');

-- --------------------------------------------------------

--
-- Table structure for table `rawmaterial`
--

CREATE TABLE `rawmaterial` (
  `rawId` int(11) NOT NULL,
  `rawCostPerUnit` float NOT NULL,
  `rawName` varchar(255) DEFAULT NULL,
  `rawQuantity` int(11) NOT NULL,
  `rawUnit` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rawmaterial`
--

INSERT INTO `rawmaterial` (`rawId`, `rawCostPerUnit`, `rawName`, `rawQuantity`, `rawUnit`) VALUES
(1, 250000, 'Diamond', 54472, 'pcs'),
(2, 6900, 'Gold', 0, 'grams'),
(3, 83, 'Silver', 5000, 'grams'),
(4, 1, 'Copper', 7000, 'grams'),
(9, 700, 'carbon', 10, 'pcs'),
(10, 100, 'plastic ', 0, 'kg'),
(383, 500000, 'gold', 36, 'kg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `issuepromat`
--
ALTER TABLE `issuepromat`
  ADD PRIMARY KEY (`pId`);

--
-- Indexes for table `issuerawmat`
--
ALTER TABLE `issuerawmat`
  ADD PRIMARY KEY (`iId`);

--
-- Indexes for table `manager`
--
ALTER TABLE `manager`
  ADD PRIMARY KEY (`cemail`);

--
-- Indexes for table `processmaterial`
--
ALTER TABLE `processmaterial`
  ADD PRIMARY KEY (`ProMatId`);

--
-- Indexes for table `rawmaterial`
--
ALTER TABLE `rawmaterial`
  ADD PRIMARY KEY (`rawId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
