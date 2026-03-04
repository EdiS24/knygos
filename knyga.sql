-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 04, 2026 at 12:49 PM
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
-- Database: `knyga`
--

-- --------------------------------------------------------

--
-- Table structure for table `knyga`
--

CREATE TABLE `knyga` (
  `id` int(11) NOT NULL,
  `pavadinimas` varchar(255) NOT NULL,
  `autorius` varchar(255) NOT NULL,
  `isleidimo_metai` int(11) NOT NULL,
  `isbn_numeris` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `knyga`
--

INSERT INTO `knyga` (`id`, `pavadinimas`, `autorius`, `isleidimo_metai`, `isbn_numeris`) VALUES
(182, 'knyga 1', 'autorius 1', 2013, '954-9048-696-02-1'),
(183, 'knyga 2', 'autorius 2', 2014, '925-8041-155-69-5'),
(184, 'knyga 3', 'autorius 3', 2025, '707-3818-515-65-2'),
(185, 'knyga 4', 'autorius 4', 2018, '600-0752-984-77-6'),
(186, 'knyga 5', 'autorius 5', 2015, '354-2602-092-97-2'),
(187, 'knyga 6', 'autorius 6', 2018, '885-3166-253-06-6'),
(188, 'knyga 7', 'autorius 7', 2002, '292-5928-589-69-4'),
(189, 'knyga 8', 'autorius 8', 1991, '240-7180-325-80-6'),
(190, 'knyga 9', 'autorius 9', 2024, '896-9975-698-77-0'),
(191, 'knyga 10', 'autorius 10', 1992, '397-5028-646-91-3'),
(192, 'knyga 11', 'autorius 11', 2023, '868-2317-440-18-6'),
(193, 'knyga 12', 'autorius 12', 2001, '285-6867-306-20-4'),
(194, 'knyga 13', 'autorius 13', 1997, '436-4161-701-39-7'),
(195, 'knyga 14', 'autorius 14', 1992, '181-9103-536-56-1'),
(196, 'knyga 15', 'autorius 15', 1990, '772-1102-884-58-3'),
(197, 'knyga 16', 'autorius 16', 2023, '158-4637-097-44-0'),
(198, 'knyga 17', 'autorius 17', 2016, '212-1506-191-86-7'),
(199, 'knyga 18', 'autorius 18', 2009, '361-7537-835-19-8'),
(200, 'knyga 19', 'autorius 19', 2007, '227-8898-971-76-1'),
(202, 'knyga 100', 'autorius 100', 2001, '420-1234-404-69-0'),
(203, 'knyga 100', 'autorius 100', 2025, '490-1273-484-52-8'),
(204, 'knyga 1', 'Shala', 2003, '000-1999-069-10-9');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `knyga`
--
ALTER TABLE `knyga`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `knyga`
--
ALTER TABLE `knyga`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=205;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
