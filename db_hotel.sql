-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Oct 26, 2023 at 05:23 PM
-- Server version: 8.0.31
-- PHP Version: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_hotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

DROP TABLE IF EXISTS `tbl_admin`;
CREATE TABLE IF NOT EXISTS `tbl_admin` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `admin_name` varchar(35) NOT NULL,
  `admin_email` varchar(35) NOT NULL,
  `admin_password` varchar(35) NOT NULL,
  PRIMARY KEY (`admin_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`admin_id`, `admin_name`, `admin_email`, `admin_password`) VALUES
(1, 'Admin', 'admin@mail.com', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_booking`
--

DROP TABLE IF EXISTS `tbl_booking`;
CREATE TABLE IF NOT EXISTS `tbl_booking` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(10) NOT NULL,
  `reserv_id` varchar(10) NOT NULL,
  `payment_id` varchar(10) NOT NULL,
  `booking_from` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `booking_to` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `booking_persons` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `booking_status` varchar(25) NOT NULL,
  PRIMARY KEY (`booking_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_booking`
--

INSERT INTO `tbl_booking` (`booking_id`, `user_id`, `reserv_id`, `payment_id`, `booking_from`, `booking_to`, `booking_persons`, `booking_status`) VALUES
(1, '$sid', '$room', '$payment', '$from', '$to', '$persons', 'Booked'),
(2, '2', '3', '2', '2023-10-13', '2023-10-14', '2', 'Booked'),
(3, '2', '2', '3', '2023-10-13', '2023-10-12', '', 'Booked'),
(4, '2', '3', '2', '2023-10-14', '', '2', 'Booked');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_offer`
--

DROP TABLE IF EXISTS `tbl_offer`;
CREATE TABLE IF NOT EXISTS `tbl_offer` (
  `offer_id` int NOT NULL AUTO_INCREMENT,
  `offer_name` varchar(15) NOT NULL,
  `offer_description` varchar(25) NOT NULL,
  PRIMARY KEY (`offer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_offer`
--

INSERT INTO `tbl_offer` (`offer_id`, `offer_name`, `offer_description`) VALUES
(2, 'test offer', 'description');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_payment`
--

DROP TABLE IF EXISTS `tbl_payment`;
CREATE TABLE IF NOT EXISTS `tbl_payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `payment_type` varchar(15) NOT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_payment`
--

INSERT INTO `tbl_payment` (`payment_id`, `payment_type`) VALUES
(2, 'Cash'),
(3, 'UPI');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_room`
--

DROP TABLE IF EXISTS `tbl_room`;
CREATE TABLE IF NOT EXISTS `tbl_room` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `room_type` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `room_title` varchar(35) NOT NULL,
  `room_rate` varchar(10) NOT NULL,
  `room_photo` varchar(45) NOT NULL,
  `room_description` varchar(150) NOT NULL,
  `room_status` varchar(15) NOT NULL,
  PRIMARY KEY (`room_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_room`
--

INSERT INTO `tbl_room` (`room_id`, `room_type`, `room_title`, `room_rate`, `room_photo`, `room_description`, `room_status`) VALUES
(3, 'Room', 'Standard 1', '1000', '', '', 'Booked'),
(2, 'Auditorium', 'Main Auditorium', '2500', '', '', 'Added'),
(4, 'Room', 'Deluxe ', '1500', '', '', 'Added'),
(5, 'Room', 'Family', '1250', '', '', 'Added'),
(6, 'Room', 'Standard 2', '1000', 'gallery1.jpg', '', 'Added'),
(7, '$type', '$name', '$price', '$photo', '$description', 'Added'),
(8, 'Room', 'room', '1500', 'enquiry.png', 'dfsfm', 'Added');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

DROP TABLE IF EXISTS `tbl_user`;
CREATE TABLE IF NOT EXISTS `tbl_user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `user_name` varchar(35) NOT NULL,
  `user_phone` varchar(15) NOT NULL,
  `user_address` varchar(300) NOT NULL,
  `user_email` varchar(35) NOT NULL,
  `user_password` varchar(10000) NOT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`user_id`, `user_name`, `user_phone`, `user_address`, `user_email`, `user_password`) VALUES
(1, '$name', '$phone', '$address', '$email', '$hashedPassword'),
(2, 'User', '9539922012', 'Address of User', 'user@mail.com', '$2y$10$y92eKZGcAGdUSIj8zMayZ.EiCcFI9r1LEXiWPX3YyAQCElL./Ue56');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
