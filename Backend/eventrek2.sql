-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2025 at 03:35 PM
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
-- Database: `eventrek2`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `add_event` (IN `p_name` VARCHAR(255), IN `p_loc` VARCHAR(255), IN `p_date` DATE, IN `p_paid` TINYINT, IN `p_price` INT, IN `p_desc` TEXT)   BEGIN
 INSERT INTO events(name, location, date, is_paid, price, description) 
 VALUES(p_name, p_loc, p_date, p_paid, p_price, p_desc);
END$$

--
-- Functions
--
CREATE DEFINER=`root`@`localhost` FUNCTION `generate_code` (`evtId` INT) RETURNS VARCHAR(20) CHARSET utf8mb4 COLLATE utf8mb4_general_ci DETERMINISTIC BEGIN
 RETURN CONCAT('EVT', evtId, LPAD(FLOOR(1000 + RAND()*9000),4,'0'));
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `is_paid` tinyint(1) DEFAULT NULL,
  `price` int(11) DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `name`, `location`, `date`, `is_paid`, `price`, `description`, `created_at`) VALUES
(1, 'Konser Musik Merdeka', 'Stadion Gelora Bung Karno', '2024-08-17', 1, 150000, 'Konser akbar memperingati hari kemerdekaan dengan artis papan atas.', '2025-12-10 13:11:57'),
(2, 'Workshop Python untuk Pemula', 'Zoom Meeting (Online)', '2024-09-10', 0, 0, 'Belajar dasar-dasar Python dari nol sampai bisa membuat script sederhana.', '2025-12-10 13:11:57'),
(3, 'Festival Kuliner Nusantara', 'Alun-Alun Kota', '2024-10-05', 0, 0, 'Nikmati ratusan jenis jajanan pasar dan makanan tradisional se-Indonesia.', '2025-12-10 13:11:57'),
(4, 'Seminar Bisnis Digital', 'Hotel Majapahit Surabaya', '2024-11-20', 1, 75000, 'Strategi membangun bisnis online di era 5.0 bersama pakar marketing.', '2025-12-10 13:11:57'),
(5, 'Lomba Lari 10K', 'Pantai Indah Kapuk', '2024-07-25', 1, 50000, 'Event lari pagi menyehatkan dengan pemandangan pantai yang indah.', '2025-12-10 13:11:57'),
(6, 'Konser Musik Masa Depan', 'Stadion Gelora Bung Karno', '2026-05-20', 1, 150000, 'Konser akbar tahun 2026.', '2025-12-10 13:14:08'),
(7, 'Workshop AI Gen-Z', 'Zoom Meeting (Online)', '2026-06-15', 0, 0, 'Belajar AI terbaru.', '2025-12-10 13:14:08'),
(8, 'Festival Makanan Viral', 'Alun-Alun Kota', '2026-07-01', 0, 0, 'Jajanan viral terkini.', '2025-12-10 13:14:08'),
(9, 'Seminar Crypto & Blockchain', 'Hotel Majapahit', '2026-08-10', 1, 75000, 'Investasi masa depan.', '2025-12-10 13:14:08'),
(10, 'Lari Marathon 2026', 'Pantai Indah Kapuk', '2026-09-12', 1, 50000, 'Sehat bersama di pinggir pantai.', '2025-12-10 13:14:08');

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE `registration` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `event_id` int(11) DEFAULT NULL,
  `code` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration`
--

INSERT INTO `registration` (`id`, `user_id`, `event_id`, `code`, `created_at`) VALUES
(1, 2, 1, 'EVT16858', '2025-12-10 13:16:32'),
(2, 2, 6, 'EVT61525', '2025-12-10 13:22:23'),
(3, 2, 9, 'EVT93927', '2025-12-10 14:02:52'),
(4, 3, 6, 'EVT67150', '2025-12-10 14:23:09'),
(5, 3, 7, 'EVT78953', '2025-12-10 14:23:32'),
(6, 4, 6, 'EVT69696', '2025-12-10 14:32:34'),
(7, 4, 9, 'EVT96726', '2025-12-10 14:33:05');

--
-- Triggers `registration`
--
DELIMITER $$
CREATE TRIGGER `trg_set_code` BEFORE INSERT ON `registration` FOR EACH ROW BEGIN 
 SET NEW.code = generate_code(NEW.event_id);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'Super Admin', 'admin@eventrek2.com', 'admin'),
(2, 'ball', '24091397035@mhs.unesa.ac.id', 'hehehehe'),
(3, 'Agneshehe', 'miwafgaming@gmail.com', 'Shaaaa'),
(4, 'anda', 'rayhanpandya28@gmail.com', 'hohoho');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_upcoming_events`
-- (See below for the actual view)
--
CREATE TABLE `view_upcoming_events` (
`id` int(11)
,`name` varchar(255)
,`location` varchar(255)
,`date` date
,`price` int(11)
);

-- --------------------------------------------------------

--
-- Structure for view `view_upcoming_events`
--
DROP TABLE IF EXISTS `view_upcoming_events`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_upcoming_events`  AS SELECT `events`.`id` AS `id`, `events`.`name` AS `name`, `events`.`location` AS `location`, `events`.`date` AS `date`, `events`.`price` AS `price` FROM `events` WHERE `events`.`date` >= curdate() ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `registration`
--
ALTER TABLE `registration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `registration`
--
ALTER TABLE `registration`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
