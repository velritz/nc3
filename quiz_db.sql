-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 22, 2026 at 05:37 PM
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
-- Database: `quiz_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `flags`
--

CREATE TABLE `flags` (
  `id` int(11) NOT NULL,
  `question_image` varchar(255) NOT NULL,
  `correct_answer` enum('A','B','C','D') NOT NULL,
  `option_a` varchar(100) NOT NULL,
  `option_b` varchar(100) NOT NULL,
  `option_c` varchar(100) NOT NULL,
  `option_d` varchar(100) NOT NULL,
  `country_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flags`
--

INSERT INTO `flags` (`id`, `question_image`, `correct_answer`, `option_a`, `option_b`, `option_c`, `option_d`, `country_name`) VALUES
(1, 'usa.png', 'A', 'United States', 'Canada', 'Mexico', 'Brazil', 'United States'),
(2, 'france.png', 'B', 'Germany', 'France', 'Italy', 'Spain', 'France'),
(3, 'japan.png', 'C', 'China', 'South Korea', 'Japan', 'Thailand', 'Japan'),
(4, 'brazil.png', 'D', 'Argentina', 'Chile', 'Peru', 'Brazil', 'Brazil'),
(5, 'germany.png', 'A', 'Germany', 'Austria', 'Switzerland', 'Netherlands', 'Germany'),
(6, 'australia.png', 'B', 'New Zealand', 'Australia', 'Papua New Guinea', 'Fiji', 'Australia'),
(7, 'india.png', 'C', 'Pakistan', 'Bangladesh', 'India', 'Sri Lanka', 'India'),
(8, 'south-africa.png', 'D', 'Nigeria', 'Kenya', 'South Africa', 'Egypt', 'South Africa'),
(9, 'canada.png', 'A', 'Canada', 'United States', 'Greenland', 'Iceland', 'Canada'),
(10, 'russia.png', 'B', 'Ukraine', 'Russia', 'Belarus', 'Kazakhstan', 'Russia'),
(11, 'china.png', 'C', 'Japan', 'South Korea', 'China', 'Mongolia', 'China'),
(12, 'italy.png', 'D', 'France', 'Spain', 'Greece', 'Italy', 'Italy'),
(13, 'mexico.png', 'A', 'Mexico', 'Guatemala', 'Brazil', 'Colombia', 'Mexico'),
(14, 'uk.png', 'B', 'Ireland', 'United Kingdom', 'France', 'Netherlands', 'United Kingdom'),
(15, 'spain.png', 'C', 'Portugal', 'France', 'Spain', 'Italy', 'Spain');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `flags`
--
ALTER TABLE `flags`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `flags`
--
ALTER TABLE `flags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
