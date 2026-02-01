-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 01, 2026 at 07:07 PM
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
-- Database: `nile_university_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `StudentNumber` varchar(20) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Department` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `StudentNumber`, `FullName`, `Email`, `Department`) VALUES
(1, '2026123', 'ahmed ali', 'ahmed@gmail.com', 'Software Engineering'),
(2, 'STU001', 'Mohamed Elamin', 'mohamed.elamin@nileuniversity.edu.sd', 'Computer Science'),
(3, 'STU002', 'Aisha Abdelrahman', 'aisha.abdelrahman@nileuniversity.edu.sd', 'Information Technology'),
(4, 'STU003', 'Ahmed Babikir', 'ahmed.babikir@nileuniversity.edu.sd', 'Software Engineering'),
(5, 'STU004', 'Rania Omer', 'rania.omer@nileuniversity.edu.sd', 'Computer Science'),
(6, 'STU005', 'Yasir Mohamed Ahmed', 'yasir.mohamed@nileuniversity.edu.sd', 'Information Systems'),
(7, 'STU006', 'Hala Hassan', 'hala.hassan@nileuniversity.edu.sd', 'Business Administration'),
(8, 'STU007', 'Abdulrahman Musa', 'abdulrahman.musa@nileuniversity.edu.sd', 'Computer Engineering'),
(9, 'STU008', 'Nada Othman', 'nada.othman@nileuniversity.edu.sd', 'Software Engineering'),
(10, 'STU009', 'Omer Salah', 'omer.salah@nileuniversity.edu.sd', 'Data Science'),
(11, 'STU010', 'Samah Ali', 'samah.ali@nileuniversity.edu.sd', 'Computer Science'),
(12, 'STU012', 'Reem Khalid', 'reem.khalid@nileuniversity.edu.sd', 'Cyber Security'),
(13, 'STU013', 'Hisham Adam', 'hisham.adam@nileuniversity.edu.sd', 'Software Engineering'),
(14, 'STU020', 'Huda Elhassan', 'huda.elhassan@nileuniversity.edu.sd', 'Cyber Security');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
