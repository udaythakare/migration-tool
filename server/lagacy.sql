-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 22, 2025 at 03:34 PM
-- Server version: 5.7.23-23
-- PHP Version: 8.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nexasozi_NEeRP_v2`
--

-- --------------------------------------------------------

--
-- Table structure for table `guarantee_material`
--

CREATE TABLE `guarantee_material` (
  `guarantee_material_id` int(11) NOT NULL,
  `mod_quot_id` int(11) NOT NULL,
  `material_name` varchar(265) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `handover_data_detail`
--

CREATE TABLE `handover_data_detail` (
  `id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `handover_date` date NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `service_period` int(11) NOT NULL,
  `is_handover` tinyint(4) NOT NULL DEFAULT '0',
  `lift_qnty` int(11) NOT NULL,
  `job_lift_detail` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `handover_data_detail`
--

INSERT INTO `handover_data_detail` (`id`, `job_id`, `lead_id`, `customer_id`, `site_id`, `handover_date`, `from_date`, `to_date`, `service_period`, `is_handover`, `lift_qnty`, `job_lift_detail`) VALUES
(1, 7, 9, 10, 10, '2025-11-18', '2025-11-12', '2028-11-08', 12, 0, 7, 'Automatic G+10'),
(2, 7, 10, 14, 14, '2025-11-18', '2025-11-04', '2034-11-14', 45, 0, 6, 'Manual G+4'),
(3, 7, 8, 16, 16, '2025-11-18', '2025-11-05', '2026-11-09', 12, 0, 17, 'Manual G+13'),
(4, 11, 9, 10, 10, '2025-11-18', '2025-09-08', '2028-11-08', 12, 0, 7, 'Automatic G+10'),
(5, 11, 11, 9, 9, '2025-11-18', '2025-03-04', '2025-11-13', 12, 0, 14, 'Automatic G+14'),
(6, 11, 9, 10, 10, '2025-10-14', '2025-06-16', '2027-11-09', 15, 0, 7, 'Automatic G+10'),
(7, 11, 28, 7, 7, '2025-10-13', '2025-09-02', '2026-11-10', 15, 0, 3, 'Manual G+9');

-- --------------------------------------------------------

--
-- Table structure for table `lop_type`
--

CREATE TABLE `lop_type` (
  `id` int(11) NOT NULL,
  `operator_type` int(11) NOT NULL,
  `lop_type` varchar(255) NOT NULL,
  `prize` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `lop_type`
--

INSERT INTO `lop_type` (`id`, `operator_type`, `lop_type`, `prize`) VALUES
(1, 1, 'testinh', 23000),
(2, 2, 'fsfs', 3400),
(3, 1, 'vxvxv', 45000),
(4, 2, 'fsfsfs', 4200);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_accessories`
--

CREATE TABLE `tbl_accessories` (
  `accessories_id` int(11) NOT NULL,
  `accessories` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_accessories`
--

INSERT INTO `tbl_accessories` (`accessories_id`, `accessories`) VALUES
(1, 'ARD'),
(2, 'Overload Device'),
(3, 'Power Backup');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_activity`
--

CREATE TABLE `tbl_activity` (
  `activity_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `todo_id` int(11) DEFAULT NULL,
  `activity_title` varchar(255) DEFAULT NULL,
  `feedback1` varchar(255) DEFAULT NULL,
  `feedback2` varchar(255) DEFAULT NULL,
  `feedback3` varchar(255) DEFAULT NULL,
  `feedback4` varchar(255) DEFAULT NULL,
  `activity_by` int(11) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `activity_time` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_activity`
--

INSERT INTO `tbl_activity` (`activity_id`, `lead_id`, `todo_id`, `activity_title`, `feedback1`, `feedback2`, `feedback3`, `feedback4`, `activity_by`, `activity_date`, `activity_time`) VALUES
(1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 4, NULL, NULL, 'Pre visit', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 7, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 7, 32, 'test', 'test', NULL, NULL, NULL, 2, '2025-11-14', '17:17'),
(9, 7, 32, 'test', 'test', NULL, NULL, NULL, 2, '2025-11-14', '17:17'),
(10, 8, NULL, NULL, 'not attend', NULL, NULL, NULL, NULL, NULL, NULL),
(11, 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 10, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, 13, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, 15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, 16, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, 17, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, 18, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, 19, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, 21, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, 22, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, 23, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(26, 24, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(27, 25, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(28, 26, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, 27, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, 28, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, 29, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(32, 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(33, 31, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(34, 32, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(35, 33, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `username` varchar(250) NOT NULL,
  `password` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`id`, `name`, `username`, `password`) VALUES
(1, 'Amaze Elevators', 'admin', 'e10adc3949ba59abbe56e057f20f883e');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_air_system`
--

CREATE TABLE `tbl_air_system` (
  `air_system_id` int(11) NOT NULL,
  `air_system_name` varchar(255) NOT NULL,
  `passenger` varchar(255) NOT NULL,
  `prize` int(11) NOT NULL,
  `air_type` varchar(100) NOT NULL,
  `quantity` varchar(256) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_air_system`
--

INSERT INTO `tbl_air_system` (`air_system_id`, `air_system_name`, `passenger`, `prize`, `air_type`, `quantity`) VALUES
(1, 'FAN', '04 Persons/272 Kg.', 2125, '1', '1 Set'),
(2, 'FAN', '06 Persons/408 Kg. ', 2125, '1', '1 Set'),
(3, 'FAN', '08 Persons/544 Kg. ', 2125, '1', '1 Set'),
(4, 'FAN', '10 Persons/680 Kg. ', 2125, '1', '1 Set'),
(5, 'FAN', '13 Persons/884 Kg. ', 4375, '1', '2 Set'),
(6, 'FAN', '15 Persons/1020 Kg. ', 4375, '1', '2 Set'),
(7, 'FAN', '20 Persons/1360 Kg.', 4375, '1', '2 Set'),
(8, 'FAN', '25 Persons/1700 Kg.', 4375, '1', '2 Set'),
(9, 'FAN', '30 Persons/2040 Kg.', 4375, '1', '2 Set'),
(10, 'BLOWER', '04 Persons/272 Kg.', 2500, '2', '1 Set'),
(11, 'BLOWER', '06 Persons/408 Kg.', 2750, '2', '1 Set'),
(12, 'BLOWER', '08 Persons/544 Kg.', 5625, '2', '2 Set'),
(13, 'BLOWER', '10 Persons/680 Kg.', 5625, '2', '2 Set'),
(14, 'BLOWER', '13 Persons/884 Kg.', 11000, '2', '4 Set'),
(15, 'BLOWER', '15 Persons/1020 Kg.', 11000, '2', '4 Set'),
(16, 'BLOWER', '20 Persons/1360 Kg.', 11000, '2', '4 Set'),
(17, 'BLOWER', '25 Persons/1700 Kg.', 12500, '2', '5 Set'),
(18, 'BLOWER', '30 Persons/2040 Kg.', 12500, '2', '5 Set'),
(19, 'FAN', '05 Persons/340 Kg. ', 2125, '1', '1 Set'),
(20, 'BLOWER', '05 Persons/340 Kg. ', 2500, '2', '1 Set'),
(21, 'FAN', '', 2500, '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_invoice`
--

CREATE TABLE `tbl_amc_invoice` (
  `invoice_id` int(11) NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `invoice_date` date NOT NULL,
  `job_no` int(11) NOT NULL,
  `renewl_job_id` int(11) NOT NULL,
  `desc_of_service` text NOT NULL,
  `sac_code` varchar(255) NOT NULL,
  `base_amt` decimal(10,2) NOT NULL,
  `cgst_amt` decimal(10,2) NOT NULL,
  `sgst_amt` decimal(10,2) NOT NULL,
  `total_amt` decimal(10,2) NOT NULL,
  `pay_for` varchar(255) NOT NULL,
  `is_cleared` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_invoice`
--

INSERT INTO `tbl_amc_invoice` (`invoice_id`, `invoice_no`, `invoice_date`, `job_no`, `renewl_job_id`, `desc_of_service`, `sac_code`, `base_amt`, `cgst_amt`, `sgst_amt`, `total_amt`, `pay_for`, `is_cleared`) VALUES
(1, '001', '2025-11-04', 0, 1, '', '9954', 0.00, 0.00, 0.00, 16000.00, '', 0),
(2, '002', '2025-11-04', 4, 0, '', '9954', 0.00, 0.00, 0.00, 204750.00, '', 1),
(3, '003', '2025-10-13', 2, 0, '', '9954', 0.00, 0.00, 0.00, 50000.00, '', 1),
(4, '004', '2025-11-21', 1, 0, '', '9954', 0.00, 0.00, 0.00, 30000.00, '', 1),
(5, '005', '2025-11-10', 4, 0, '', '9954', 0.00, 0.00, 0.00, 204750.00, '', 1),
(6, '006', '2025-11-03', 7, 0, '', '9954', 0.00, 0.00, 0.00, 38390.00, '', 0),
(7, '007', '2025-11-11', 10, 0, '', '9954', 0.00, 0.00, 0.00, 102375.00, '', 1),
(8, '008', '2025-11-11', 7, 0, '', '9954', 0.00, 0.00, 0.00, 38390.00, '', 0),
(9, '009', '2025-11-21', 1, 0, '', '9954', 0.00, 0.00, 0.00, 30000.00, '', 0),
(10, '010', '2025-02-03', 9, 0, '', '9954', 0.00, 0.00, 0.00, 1455200.00, '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_job`
--

CREATE TABLE `tbl_amc_job` (
  `job_id` int(11) NOT NULL,
  `renewl_status` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `contract_type` varchar(255) NOT NULL,
  `make_of_elevator` varchar(255) NOT NULL,
  `no_of_elevator` int(11) NOT NULL,
  `job_no` varchar(255) NOT NULL,
  `customer_gst_no` varchar(255) NOT NULL,
  `job_type` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `no_of_services` int(11) NOT NULL,
  `sales_executive_id` int(11) NOT NULL,
  `service_engineer_id` int(11) NOT NULL,
  `job_amount` varchar(255) NOT NULL,
  `amount_with_GST` varchar(255) NOT NULL,
  `amount_without_GST` varchar(255) NOT NULL,
  `payment_term` varchar(255) NOT NULL,
  `gst_percentage` int(11) NOT NULL,
  `deal_date` date NOT NULL,
  `job_lift_detail` varchar(255) NOT NULL,
  `job_status` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `renewal_remark` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_job`
--

INSERT INTO `tbl_amc_job` (`job_id`, `renewl_status`, `lead_id`, `customer_id`, `site_id`, `contract_type`, `make_of_elevator`, `no_of_elevator`, `job_no`, `customer_gst_no`, `job_type`, `start_date`, `end_date`, `no_of_services`, `sales_executive_id`, `service_engineer_id`, `job_amount`, `amount_with_GST`, `amount_without_GST`, `payment_term`, `gst_percentage`, `deal_date`, `job_lift_detail`, `job_status`, `status`, `renewal_remark`) VALUES
(1, 0, 3, 8, 8, 'Non-Comprehensive Maintenance', 'KONE', 12, '1', '', 'AMC', '2025-08-20', '2026-08-19', 0, 1, 2, '120000', '', '', 'Quarterly', 0, '0000-00-00', 'Manual', 'Hold', 1, NULL),
(2, 0, 6, 7, 7, 'Non-Comprehensive Maintenance', 'Otis', 5, '2', '', 'AMC', '2025-11-14', '2026-11-13', 0, 3, 2, '100000', '', '', 'Half Yearly', 0, '0000-00-00', 'Automatic', 'WIP', 1, NULL),
(3, 1, 7, 1, 1, 'Semi-Comprehensive Maintenance', 'Otis', 3, '3', '', 'AMC', '2025-12-01', '2025-09-03', 0, 3, 2, '204750', '', '', 'Half Yearly', 5, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(4, 0, 7, 1, 1, 'Semi-Comprehensive Maintenance', 'Otis', 3, '4', '', 'AMC', '2025-12-01', '2026-11-30', 0, 3, 2, '204750', '', '', 'Yearly', 5, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(5, 1, 17, 5, 5, 'Non-Comprehensive Maintenance', 'Johnson', 17, '5', '', 'AMC', '2024-08-01', '2025-07-31', 0, 4, 2, '1455200', '', '', 'Quarterly', 0, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(6, 0, 15, 2, 2, 'Non-Comprehensive Maintenance', 'Otis', 7, '6', '', 'AMC', '2025-06-01', '2026-05-31', 0, 1, 2, '1652000', '', '', 'Yearly', 18, '0000-00-00', 'Automatic', 'WIP', 1, NULL),
(7, 0, 13, 9, 9, 'Non-Comprehensive Maintenance', 'Johnson', 16, '7', '', 'AMC', '2024-07-08', '2025-07-07', 0, 3, 2, '76780', '', '', 'Half Yearly', 20, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(8, 0, 7, 1, 1, 'Semi-Comprehensive Maintenance', 'Otis', 3, '8', '', 'AMC', '2025-12-01', '2026-11-30', 0, 3, 2, '204750', '', '', 'Yearly', 5, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(9, 0, 17, 5, 5, 'Non-Comprehensive Maintenance', 'Johnson', 17, '9', '', 'AMC', '2024-08-01', '2025-07-31', 0, 3, 2, '1455200', '', '', 'Yearly', 0, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(10, 0, 7, 1, 1, 'Semi-Comprehensive Maintenance', 'Otis', 3, '10', '', 'AMC', '2025-12-01', '2026-11-30', 0, 1, 2, '204750', '', '', 'Half Yearly', 5, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(11, 0, 13, 9, 9, 'Non-Comprehensive Maintenance', 'Johnson', 16, '11', '', 'AMC', '2024-07-08', '2025-07-07', 0, 3, 2, '76780', '', '', 'Yearly', 20, '0000-00-00', 'Automatic', 'Service', 1, NULL),
(12, 1, 17, 5, 5, 'Non-Comprehensive Maintenance', 'Johnson', 17, '12', '', 'AMC', '2024-08-01', '2025-07-31', 0, 1, 2, '1455200', '', '', 'Yearly', 0, '0000-00-00', 'Automatic', 'Service', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_job_activity`
--

CREATE TABLE `tbl_amc_job_activity` (
  `job_activity_id` int(11) NOT NULL,
  `job_id` varchar(255) NOT NULL,
  `job_activity_type` varchar(255) NOT NULL,
  `activity_date` date NOT NULL,
  `activity_time` varchar(255) DEFAULT NULL,
  `activity_description` text NOT NULL,
  `job_service` varchar(255) NOT NULL,
  `job_type_work` varchar(255) NOT NULL,
  `job_activity_by` varchar(255) NOT NULL,
  `job_activity_by2` varchar(255) DEFAULT NULL,
  `mail_sent` tinyint(4) DEFAULT NULL,
  `remark` text NOT NULL,
  `signature_name` varchar(255) NOT NULL,
  `signature_value` blob NOT NULL,
  `customer_feedback` varchar(255) NOT NULL,
  `in_time` varchar(20) NOT NULL,
  `out_time` varchar(20) NOT NULL,
  `act_service` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_job_activity`
--

INSERT INTO `tbl_amc_job_activity` (`job_activity_id`, `job_id`, `job_activity_type`, `activity_date`, `activity_time`, `activity_description`, `job_service`, `job_type_work`, `job_activity_by`, `job_activity_by2`, `mail_sent`, `remark`, `signature_name`, `signature_value`, `customer_feedback`, `in_time`, `out_time`, `act_service`) VALUES
(1, '1', '1', '2025-08-05', '01:15 AM', 'service 1', 'Service-1', '', 'Owner\r\n', 'Kedar', NULL, 'DOne', '', '', '', '', '', ''),
(2, '1', '2', '2025-09-16', '04:14 PM', 'fixed', '', 'wire fixted', 'Kedar', '', NULL, 'Done', '', '', '', '', '', ''),
(3, '1', '1', '2025-09-17', '05:15 AM', 'service 2', 'Service-2', '', 'ram', 'Kedar', NULL, 'done', '', '', '', '', '', ''),
(4, '2', '1', '2025-11-18', '02:14 AM', 'service 1', 'Service-1', '', 'Kedar', 'pooja', NULL, 'oo', '', '', '', '', '', ''),
(5, '2', '1', '2025-11-18', '02:14 AM', 'service 1', '', '', 'Kedar', 'pooja', NULL, 'oo', '', '', '', '', '', ''),
(6, '2', '3', '2025-11-18', '03:03 AM', 'light fixed', '', '', 'ram', 'ram', NULL, 'Done', '', '', '', '', '', ''),
(7, '5', '1', '2025-11-18', '02:14 AM', '1', 'Service-1', '', 'Kedar', '', NULL, 'service done', '', '', '', '', '', ''),
(8, '9', '2', '2025-11-21', ': ', 'done', '', 'braekdowm', 'Kedar', 'Kedar', NULL, 'done', '', '', '', '', '', ''),
(9, '6', '2', '2025-11-05', ': ', 'done', '', 'breakdowm', 'ram', '', NULL, 'done', '', '', '', '', '', ''),
(10, '6', '1', '2025-11-21', ': ', 'service', 'Service-1', '', 'pooja', 'ram', NULL, 'done', '', '', '', '', '', ''),
(11, '6', '3', '2025-11-21', ': ', 'repair', '', '', 'sajal', 'ram', NULL, 'done', '', '', '', '', '', ''),
(12, '11', '1', '2025-11-21', '04:15 AM', 'sdf', 'Service-1', '', 'Kedar', 'pooja', NULL, 'done', '', '', '', '', '', ''),
(13, '11', '3', '2025-11-21', ': ', 'repair', '', '', 'Kedar', '', NULL, 'done', '', '', '', '', '', ''),
(14, '11', '2', '2025-11-12', ': ', 'done', '', 'breakdown', 'ram', 'Owner\r\n', NULL, 'done', '', '', '', '', '', ''),
(15, '9', '1', '2025-11-21', ': ', 'service', 'Service-1', '', 'sajal', '', NULL, 'done', '', '', '', '', '', ''),
(16, '9', '1', '2025-11-21', ': ', 'service', 'Service-2', '', 'Kedar', '', NULL, 'done', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_job_payment`
--

CREATE TABLE `tbl_amc_job_payment` (
  `payment_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `payment_date` date DEFAULT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `pay_for` varchar(255) DEFAULT NULL,
  `payment_type` varchar(255) DEFAULT NULL,
  `cheque_no` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `branch_name` varchar(255) DEFAULT NULL,
  `amount_paid` varchar(255) NOT NULL,
  `payment_cleared` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_job_payment`
--

INSERT INTO `tbl_amc_job_payment` (`payment_id`, `job_id`, `payment_date`, `invoice_no`, `pay_for`, `payment_type`, `cheque_no`, `bank_name`, `branch_name`, `amount_paid`, `payment_cleared`) VALUES
(1, 1, '2025-11-21', '004', NULL, 'Cash', '', '', '', '30000.00', 'Yes'),
(2, 2, '2025-11-12', '003', NULL, 'Cash', '', '', '', '50000.00', 'Yes'),
(3, 10, '2025-11-19', '007', NULL, 'Cash', '', '', '', '102375.00', 'Yes'),
(4, 4, '2025-11-04', '002', NULL, 'Cash', '', '', '', '204750.00', 'Yes'),
(5, 4, '2025-11-12', '005', NULL, 'Cash', '', '', '', '204750.00', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_quatation`
--

CREATE TABLE `tbl_amc_quatation` (
  `amc_quatation_id` int(11) NOT NULL,
  `quatation_date` date NOT NULL,
  `lead_id` int(11) NOT NULL,
  `enquiry_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  `no_of_elevator` varchar(255) NOT NULL,
  `make_of_elevator` varchar(255) NOT NULL,
  `type_of_elevator` varchar(255) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `amount_ordinary` varchar(255) DEFAULT NULL,
  `gst_ordinary` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `is_final_ordinary` int(100) DEFAULT NULL,
  `quot_final_date` date DEFAULT NULL,
  `amount_semicomp` int(100) DEFAULT NULL,
  `gst_semi` int(100) DEFAULT NULL,
  `is_final_semicomp` int(100) DEFAULT NULL,
  `amount_comp` int(100) DEFAULT NULL,
  `gst_comp` int(100) DEFAULT NULL,
  `is_final_comp` int(100) DEFAULT NULL,
  `type_contract` varchar(255) NOT NULL,
  `no_of_services` int(11) NOT NULL,
  `gst_percentage` int(11) NOT NULL,
  `gst_no` varchar(50) NOT NULL,
  `is_final` int(100) DEFAULT NULL,
  `job_status` int(100) DEFAULT '0',
  `payment_term` varchar(255) DEFAULT NULL,
  `forecast_month` date DEFAULT NULL,
  `created_by` int(25) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_quatation`
--

INSERT INTO `tbl_amc_quatation` (`amc_quatation_id`, `quatation_date`, `lead_id`, `enquiry_id`, `customer_id`, `site_id`, `no_of_elevator`, `make_of_elevator`, `type_of_elevator`, `from_date`, `to_date`, `amount_ordinary`, `gst_ordinary`, `status`, `is_final_ordinary`, `quot_final_date`, `amount_semicomp`, `gst_semi`, `is_final_semicomp`, `amount_comp`, `gst_comp`, `is_final_comp`, `type_contract`, `no_of_services`, `gst_percentage`, `gst_no`, `is_final`, `job_status`, `payment_term`, `forecast_month`, `created_by`) VALUES
(1, '2025-08-20', 3, 3, NULL, NULL, '12', 'KONE', 'Manual', '2025-08-20', '2026-08-19', '10000', '0', NULL, 120000, '2025-11-18', 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 4, 0, '27BIPPK0688C1Z2', 1, 1, 'Monthly', '2025-08-31', 1),
(2, '2025-11-05', 6, 6, NULL, NULL, '5', 'Otis', 'Automatic', '2025-11-14', '2026-11-13', '20000', '0', NULL, 100000, '2025-11-18', 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 7, 0, '27BIPPK0688C1Z2', 1, 1, 'Monthly', '2025-11-21', 1),
(3, '2025-11-06', 6, 6, NULL, NULL, '5', 'others', 'Automatic', '2025-11-13', '2026-11-12', '15000', '13500', NULL, 88500, NULL, 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 12, 18, '27BIPPK0688C1Z2', 0, 1, 'Yearly', '2025-11-27', 1),
(4, '2025-11-13', 7, 8, NULL, NULL, '3', 'Otis', 'Automatic', '2025-12-01', '2026-11-30', '0', '0', NULL, 0, '2025-11-18', 65000, 9750, 204750, 0, 0, 0, 'Semi-Comprehensive', 7, 5, '27BIPPK0688C1Z2', 1, 1, 'Half Yearly', '2026-01-21', 1),
(5, '2025-11-18', 15, 12, NULL, NULL, '7', 'Otis', 'Automatic', '2025-06-01', '2026-05-31', '200000', '252000', NULL, 1652000, '2025-11-18', 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 16, 18, '27BIPPK0688C1Z2', 1, 1, 'Monthly', '2025-11-30', 1),
(6, '2025-11-18', 15, 10, NULL, NULL, '17', 'Schindler', 'Automatic', '2025-09-01', '2026-08-31', '0', '0', NULL, 0, '2025-11-18', 20000, 61200, 401200, 0, 0, 0, 'Semi-Comprehensive', 10, 18, '27BIPPK0688C1Z2', 1, 1, 'Quarterly', '2025-11-24', 1),
(7, '2025-11-18', 7, 8, NULL, NULL, '3', 'ThyssenKrupp', 'Automatic', '2025-11-01', '2026-10-31', '0', '0', NULL, 0, '2025-11-18', 0, 0, 0, 850052, 0, 2550156, 'Comprehensive', 14, 0, '27BIPPK0688C1Z2', 1, 1, 'Half Yearly', '2025-11-25', 1),
(8, '2025-11-18', 17, 11, NULL, NULL, '17', 'Johnson', 'Automatic', '2024-08-01', '2025-07-31', '85600', '0', NULL, 1455200, '2025-11-18', 0, 0, 0, 85922, 0, 1460674, 'Non-Comprehensive, Comprehensive', 11, 0, '27BIPPK0688C1Z2', 1, 1, 'Yearly', '2025-12-01', 1),
(9, '2025-02-04', 15, 12, NULL, NULL, '7', 'Schindler', 'Automatic', '2025-10-07', '2026-10-06', '1999', '2518', NULL, 16511, NULL, 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 3, 18, '27BIPPK0688C1Z2', 0, 0, 'Half Yearly', '2025-10-07', 1),
(10, '2025-11-18', 13, 31, NULL, NULL, '16', 'Johnson', 'Automatic', '2024-07-08', '2025-07-07', '3999', '12796', NULL, 76780, '2025-11-18', 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 13, 20, '27BIPPK0688C1Z2', 1, 1, 'Half Yearly', '2024-12-24', 1),
(11, '2025-11-18', 7, 8, NULL, NULL, '3', 'Johnson', 'Automatic', '2024-04-09', '2025-04-08', '0', '0', NULL, 0, '2025-11-18', 39994, 0, 119982, 0, 0, 0, 'Semi-Comprehensive', 16, 0, '27BIPPK0688C1Z2', 1, 1, 'Quarterly', '2024-08-13', 1),
(12, '2025-11-18', 17, 33, NULL, NULL, '15', 'Escon', 'Manual', '2024-06-03', '2025-06-02', '0', '0', NULL, 0, '2025-11-18', 129992, 350978, 2300858, 0, 0, 0, 'Semi-Comprehensive', 10, 18, '27BIPPK0688C1Z2', 1, 1, 'Yearly', '2024-10-22', 1),
(13, '2025-11-20', 29, 36, NULL, NULL, '1', 'Schindler', 'Manual', '2025-11-26', '2026-11-25', '26000', '4680', NULL, 30680, NULL, 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 6, 18, '27BIPPK0688C1Z2', 0, 0, 'Quarterly', '2025-11-29', 1),
(14, '2025-11-21', 29, 39, NULL, NULL, '1', 'KONE', 'Manual', '2025-11-21', '2026-11-20', '50000', '9000', NULL, 59000, '2025-11-21', 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 12, 18, '27BIPPK0688C1Z2', 1, 0, 'Quarterly', '2025-11-23', 1),
(15, '2025-11-21', 13, 31, NULL, NULL, '16', 'Kinetic Hyundai', 'Automatic', '2024-08-12', '2025-08-11', '0', '0', NULL, 0, '2025-11-21', 154222, 444159, 2911711, 0, 0, 0, 'Semi-Comprehensive', 11, 18, '27BIPPK0688C1Z2', 1, 1, 'Yearly', '2024-09-09', 1),
(16, '2025-11-21', 17, 41, NULL, NULL, '7', 'Johnson', 'Manual', '2024-06-10', '2025-06-09', '0', '0', NULL, 0, '2025-11-21', 0, 0, 0, 452130, 569683, 3734593, 'Comprehensive', 11, 18, '27BIPPK0688C1Z2', 1, 1, 'Half Yearly', '2024-06-20', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_renewal_quatation`
--

CREATE TABLE `tbl_amc_renewal_quatation` (
  `renewl_qua_id` int(11) NOT NULL,
  `renewl_quat_dt` date NOT NULL,
  `pre_job_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `no_of_elevetor` varchar(25) NOT NULL,
  `make_of_eleveter` varchar(40) NOT NULL,
  `type_of_elevetor` varchar(25) NOT NULL,
  `form_dt` date NOT NULL,
  `to_dt` date NOT NULL,
  `amt_ordinary` varchar(255) NOT NULL,
  `gst_ordinary` varchar(255) NOT NULL,
  `is_final_ordinary` varchar(255) DEFAULT NULL,
  `amount_semicomp` varchar(255) NOT NULL,
  `gst_semi` varchar(255) NOT NULL,
  `is_final_semicomp` varchar(255) NOT NULL,
  `amount_comp` varchar(255) NOT NULL,
  `gst_comp` varchar(255) NOT NULL,
  `is_final_comp` varchar(255) NOT NULL,
  `type_contract` varchar(255) NOT NULL,
  `no_of_services` varchar(255) NOT NULL,
  `gst_percentage` varchar(255) NOT NULL,
  `gst_no` varchar(255) NOT NULL,
  `is_final` varchar(255) NOT NULL,
  `job_status` varchar(255) NOT NULL,
  `payment_term` varchar(255) DEFAULT NULL,
  `is_deleted` enum('0','1') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_renewal_quatation`
--

INSERT INTO `tbl_amc_renewal_quatation` (`renewl_qua_id`, `renewl_quat_dt`, `pre_job_id`, `customer_id`, `site_id`, `no_of_elevetor`, `make_of_eleveter`, `type_of_elevetor`, `form_dt`, `to_dt`, `amt_ordinary`, `gst_ordinary`, `is_final_ordinary`, `amount_semicomp`, `gst_semi`, `is_final_semicomp`, `amount_comp`, `gst_comp`, `is_final_comp`, `type_contract`, `no_of_services`, `gst_percentage`, `gst_no`, `is_final`, `job_status`, `payment_term`, `is_deleted`) VALUES
(1, '2025-11-18', 3, 1, 1, '3', 'Otis', 'Automatic', '2025-09-04', '2026-09-03', '7000', '1050', '22050', '0', '0', '0', '0', '0', '0', 'Non-Comprehensive', '10', '5', '', '1', '', 'Half Yearly', '0'),
(2, '2025-11-18', 3, 1, 1, '3', 'Otis', 'Automatic', '2025-09-04', '2026-09-03', '0', '0', '0', '204750', '0', '0', '0', '0', '0', 'Semi-Comprehensive', '0', '5', '', '1', '1', 'Half Yearly', '0'),
(3, '2025-11-21', 5, 5, 5, '17', 'Johnson', 'Automatic', '2025-08-01', '2026-07-31', '1455200', '4452912', '29191312', '0', '0', '0', '0', '0', '0', 'Non-Comprehensive', '9', '18', '', '1', '1', 'Quarterly', '0'),
(4, '2025-11-21', 7, 9, 9, '16', 'Johnson', 'Automatic', '2025-07-08', '2026-07-07', '76780', '0', '0', '0', '0', '0', '0', '0', '0', 'Non-Comprehensive', '7', '20', '', '1', '', 'Yearly', '0'),
(5, '2025-11-21', 12, 5, 5, '17', 'Johnson', 'Automatic', '2025-08-01', '2026-07-31', '0', '0', '0', '4855223', '11555430', '94094221', '0', '0', '0', 'Semi-Comprehensive', '9', '14', '', '1', '1', 'Yearly', '0');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_renewl_job`
--

CREATE TABLE `tbl_amc_renewl_job` (
  `job_renewl_id` int(11) NOT NULL,
  `pre_job_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `contract_type` varchar(40) NOT NULL,
  `make_of_elevator` varchar(35) NOT NULL,
  `no_of_elevator` int(10) NOT NULL,
  `job_no` varchar(255) DEFAULT NULL,
  `customer_gst_no` varchar(255) DEFAULT NULL,
  `job_type` varchar(45) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `no_of_services` int(11) NOT NULL,
  `sales_executive_id` int(11) NOT NULL,
  `service_engineer_id` int(11) NOT NULL,
  `job_amount` varchar(255) NOT NULL,
  `amount_with_GST` varchar(255) NOT NULL,
  `amount_without_GST` varchar(255) NOT NULL,
  `payment_term` varchar(255) NOT NULL,
  `gst_percentage` int(11) NOT NULL,
  `deal_date` date NOT NULL,
  `job_lift_detail` varchar(255) NOT NULL,
  `job_status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_renewl_job`
--

INSERT INTO `tbl_amc_renewl_job` (`job_renewl_id`, `pre_job_id`, `customer_id`, `site_id`, `contract_type`, `make_of_elevator`, `no_of_elevator`, `job_no`, `customer_gst_no`, `job_type`, `start_date`, `end_date`, `no_of_services`, `sales_executive_id`, `service_engineer_id`, `job_amount`, `amount_with_GST`, `amount_without_GST`, `payment_term`, `gst_percentage`, `deal_date`, `job_lift_detail`, `job_status`) VALUES
(1, 3, 1, 1, 'Semi-Comprehensive', 'Otis', 3, '3', NULL, 'AMC Renewl', '2025-09-04', '2026-09-03', 0, 3, 2, '32000', '', '', 'Half Yearly', 5, '2025-11-18', 'Automatic', 'WIP'),
(2, 5, 5, 5, 'Non-Comprehensive', 'Johnson', 17, '5', NULL, 'AMC Renewl', '2025-08-01', '2026-07-31', 9, 2, 2, '29191312', '', '', 'Quarterly', 18, '2025-11-21', 'Automatic', 'Service'),
(3, 12, 5, 5, 'Semi-Comprehensive', 'Johnson', 17, '12', NULL, 'AMC Renewl', '2025-08-01', '2026-07-31', 9, 2, 2, '94094221', '', '', 'Quarterly', 14, '2025-11-21', 'Automatic', 'WIP');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_amc_renewl_job_activity`
--

CREATE TABLE `tbl_amc_renewl_job_activity` (
  `job_activity_id` int(11) NOT NULL,
  `job_id` varchar(255) NOT NULL,
  `job_activity_type` varchar(255) NOT NULL,
  `activity_date` date NOT NULL,
  `activity_time` varchar(255) NOT NULL,
  `activity_description` text NOT NULL,
  `job_service` varchar(255) NOT NULL,
  `job_type_work` varchar(255) NOT NULL,
  `job_activity_by` varchar(255) NOT NULL,
  `job_activity_by2` varchar(255) NOT NULL,
  `mail_sent` varchar(255) NOT NULL,
  `remark` text NOT NULL,
  `signature_name` varchar(50) NOT NULL,
  `signature_value` blob NOT NULL,
  `customer_feedback` varchar(500) NOT NULL,
  `in_time` varchar(20) NOT NULL,
  `out_time` varchar(20) NOT NULL,
  `act_service` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_amc_renewl_job_activity`
--

INSERT INTO `tbl_amc_renewl_job_activity` (`job_activity_id`, `job_id`, `job_activity_type`, `activity_date`, `activity_time`, `activity_description`, `job_service`, `job_type_work`, `job_activity_by`, `job_activity_by2`, `mail_sent`, `remark`, `signature_name`, `signature_value`, `customer_feedback`, `in_time`, `out_time`, `act_service`) VALUES
(1, '1', '1', '2025-11-21', ': ', 'service', 'Service-1', '', 'Kedar', '', '', 'doen', '', '', '', '', '', ''),
(2, '1', '3', '2025-11-21', ': ', 'repair', '', '', 'pooja', '', '', 'done', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ard`
--

CREATE TABLE `tbl_ard` (
  `id` int(100) NOT NULL,
  `ard_device` varchar(225) NOT NULL,
  `prize` int(11) NOT NULL,
  `passenger` varchar(255) NOT NULL,
  `capacity_term` varchar(255) NOT NULL,
  `type_of_lift` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_ard`
--

INSERT INTO `tbl_ard` (`id`, `ard_device`, `prize`, `passenger`, `capacity_term`, `type_of_lift`) VALUES
(1, 'Two Phase ARD', 12000, '04 Persons/272 Kg. ', 'in_person', 0),
(2, 'Single Phase UPS', 35000, '05 Persons/340 Kg. ', 'in_person', 0),
(3, 'Two Phase ARD', 45000, '10 Persons/680 Kg. ', 'in_person', 0),
(4, 'Single Phase UPS', 35000, '10 Persons/680 Kg. ', 'in_person', 0),
(5, 'Two Phase ARD', 38000, '08 Persons/544 Kg. ', 'in_person', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_assigned_rights`
--

CREATE TABLE `tbl_assigned_rights` (
  `assign_right_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `right_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_assigned_rights`
--

INSERT INTO `tbl_assigned_rights` (`assign_right_id`, `role_id`, `right_id`) VALUES
(4899, 2, 1),
(4900, 2, 9),
(4901, 2, 10),
(4902, 2, 11),
(4903, 2, 12),
(4904, 2, 13),
(4905, 2, 14),
(4906, 2, 15),
(4907, 2, 16),
(4908, 2, 17),
(4909, 2, 18),
(4910, 2, 19),
(4911, 2, 20),
(4912, 2, 21),
(4913, 2, 22),
(4914, 2, 23),
(4915, 2, 151),
(4916, 2, 2),
(4917, 2, 24),
(4918, 2, 26),
(4919, 2, 28),
(4920, 2, 29),
(4921, 2, 30),
(4922, 2, 31),
(4923, 2, 32),
(4924, 2, 35),
(4925, 2, 36),
(4926, 2, 38),
(4927, 2, 39),
(4928, 2, 40),
(4929, 2, 41),
(4930, 2, 42),
(4931, 2, 138),
(4932, 2, 139),
(4933, 2, 140),
(4934, 2, 141),
(4935, 2, 142),
(4936, 2, 143),
(4937, 2, 144),
(4938, 2, 145),
(4939, 2, 146),
(4940, 2, 147),
(4941, 2, 148),
(4942, 2, 149),
(4943, 2, 150),
(4944, 2, 152),
(4945, 2, 153),
(4946, 2, 154),
(4947, 2, 3),
(4948, 2, 43),
(4949, 2, 44),
(4950, 2, 45),
(4951, 2, 46),
(4952, 2, 47),
(4953, 2, 48),
(4954, 2, 49),
(4955, 2, 50),
(4956, 2, 51),
(4957, 2, 52),
(4958, 2, 53),
(4959, 2, 54),
(4960, 2, 55),
(4961, 2, 4),
(4962, 2, 56),
(4963, 2, 57),
(4964, 2, 58),
(4965, 2, 59),
(4966, 2, 60),
(4967, 2, 61),
(4968, 2, 62),
(4969, 2, 63),
(4970, 2, 64),
(4971, 2, 65),
(4972, 2, 66),
(4973, 2, 67),
(4974, 2, 5),
(4975, 2, 68),
(4976, 2, 69),
(4977, 2, 70),
(4978, 2, 71),
(4979, 2, 72),
(4980, 2, 73),
(4981, 2, 74),
(4982, 2, 75),
(4983, 2, 76),
(4984, 2, 77),
(4985, 2, 78),
(4986, 2, 79),
(4987, 2, 80),
(4988, 2, 81),
(4989, 2, 6),
(4990, 2, 82),
(4991, 2, 83),
(4992, 2, 84),
(4993, 2, 85),
(4994, 2, 86),
(4995, 2, 87),
(4996, 2, 88),
(4997, 2, 89),
(4998, 2, 90),
(4999, 2, 91),
(5000, 2, 92),
(5001, 2, 93),
(5002, 2, 94),
(5003, 2, 95),
(5004, 2, 96),
(5005, 2, 97),
(5006, 2, 98),
(5007, 2, 99),
(5008, 2, 100),
(5009, 2, 101),
(5010, 2, 102),
(5011, 2, 103),
(5012, 2, 8),
(5013, 2, 115),
(5014, 2, 116),
(5015, 2, 117),
(5016, 2, 118),
(5017, 2, 119),
(5018, 2, 120),
(5019, 2, 121),
(5020, 2, 122),
(5021, 2, 123),
(5022, 2, 124),
(5023, 2, 125),
(5024, 2, 126),
(5025, 2, 127),
(5026, 2, 128),
(5027, 2, 129),
(5028, 2, 130),
(5029, 2, 131),
(5030, 2, 132),
(5031, 2, 133),
(5032, 2, 134),
(5033, 2, 136),
(5034, 2, 137),
(5264, 5, 1),
(5265, 5, 9),
(5266, 5, 10),
(5267, 5, 11),
(5268, 5, 12),
(5269, 5, 13),
(5270, 5, 14),
(5271, 5, 15),
(5272, 5, 16),
(5273, 5, 17),
(5274, 5, 18),
(5275, 5, 19),
(5276, 5, 20),
(5277, 5, 21),
(5278, 5, 22),
(5279, 5, 23),
(5280, 5, 151),
(5281, 5, 2),
(5282, 5, 24),
(5283, 5, 26),
(5284, 5, 28),
(5285, 5, 29),
(5286, 5, 30),
(5287, 5, 31),
(5288, 5, 32),
(5289, 5, 35),
(5290, 5, 36),
(5291, 5, 38),
(5292, 5, 39),
(5293, 5, 40),
(5294, 5, 41),
(5295, 5, 42),
(5296, 5, 138),
(5297, 5, 139),
(5298, 5, 140),
(5299, 5, 141),
(5300, 5, 142),
(5301, 5, 143),
(5302, 5, 144),
(5303, 5, 145),
(5304, 5, 146),
(5305, 5, 147),
(5306, 5, 148),
(5307, 5, 149),
(5308, 5, 150),
(5309, 5, 152),
(5310, 5, 153),
(5311, 5, 3),
(5312, 5, 43),
(5313, 5, 44),
(5314, 5, 45),
(5315, 5, 46),
(5316, 5, 47),
(5317, 5, 48),
(5318, 5, 49),
(5319, 5, 50),
(5320, 5, 51),
(5321, 5, 52),
(5322, 5, 53),
(5323, 5, 54),
(5324, 5, 55),
(5325, 5, 4),
(5326, 5, 56),
(5327, 5, 57),
(5328, 5, 58),
(5329, 5, 59),
(5330, 5, 60),
(5331, 5, 61),
(5332, 5, 62),
(5333, 5, 63),
(5334, 5, 64),
(5335, 5, 65),
(5336, 5, 66),
(5337, 5, 67),
(5338, 5, 5),
(5339, 5, 68),
(5340, 5, 69),
(5341, 5, 70),
(5342, 5, 71),
(5343, 5, 72),
(5344, 5, 73),
(5345, 5, 74),
(5346, 5, 75),
(5347, 5, 76),
(5348, 5, 77),
(5349, 5, 78),
(5350, 5, 79),
(5351, 5, 80),
(5352, 5, 81),
(5353, 5, 6),
(5354, 5, 82),
(5355, 5, 83),
(5356, 5, 84),
(5357, 5, 85),
(5358, 5, 86),
(5359, 5, 87),
(5360, 5, 88),
(5361, 5, 89),
(5362, 5, 90),
(5363, 5, 91),
(5364, 5, 92),
(5365, 5, 93),
(5366, 5, 94),
(5367, 5, 95),
(5368, 5, 96),
(5369, 5, 97),
(5370, 5, 98),
(5371, 5, 99),
(5372, 5, 100),
(5373, 5, 101),
(5374, 5, 102),
(5375, 5, 103),
(5376, 5, 8),
(5377, 5, 115),
(5378, 5, 116),
(5379, 5, 117),
(5380, 5, 118),
(5381, 5, 119),
(5382, 5, 120),
(5383, 5, 121),
(5384, 5, 122),
(5385, 5, 123),
(5386, 5, 124),
(5387, 5, 125),
(5388, 5, 126),
(5389, 5, 127),
(5390, 5, 128),
(5391, 5, 129),
(5392, 5, 130),
(5393, 5, 131),
(5394, 5, 132),
(5395, 5, 133),
(5396, 5, 134),
(5397, 5, 136),
(5398, 5, 137),
(7173, 3, 2),
(7174, 3, 24),
(7175, 3, 26),
(7176, 3, 28),
(7177, 3, 29),
(7178, 3, 30),
(7179, 3, 31),
(7180, 3, 32),
(7181, 3, 35),
(7182, 3, 36),
(7183, 3, 38),
(7184, 3, 39),
(7185, 3, 40),
(7186, 3, 41),
(7187, 3, 42),
(7188, 3, 138),
(7189, 3, 139),
(7190, 3, 140),
(7191, 3, 141),
(7192, 3, 142),
(7193, 3, 143),
(7194, 3, 144),
(7195, 3, 145),
(7196, 3, 146),
(7197, 3, 147),
(7198, 3, 148),
(7199, 3, 149),
(7200, 3, 150),
(7201, 3, 152),
(7202, 3, 153),
(7203, 3, 154),
(7204, 3, 3),
(7205, 3, 43),
(7206, 3, 44),
(7207, 3, 45),
(7208, 3, 46),
(7209, 3, 47),
(7210, 3, 48),
(7211, 3, 49),
(7212, 3, 50),
(7213, 3, 51),
(7214, 3, 52),
(7215, 3, 53),
(7216, 3, 54),
(7217, 3, 55),
(7218, 3, 4),
(7219, 3, 56),
(7220, 3, 57),
(7221, 3, 58),
(7222, 3, 59),
(7223, 3, 60),
(7224, 3, 61),
(7225, 3, 62),
(7226, 3, 63),
(7227, 3, 64),
(7228, 3, 65),
(7229, 3, 66),
(7230, 3, 67),
(7231, 3, 5),
(7232, 3, 68),
(7233, 3, 69),
(7234, 3, 70),
(7235, 3, 71),
(7236, 3, 72),
(7237, 3, 73),
(7238, 3, 74),
(7239, 3, 75),
(7240, 3, 76),
(7241, 3, 77),
(7242, 3, 78),
(7243, 3, 79),
(7244, 3, 80),
(7245, 3, 81),
(7246, 3, 6),
(7247, 3, 82),
(7248, 3, 83),
(7249, 3, 84),
(7250, 3, 85),
(7251, 3, 86),
(7252, 3, 87),
(7253, 3, 88),
(7254, 3, 89),
(7255, 3, 90),
(7256, 3, 91),
(7257, 3, 92),
(7258, 3, 93),
(7259, 3, 94),
(7260, 3, 95),
(7261, 3, 96),
(7262, 3, 97),
(7263, 3, 98),
(7264, 3, 99),
(7265, 3, 100),
(7266, 3, 101),
(7267, 3, 102),
(7268, 3, 103),
(7269, 3, 155),
(7270, 3, 8),
(7271, 3, 115),
(7272, 3, 116),
(7273, 3, 117),
(7274, 3, 118),
(7275, 3, 119),
(7276, 3, 120),
(7277, 3, 121),
(7278, 3, 122),
(7279, 3, 123),
(7280, 3, 124),
(7281, 3, 125),
(7282, 3, 126),
(7283, 3, 127),
(7284, 3, 128),
(7285, 3, 129),
(7286, 3, 130),
(7287, 3, 131),
(7288, 3, 132),
(7289, 3, 133),
(7290, 3, 134),
(7291, 3, 135),
(7292, 3, 136),
(7293, 3, 137),
(7655, 9, 11),
(7686, 10, 136),
(7687, 10, 137),
(7826, 6, 1),
(7827, 6, 9),
(7828, 6, 10),
(7829, 6, 11),
(7830, 6, 12),
(7831, 6, 13),
(7832, 6, 14),
(7833, 6, 15),
(7834, 6, 16),
(7835, 6, 17),
(7836, 6, 18),
(7837, 6, 19),
(7838, 6, 20),
(7839, 6, 21),
(7840, 6, 22),
(7841, 6, 23),
(7842, 6, 151),
(7843, 6, 2),
(7844, 6, 24),
(7845, 6, 26),
(7846, 6, 28),
(7847, 6, 29),
(7848, 6, 30),
(7849, 6, 31),
(7850, 6, 32),
(7851, 6, 35),
(7852, 6, 36),
(7853, 6, 38),
(7854, 6, 39),
(7855, 6, 40),
(7856, 6, 41),
(7857, 6, 42),
(7858, 6, 138),
(7859, 6, 139),
(7860, 6, 140),
(7861, 6, 141),
(7862, 6, 142),
(7863, 6, 143),
(7864, 6, 144),
(7865, 6, 145),
(7866, 6, 146),
(7867, 6, 147),
(7868, 6, 148),
(7869, 6, 149),
(7870, 6, 150),
(7871, 6, 152),
(7872, 6, 153),
(7873, 6, 154),
(7874, 6, 3),
(7875, 6, 43),
(7876, 6, 44),
(7877, 6, 45),
(7878, 6, 46),
(7879, 6, 47),
(7880, 6, 48),
(7881, 6, 49),
(7882, 6, 50),
(7883, 6, 51),
(7884, 6, 52),
(7885, 6, 53),
(7886, 6, 54),
(7887, 6, 55),
(7888, 6, 4),
(7889, 6, 56),
(7890, 6, 57),
(7891, 6, 58),
(7892, 6, 59),
(7893, 6, 60),
(7894, 6, 61),
(7895, 6, 62),
(7896, 6, 63),
(7897, 6, 64),
(7898, 6, 65),
(7899, 6, 66),
(7900, 6, 67),
(7901, 6, 5),
(7902, 6, 68),
(7903, 6, 69),
(7904, 6, 70),
(7905, 6, 71),
(7906, 6, 72),
(7907, 6, 73),
(7908, 6, 74),
(7909, 6, 75),
(7910, 6, 76),
(7911, 6, 77),
(7912, 6, 78),
(7913, 6, 79),
(7914, 6, 80),
(7915, 6, 81),
(7916, 6, 6),
(7917, 6, 82),
(7918, 6, 83),
(7919, 6, 84),
(7920, 6, 85),
(7921, 6, 86),
(7922, 6, 87),
(7923, 6, 88),
(7924, 6, 89),
(7925, 6, 90),
(7926, 6, 91),
(7927, 6, 92),
(7928, 6, 93),
(7929, 6, 94),
(7930, 6, 95),
(7931, 6, 96),
(7932, 6, 97),
(7933, 6, 98),
(7934, 6, 99),
(7935, 6, 100),
(7936, 6, 101),
(7937, 6, 102),
(7938, 6, 103),
(7939, 6, 155),
(7940, 6, 8),
(7941, 6, 115),
(7942, 6, 116),
(7943, 6, 117),
(7944, 6, 118),
(7945, 6, 119),
(7946, 6, 120),
(7947, 6, 121),
(7948, 6, 122),
(7949, 6, 123),
(7950, 6, 124),
(7951, 6, 125),
(7952, 6, 126),
(7953, 6, 127),
(7954, 6, 128),
(7955, 6, 129),
(7956, 6, 130),
(7957, 6, 131),
(7958, 6, 132),
(7959, 6, 133),
(7960, 6, 134),
(7961, 6, 135),
(7962, 6, 136),
(7963, 6, 137),
(7990, 7, 4),
(7991, 7, 56),
(7992, 7, 57),
(7993, 7, 58),
(7994, 7, 59),
(7995, 7, 60),
(7996, 7, 61),
(7997, 7, 62),
(7998, 7, 63),
(7999, 7, 64),
(8000, 7, 65),
(8001, 7, 66),
(8002, 7, 67),
(8003, 7, 6),
(8004, 7, 82),
(8005, 7, 83),
(8006, 7, 84),
(8007, 7, 85),
(8008, 7, 86),
(8009, 7, 87),
(8010, 7, 88),
(8011, 7, 89),
(8012, 7, 90),
(8013, 7, 91),
(8014, 7, 92),
(8015, 7, 93),
(8016, 7, 94),
(8017, 7, 95),
(8018, 7, 96),
(8019, 7, 97),
(8020, 15, 1),
(8021, 15, 9),
(8022, 15, 10),
(8023, 15, 11),
(8024, 15, 12),
(8025, 15, 13),
(8026, 15, 14),
(8027, 15, 15),
(8028, 15, 16),
(8029, 15, 17),
(8030, 15, 18),
(8031, 15, 19),
(8032, 15, 20),
(8033, 15, 21),
(8034, 15, 22),
(8035, 15, 23),
(8036, 15, 151),
(8037, 15, 2),
(8038, 15, 24),
(8039, 15, 26),
(8040, 15, 28),
(8041, 15, 29),
(8042, 15, 30),
(8043, 15, 31),
(8044, 15, 32),
(8045, 15, 35),
(8046, 15, 36),
(8047, 15, 38),
(8048, 15, 39),
(8049, 15, 40),
(8050, 15, 41),
(8051, 15, 42),
(8052, 15, 138),
(8053, 15, 139),
(8054, 15, 140),
(8055, 15, 141),
(8056, 15, 142),
(8057, 15, 143),
(8058, 15, 144),
(8059, 15, 145),
(8060, 15, 146),
(8061, 15, 147),
(8062, 15, 148),
(8063, 15, 149),
(8064, 15, 150),
(8065, 15, 152),
(8066, 15, 153),
(8067, 15, 154),
(8068, 15, 3),
(8069, 15, 43),
(8070, 15, 44),
(8071, 15, 45),
(8072, 15, 46),
(8073, 15, 47),
(8074, 15, 48),
(8075, 15, 49),
(8076, 15, 50),
(8077, 15, 51),
(8078, 15, 52),
(8079, 15, 53),
(8080, 15, 54),
(8081, 15, 55),
(8082, 15, 4),
(8083, 15, 56),
(8084, 15, 57),
(8085, 15, 58),
(8086, 15, 59),
(8087, 15, 60),
(8088, 15, 61),
(8089, 15, 62),
(8090, 15, 63),
(8091, 15, 64),
(8092, 15, 65),
(8093, 15, 66),
(8094, 15, 67),
(8095, 15, 5),
(8096, 15, 68),
(8097, 15, 69),
(8098, 15, 70),
(8099, 15, 71),
(8100, 15, 72),
(8101, 15, 73),
(8102, 15, 74),
(8103, 15, 75),
(8104, 15, 76),
(8105, 15, 77),
(8106, 15, 78),
(8107, 15, 79),
(8108, 15, 80),
(8109, 15, 81),
(8110, 15, 6),
(8111, 15, 82),
(8112, 15, 83),
(8113, 15, 84),
(8114, 15, 85),
(8115, 15, 86),
(8116, 15, 87),
(8117, 15, 88),
(8118, 15, 89),
(8119, 15, 90),
(8120, 15, 91),
(8121, 15, 92),
(8122, 15, 93),
(8123, 15, 94),
(8124, 15, 95),
(8125, 15, 96),
(8126, 15, 97),
(8127, 15, 98),
(8128, 15, 99),
(8129, 15, 100),
(8130, 15, 101),
(8131, 15, 102),
(8132, 15, 103),
(8133, 15, 155),
(8134, 15, 8),
(8135, 15, 115),
(8136, 15, 116),
(8137, 15, 117),
(8138, 15, 118),
(8139, 15, 119),
(8140, 15, 120),
(8141, 15, 121),
(8142, 15, 122),
(8143, 15, 123),
(8144, 15, 124),
(8145, 15, 125),
(8146, 15, 126),
(8147, 15, 127),
(8148, 15, 128),
(8149, 15, 129),
(8150, 15, 130),
(8151, 15, 131),
(8152, 15, 132),
(8153, 15, 133),
(8154, 15, 134),
(8155, 15, 135),
(8156, 15, 136),
(8157, 15, 137),
(8297, 1, 1),
(8298, 1, 9),
(8299, 1, 10),
(8300, 1, 11),
(8301, 1, 12),
(8302, 1, 13),
(8303, 1, 14),
(8304, 1, 15),
(8305, 1, 16),
(8306, 1, 17),
(8307, 1, 18),
(8308, 1, 19),
(8309, 1, 20),
(8310, 1, 21),
(8311, 1, 22),
(8312, 1, 23),
(8313, 1, 151),
(8314, 1, 2),
(8315, 1, 24),
(8316, 1, 26),
(8317, 1, 28),
(8318, 1, 29),
(8319, 1, 30),
(8320, 1, 31),
(8321, 1, 32),
(8322, 1, 35),
(8323, 1, 36),
(8324, 1, 38),
(8325, 1, 39),
(8326, 1, 40),
(8327, 1, 41),
(8328, 1, 42),
(8329, 1, 138),
(8330, 1, 139),
(8331, 1, 140),
(8332, 1, 141),
(8333, 1, 142),
(8334, 1, 143),
(8335, 1, 144),
(8336, 1, 145),
(8337, 1, 146),
(8338, 1, 147),
(8339, 1, 148),
(8340, 1, 149),
(8341, 1, 150),
(8342, 1, 152),
(8343, 1, 153),
(8344, 1, 154),
(8345, 1, 3),
(8346, 1, 43),
(8347, 1, 44),
(8348, 1, 45),
(8349, 1, 46),
(8350, 1, 47),
(8351, 1, 48),
(8352, 1, 49),
(8353, 1, 50),
(8354, 1, 51),
(8355, 1, 52),
(8356, 1, 53),
(8357, 1, 54),
(8358, 1, 55),
(8359, 1, 4),
(8360, 1, 56),
(8361, 1, 57),
(8362, 1, 58),
(8363, 1, 59),
(8364, 1, 60),
(8365, 1, 61),
(8366, 1, 62),
(8367, 1, 63),
(8368, 1, 64),
(8369, 1, 65),
(8370, 1, 66),
(8371, 1, 67),
(8372, 1, 5),
(8373, 1, 68),
(8374, 1, 69),
(8375, 1, 70),
(8376, 1, 71),
(8377, 1, 72),
(8378, 1, 73),
(8379, 1, 74),
(8380, 1, 75),
(8381, 1, 76),
(8382, 1, 77),
(8383, 1, 78),
(8384, 1, 79),
(8385, 1, 80),
(8386, 1, 81),
(8387, 1, 6),
(8388, 1, 82),
(8389, 1, 83),
(8390, 1, 84),
(8391, 1, 85),
(8392, 1, 86),
(8393, 1, 87),
(8394, 1, 88),
(8395, 1, 89),
(8396, 1, 90),
(8397, 1, 91),
(8398, 1, 92),
(8399, 1, 93),
(8400, 1, 94),
(8401, 1, 95),
(8402, 1, 96),
(8403, 1, 97),
(8404, 1, 98),
(8405, 1, 99),
(8406, 1, 100),
(8407, 1, 101),
(8408, 1, 102),
(8409, 1, 103),
(8410, 1, 109),
(8411, 1, 155),
(8412, 1, 8),
(8413, 1, 115),
(8414, 1, 116),
(8415, 1, 117),
(8416, 1, 118),
(8417, 1, 119),
(8418, 1, 120),
(8419, 1, 121),
(8420, 1, 122),
(8421, 1, 123),
(8422, 1, 124),
(8423, 1, 125),
(8424, 1, 126),
(8425, 1, 127),
(8426, 1, 128),
(8427, 1, 129),
(8428, 1, 130),
(8429, 1, 131),
(8430, 1, 132),
(8431, 1, 133),
(8432, 1, 134),
(8433, 1, 135),
(8434, 1, 136),
(8435, 1, 137),
(8436, 1, 156);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_attached_job_document`
--

CREATE TABLE `tbl_attached_job_document` (
  `job_doc_id` int(11) NOT NULL,
  `job_no` int(11) NOT NULL,
  `doc_add_date` date NOT NULL,
  `document_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_attached_job_document`
--

INSERT INTO `tbl_attached_job_document` (`job_doc_id`, `job_no`, `doc_add_date`, `document_name`, `file_path`) VALUES
(1, 3, '2025-11-21', 'Adhar Card', 'uploads/documents/VR3HDVirat kohli signing on camera _ Lively Wallpaper.pdf'),
(2, 3, '2025-11-21', 'B1 Form', 'uploads/documents/aXXfvVirat kohli signing on camera _ Lively Wallpaper.pdf'),
(3, 6, '2025-11-21', 'Pan Card', 'uploads/documents/1ynwAVirat kohli signing on camera _ Lively Wallpaper.pdf'),
(4, 4, '2025-11-10', 'Adhar Card', 'uploads/documents/d7F3KVirat kohli signing on camera _ Lively Wallpaper.pdf'),
(5, 5, '2025-11-05', 'Pan Card', 'uploads/documents/ucYTmVirat kohli signing on camera _ Lively Wallpaper.pdf'),
(6, 5, '2025-11-21', 'B17 Form', 'uploads/documents/Pav5rVirat kohli signing on camera _ Lively Wallpaper.pdf'),
(7, 4, '2025-11-21', 'A1 form', 'uploads/documents/YqleBVirat kohli signing on camera _ Lively Wallpaper.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_bracket`
--

CREATE TABLE `tbl_bracket` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL,
  `floors` varchar(255) NOT NULL,
  `bracket_type` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_bracket`
--

INSERT INTO `tbl_bracket` (`id`, `name`, `prize`, `floors`, `bracket_type`) VALUES
(1, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+1', 5000, 'G+1', 1),
(2, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+2', 6750, 'G+2', 1),
(3, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+3', 7313, 'G+3', 1),
(4, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+4', 8438, 'G+4', 1),
(5, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+5', 10125, 'G+5', 1),
(6, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+6', 11250, 'G+6', 1),
(7, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+7', 12375, 'G+7', 1),
(8, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+8', 13500, 'G+8', 1),
(9, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+9', 15188, 'G+9', 1),
(10, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+10', 16875, 'G+10', 1),
(11, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+11', 18000, 'G+11', 1),
(12, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+12', 19125, 'G+12', 1),
(13, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+13', 20250, 'G+13', 1),
(14, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+14', 21938, 'G+14', 1),
(15, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+15', 23063, 'G+15', 1),
(16, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+16', 24750, 'G+16', 1),
(17, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+17', 25875, 'G+17', 1),
(18, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+18', 27000, 'G+18', 1),
(19, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+19', 28688, 'G+19', 1),
(20, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+20', 29813, 'G+20', 1),
(21, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+21', 30938, 'G+21', 1),
(22, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+22', 32625, 'G+22', 1),
(23, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+23', 34500, 'G+23', 1),
(24, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+24', 36375, 'G+24', 1),
(25, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+25', 38250, 'G+25', 1),
(26, 'COMBINATION BRACKET FOR G+1', 9125, 'G+1', 2),
(27, 'COMBINATION BRACKET FOR G+2', 11406, 'G+2', 2),
(28, 'COMBINATION BRACKET FOR G+3', 13688, 'G+3', 2),
(29, 'COMBINATION BRACKET FOR G+4', 13688, 'G+4', 2),
(30, 'COMBINATION BRACKET FOR G+5', 15969, 'G+5', 2),
(31, 'COMBINATION BRACKET FOR G+6', 20531, 'G+6', 2),
(32, 'COMBINATION BRACKET FOR G+7', 25094, 'G+7', 2),
(33, 'COMBINATION BRACKET FOR G+8', 27375, 'G+8', 2),
(34, 'COMBINATION BRACKET FOR G+9', 30796, 'G+9', 2),
(35, 'COMBINATION BRACKET FOR G+10', 34169, 'G+10', 2),
(36, 'COMBINATION BRACKET FOR G+11', 36500, 'G+11', 2),
(37, 'COMBINATION BRACKET FOR G+12', 38781, 'G+12', 2),
(38, 'COMBINATION BRACKET FOR G+13', 41063, 'G+13', 2),
(39, 'COMBINATION BRACKET FOR G+14', 53438, 'G+14', 2),
(40, 'COMBINATION BRACKET FOR G+15', 57656, 'G+15', 2),
(41, 'COMBINATION BRACKET FOR G+16', 61875, 'G+16', 2),
(42, 'COMBINATION BRACKET FOR G+17', 64688, 'G+17', 2),
(43, 'COMBINATION BRACKET FOR G+18', 67500, 'G+18', 2),
(44, 'COMBINATION BRACKET FOR G+19', 71719, 'G+19', 2),
(45, 'COMBINATION BRACKET FOR G+20', 74531, 'G+20', 2),
(46, 'COMBINATION BRACKET FOR G+21', 77344, 'G+21', 2),
(47, 'COMBINATION BRACKET FOR G+22', 81563, 'G+22', 2),
(48, 'COMBINATION BRACKET FOR G+23', 85813, 'G+23', 2),
(49, 'COMBINATION BRACKET FOR G+24', 90063, 'G+24', 2),
(50, 'COMBINATION BRACKET FOR G+25', 94313, 'G+25', 2),
(51, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+26', 40125, 'G+26', 1),
(52, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+27', 42000, 'G+27', 1),
(53, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+28', 43875, 'G+28', 1),
(54, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+29', 45750, 'G+29', 1),
(55, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+30', 47625, 'G+30', 1),
(56, 'COMBINATION BRACKET FOR G+26', 98563, 'G+26', 2),
(57, 'COMBINATION BRACKET FOR G+27', 102813, 'G+27', 2),
(58, 'COMBINATION BRACKET FOR G+28', 107063, 'G+28', 2),
(59, 'COMBINATION BRACKET FOR G+29', 111313, 'G+29', 2),
(60, 'COMBINATION BRACKET FOR G+30', 115563, 'G+30', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_breakdown_todo`
--

CREATE TABLE `tbl_breakdown_todo` (
  `cust_todo_id` int(11) NOT NULL,
  `customer_site_id` int(11) NOT NULL,
  `user` int(11) NOT NULL,
  `purpose` varchar(255) NOT NULL,
  `todo_date` date NOT NULL,
  `time` varchar(255) NOT NULL,
  `venue` varchar(255) NOT NULL,
  `activity_id` int(11) DEFAULT NULL,
  `job_activity_type` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `complaint_name` varchar(255) DEFAULT NULL,
  `compalint_mob` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_breakdown_todo`
--

INSERT INTO `tbl_breakdown_todo` (`cust_todo_id`, `customer_site_id`, `user`, `purpose`, `todo_date`, `time`, `venue`, `activity_id`, `job_activity_type`, `status`, `complaint_name`, `compalint_mob`) VALUES
(1, 1, 2, 'Breakdown 2', '2025-11-20', '02:03:00', 'Nashik', NULL, '2', 0, NULL, NULL),
(2, 5, 3, 'breakdown1', '2025-11-28', '05:07:00', 'Pune', NULL, '2', 0, NULL, NULL),
(3, 7, 5, 'add', '2025-11-12', '04:04:00', 'vi', NULL, '2', 1, NULL, NULL),
(4, 1, 4, 'jhg', '2025-11-17', '03:06:00', 'pune', NULL, '2', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cabin_ceiling`
--

CREATE TABLE `tbl_cabin_ceiling` (
  `ceiling_id` int(11) NOT NULL,
  `ceiling_name` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_cabin_ceiling`
--

INSERT INTO `tbl_cabin_ceiling` (`ceiling_id`, `ceiling_name`, `prize`) VALUES
(1, 'Standard False Ceiling', 0),
(2, 'Designer False Ceiling', 0),
(3, 'Acrylic False Ceiling', 0),
(4, 'Aluminum False Ceiling', 0),
(5, 'Perforated Metal False Ceiling', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cabin_flooring`
--

CREATE TABLE `tbl_cabin_flooring` (
  `flooring_id` int(11) NOT NULL,
  `flooring_name` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_cabin_flooring`
--

INSERT INTO `tbl_cabin_flooring` (`flooring_id`, `flooring_name`, `prize`) VALUES
(2, 'Chequered Plate', 2500),
(3, 'Flooring by customer', 3750),
(4, 'PVC Mat', 3125),
(5, 'Granite Flooring', 3400),
(6, 'Stainless Steel Checker Plate', 4500),
(7, 'Rubber Anti-Skid Flooring', 1524);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cabin_subtype`
--

CREATE TABLE `tbl_cabin_subtype` (
  `id` int(100) NOT NULL,
  `cabin_name` int(100) DEFAULT NULL,
  `cabin_sub_name` varchar(255) DEFAULT NULL,
  `prize` int(100) DEFAULT NULL,
  `passenger` varchar(255) NOT NULL,
  `capacity_term` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_cabin_subtype`
--

INSERT INTO `tbl_cabin_subtype` (`id`, `cabin_name`, `cabin_sub_name`, `prize`, `passenger`, `capacity_term`) VALUES
(1, 1, 'CABIN M.S POWDER COATED REGULAR 4 PASSANGER', 37500, '04 Persons/272 Kg.', 'in_person'),
(2, 1, 'CABIN M.S POWDER COATED REGULAR 6 PASSANGER', 30625, '06 Persons/408 Kg.', 'in_person'),
(3, 1, 'CABIN M.S POWDER COATED REGULAR 8 PASSANGER', 34375, '08 Persons/544 Kg.', 'in_person'),
(4, 1, 'CABIN M.S POWDER COATED REGULAR 10 PASSANGER', 42500, '10 Persons/680 Kg.', 'in_person'),
(5, 1, 'CABIN M.S POWDER COATED REGULAR 12 PASSANGER', 46250, '12 Persons/816 Kg.', 'in_person'),
(6, 1, 'CABIN M.S POWDER COATED REGULAR 13 PASSANGER', 52500, '13 Persons/884 Kg.', 'in_person'),
(7, 1, 'CABIN M.S POWDER COATED REGULAR 15 PASSANGER', 60000, '15 Persons/1020 Kg.', 'in_person'),
(8, 1, 'CABIN M.S POWDER COATED REGULAR 18 PASSANGER', 68750, '18 Persons/1224 Kg.', 'in_person'),
(9, 1, 'CABIN M.S POWDER COATED REGULAR 20 PASSANGER', 81250, '20 Persons/1360 Kg.', 'in_person'),
(10, 1, 'CABIN M.S POWDER COATED REGULAR 22 PASSANGER', 87500, '22 Persons/1496 Kg.', 'in_person'),
(11, 1, 'CABIN M.S POWDER COATED REGULAR 25 PASSANGER', 100000, '25 Persons/1700 Kg.', 'in_person'),
(12, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 4 PASSANGER', 32500, '04 Persons/272 Kg.', 'in_person'),
(13, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 6 PASSANGER', 33750, '06 Persons/408 Kg.', 'in_person'),
(14, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 8 PASSANGER', 36250, '08 Persons/544 Kg.', 'in_person'),
(15, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 10 PASSANGER', 43750, '10 Persons/680 Kg.', 'in_person'),
(16, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 12 PASSANGER', 48750, '12 Persons/816 Kg.', 'in_person'),
(17, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 13 PASSANGER', 60000, '13 Persons/884 Kg.', 'in_person'),
(18, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 15 PASSANGER', 65000, '15 Persons/1020 Kg.', 'in_person'),
(19, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 18 PASSANGER', 73750, '18 Persons/1224 Kg.', 'in_person'),
(20, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 20 PASSANGER', 86250, '20 Persons/1360 Kg.', 'in_person'),
(21, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 22 PASSANGER', 93750, '22 Persons/1496 Kg.', 'in_person'),
(22, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 25 PASSANGER', 106250, '25 Persons/1700 Kg.', 'in_person'),
(23, 3, 'CABIN M.S P.C CUSTOMSIED 4 PASSANGER', 48750, '04 Persons/272 Kg.', 'in_person'),
(24, 3, 'CABIN M.S P.C CUSTOMSIED 6 PASSANGER', 53750, '06 Persons/408 Kg.', 'in_person'),
(25, 3, 'CABIN M.S P.C CUSTOMSIED 8 PASSANGER', 56250, '08 Persons/544 Kg.', 'in_person'),
(26, 3, 'CABIN M.S P.C CUSTOMSIED 10 PASSANGER', 63750, '10 Persons/680 Kg.', 'in_person'),
(27, 3, 'CABIN M.S P.C CUSTOMSIED 12 PASSANGER', 67500, '12 Persons/816 Kg.', 'in_person'),
(28, 3, 'CABIN M.S P.C CUSTOMSIED 13 PASSANGER', 72500, '13 Persons/884 Kg.', 'in_person'),
(29, 3, 'CABIN M.S P.C CUSTOMSIED 15 PASSANGER', 78750, '15 Persons/1020 Kg.', 'in_person'),
(30, 3, 'CABIN M.S P.C CUSTOMSIED 18 PASSANGER', 88750, '18 Persons/1224 Kg.', 'in_person'),
(31, 3, 'CABIN M.S P.C CUSTOMSIED 20 PASSANGER', 95000, '20 Persons/1360 Kg.', 'in_person'),
(32, 3, 'CABIN M.S P.C CUSTOMSIED 22 PASSANGER', 105000, '22 Persons/1496 Kg.', 'in_person'),
(33, 3, 'CABIN M.S P.C CUSTOMSIED 25 PASSANGER', 116250, '25 Persons/1700 Kg.', 'in_person'),
(34, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 4 PASSANGER', 53750, '04 Persons/272 Kg.', 'in_person'),
(35, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 6 PASSANGER', 58750, '06 Persons/408 Kg.', 'in_person'),
(36, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 8 PASSANGER', 61250, '08 Persons/544 Kg.', 'in_person'),
(37, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 10 PASSANGER', 68750, '10 Persons/680 Kg.', 'in_person'),
(38, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 12 PASSANGER', 72500, '12 Persons/816 Kg.', 'in_person'),
(39, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 13 PASSANGER', 77500, '13 Persons/884 Kg.', 'in_person'),
(40, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 15 PASSANGER', 83750, '15 Persons/1020 Kg.', 'in_person'),
(41, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 18 PASSANGER', 93750, '18 Persons/1224 Kg.', 'in_person'),
(42, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 20 PASSANGER', 100000, '20 Persons/1360 Kg.', 'in_person'),
(43, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 22 PASSANGER', 106250, '22 Persons/1496 Kg.', 'in_person'),
(44, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 25 PASSANGER', 118750, '25 Persons/1700 Kg.', 'in_person'),
(45, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 4 PASSANGER', 62500, '04 Persons/272 Kg.', 'in_person'),
(46, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 6 PASSANGER', 68750, '06 Persons/408 Kg.', 'in_person'),
(47, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 8 PASSANGER', 83750, '08 Persons/544 Kg.', 'in_person'),
(48, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 10 PASSANGER', 90000, '10 Persons/680 Kg.', 'in_person'),
(49, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 12 PASSANGER', 93750, '12 Persons/816 Kg.', 'in_person'),
(50, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 13 PASSANGER', 96250, '13 Persons/884 Kg.', 'in_person'),
(51, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 15 PASSANGER', 102500, '15 Persons/1020 Kg.', 'in_person'),
(52, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 18 PASSANGER', 108750, '18 Persons/1224 Kg.', 'in_person'),
(53, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 20 PASSANGER', 118750, '20 Persons/1360 Kg.', 'in_person'),
(54, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 22 PASSANGER', 127500, '22 Persons/1496 Kg.', 'in_person'),
(55, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 25 PASSANGER', 137500, '25 Persons/1700 Kg.', 'in_person'),
(56, 6, 'CABIN S.S HAIRLINE FINSIH 4 PASSANGER', 56250, '04 Persons/272 Kg.', 'in_person'),
(57, 6, 'CABIN S.S HAIRLINE FINSIH 6 PASSANGER', 58750, '06 Persons/408 Kg.', 'in_person'),
(58, 6, 'CABIN S.S HAIRLINE FINSIH 8 PASSANGER', 68750, '08 Persons/544 Kg.', 'in_person'),
(59, 6, 'CABIN S.S HAIRLINE FINSIH 10 PASSANGER', 82500, '10 Persons/680 Kg.', 'in_person'),
(60, 6, 'CABIN S.S HAIRLINE FINSIH 12 PASSANGER', 91250, '12 Persons/816 Kg.', 'in_person'),
(61, 6, 'CABIN S.S HAIRLINE FINSIH 13 PASSANGER', 97500, '13 Persons/884 Kg.', 'in_person'),
(62, 6, 'CABIN S.S HAIRLINE FINSIH 15 PASSANGER', 106250, '15 Persons/1020 Kg.', 'in_person'),
(63, 6, 'CABIN S.S HAIRLINE FINSIH 18 PASSANGER', 112500, '18 Persons/1224 Kg.', 'in_person'),
(64, 6, 'CABIN S.S HAIRLINE FINSIH 20 PASSANGER', 128750, '20 Persons/1360 Kg.', 'in_person'),
(65, 6, 'CABIN S.S HAIRLINE FINSIH 22 PASSANGER', 137500, '22 Persons/1496 Kg.', 'in_person'),
(66, 6, 'CABIN S.S HAIRLINE FINSIH 25 PASSANGER', 150000, '25 Persons/1700 Kg.', 'in_person'),
(67, 7, 'CABIN S.S MIRROR FINSIH 4 PASSANGER', 66250, '04 Persons/272 Kg.', 'in_person'),
(68, 7, 'CABIN S.S MIRROR FINSIH 6 PASSANGER', 75000, '06 Persons/408 Kg.', 'in_person'),
(69, 7, 'CABIN S.S MIRROR FINSIH 8 PASSANGER', 83750, '08 Persons/544 Kg.', 'in_person'),
(70, 7, 'CABIN S.S MIRROR FINSIH 10 PASSANGER', 92500, '10 Persons/680 Kg.', 'in_person'),
(71, 7, 'CABIN S.S MIRROR FINSIH 12 PASSANGER', 97500, '12 Persons/816 Kg.', 'in_person'),
(72, 7, 'CABIN S.S MIRROR FINSIH 13 PASSANGER', 111250, '13 Persons/884 Kg.', 'in_person'),
(73, 7, 'CABIN S.S MIRROR FINSIH 15 PASSANGER', 123750, '15 Persons/1020 Kg.', 'in_person'),
(74, 7, 'CABIN S.S MIRROR FINSIH 18 PASSANGER', 130000, '18 Persons/1224 Kg.', 'in_person'),
(75, 7, 'CABIN S.S MIRROR FINSIH 20 PASSANGER', 145000, '20 Persons/1360 Kg.', 'in_person'),
(76, 7, 'CABIN S.S MIRROR FINSIH 22 PASSANGER', 156250, '22 Persons/1496 Kg.', 'in_person'),
(77, 7, 'CABIN S.S MIRROR FINSIH 25 PASSANGER', 168750, '25 Persons/1700 Kg.', 'in_person'),
(78, 8, 'CABIN S.S CUSTOMISED FINSIH 4 PASSANGER', 75000, '04 Persons/272 Kg.', 'in_person'),
(79, 8, 'CABIN S.S CUSTOMISED FINSIH 6 PASSANGER', 85000, '06 Persons/408 Kg.', 'in_person'),
(80, 8, 'CABIN S.S CUSTOMISED FINSIH 8 PASSANGER', 93750, '08 Persons/544 Kg.', 'in_person'),
(81, 8, 'CABIN S.S CUSTOMISED FINSIH 10 PASSANGER', 105000, '10 Persons/680 Kg.', 'in_person'),
(82, 8, 'CABIN S.S CUSTOMISED FINSIH 12 PASSANGER', 112500, '12 Persons/816 Kg.', 'in_person'),
(83, 8, 'CABIN S.S CUSTOMISED FINSIH 13 PASSANGER', 118750, '13 Persons/884 Kg.', 'in_person'),
(84, 8, 'CABIN S.S CUSTOMISED FINSIH 15 PASSANGER', 131250, '15 Persons/1020 Kg.', 'in_person'),
(85, 8, 'CABIN S.S CUSTOMISED FINSIH 18 PASSANGER', 150000, '18 Persons/1224 Kg.', 'in_person'),
(86, 8, 'CABIN S.S CUSTOMISED FINSIH 20 PASSANGER', 168750, '20 Persons/1360 Kg.', 'in_person'),
(87, 8, 'CABIN S.S CUSTOMISED FINSIH 22 PASSANGER', 187500, '22 Persons/1496 Kg.', 'in_person'),
(88, 8, 'CABIN S.S CUSTOMISED FINSIH 25 PASSANGER', 212500, '25 Persons/1700 Kg.', 'in_person'),
(89, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 4 PASSANGER', 77500, '04 Persons/272 Kg.', 'in_person'),
(90, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 6 PASSANGER', 87500, '06 Persons/408 Kg.', 'in_person'),
(91, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 8 PASSANGER', 95000, '08 Persons/544 Kg.', 'in_person'),
(92, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 10 PASSANGER', 105000, '10 Persons/680 Kg.', 'in_person'),
(93, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 12 PASSANGER', 112500, '12 Persons/816 Kg.', 'in_person'),
(94, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 13 PASSANGER', 123750, '13 Persons/884 Kg.', 'in_person'),
(95, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 15 PASSANGER', 136250, '15 Persons/1020 Kg.', 'in_person'),
(96, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 18 PASSANGER', 142500, '18 Persons/1224 Kg.', 'in_person'),
(97, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 20 PASSANGER', 157500, '20 Persons/1360 Kg.', 'in_person'),
(98, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 22 PASSANGER', 165000, '22 Persons/1496 Kg.', 'in_person'),
(99, 10, 'CABIN Â S.S MAT FINISH 4 PASANGER', 56250, '04 Persons/272 Kg.', 'in_person'),
(100, 10, 'CABIN Â S.S MAT FINISH 6 PASANGER', 59375, '06 Persons/408 Kg.', 'in_person'),
(101, 10, 'CABIN Â S.S MAT FINISH 8 PASANGER', 69375, '08 Persons/544 Kg.', 'in_person'),
(102, 10, 'CABIN Â S.S MAT FINISH 10 PASANGER', 81250, '10 Persons/680 Kg.', 'in_person'),
(103, 10, 'CABIN Â S.S MAT FINISH 12 PASANGER', 87500, '12 Persons/816 Kg.', 'in_person'),
(104, 10, 'CABIN Â S.S MAT FINISH 13 PASANGER', 93750, '13 Persons/884 Kg.', 'in_person'),
(105, 10, 'CABIN Â S.S MAT FINISH 15 PASANGER', 106250, '15 Persons/1020 Kg.', 'in_person'),
(106, 10, 'CABIN Â S.S MAT FINISH 18 PASANGER', 112500, '18 Persons/1224 Kg.', 'in_person'),
(107, 10, 'CABIN Â S.S MAT FINISH 20 PASANGER', 128750, '20 Persons/1360 Kg.', 'in_person'),
(108, 10, 'CABIN Â S.S MAT FINISH 22 PASANGER', 143750, '22 Persons/1496 Kg.', 'in_person'),
(109, 10, 'CABIN Â S.S MAT FINISH 25 PASANGER', 156250, '25 Persons/1700 Kg.', 'in_person'),
(110, 11, 'CABIN Â GLASS CAPSULE 4 PASANGER', 95000, '04 Persons/272 Kg.', 'in_person'),
(111, 11, 'CABIN Â GLASS CAPSULE 6 PASANGER', 110000, '06 Persons/408 Kg.', 'in_person'),
(112, 11, 'CABIN Â GLASS CAPSULE 8 PASANGER', 117500, '08 Persons/544 Kg.', 'in_person'),
(113, 11, 'CABIN Â GLASS CAPSULE 10 PASANGER', 127500, '10 Persons/680 Kg.', 'in_person'),
(114, 11, 'CABIN Â GLASS CAPSULE 12 PASANGER', 141250, '12 Persons/816 Kg.', 'in_person'),
(115, 11, 'CABIN Â GLASS CAPSULE 13 PASANGER', 162500, '13 Persons/884 Kg.', 'in_person'),
(116, 11, 'CABIN Â GLASS CAPSULE 15 PASANGER', 175000, '15 Persons/1020 Kg.', 'in_person'),
(117, 11, 'CABIN Â GLASS CAPSULE 18 PASANGER', 183750, '18 Persons/1224 Kg.', 'in_person'),
(118, 11, 'CABIN Â GLASS CAPSULE 20 PASANGER', 193750, '20 Persons/1360 Kg.', 'in_person'),
(119, 11, 'CABIN Â GLASS CAPSULE 22 PASANGER', 208750, '22 Persons/1496 Kg.', 'in_person'),
(120, 11, 'CABIN Â GLASS CAPSULE 25 PASANGER', 225000, '25 Persons/1700 Kg.', 'in_person'),
(121, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 4 PASANGER', 107500, '04 Persons/272 Kg.', 'in_person'),
(122, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 6 PASANGER', 122500, '06 Persons/408 Kg.', 'in_person'),
(123, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 8 PASANGER', 130000, '08 Persons/544 Kg.', 'in_person'),
(124, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 10 PASANGER', 140000, '10 Persons/680 Kg.', 'in_person'),
(125, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 12 PASANGER', 166250, '12 Persons/816 Kg.', 'in_person'),
(126, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 13 PASANGER', 180000, '13 Persons/884 Kg.', 'in_person'),
(127, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 15 PASANGER', 192500, '15 Persons/1020 Kg.', 'in_person'),
(128, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 18 PASANGER', 206250, '18 Persons/1224 Kg.', 'in_person'),
(129, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 20 PASANGER', 225000, '20 Persons/1360 Kg.', 'in_person'),
(130, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 22 PASANGER', 237500, '22 Persons/1496 Kg.', 'in_person'),
(131, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 25 PASANGER', 256250, '25 Persons/1700 Kg.', 'in_person'),
(137, 3, 'CABIN M.S P.C CUSTOMSIED 1000 KG', 6250, '1000', 'in_kg'),
(138, 1, 'CABIN M.S POWDER COATED REGULAR 5 PASSANGER', 28750, '05 Persons/340 Kg.', 'in_person'),
(139, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) 5 PASSANGER', 32500, '05 Persons/340 Kg.', 'in_person'),
(140, 3, 'CABIN M.S P.C CUSTOMSIED 5 PASSANGER', 48750, '05 Persons/340 Kg.', 'in_person'),
(141, 4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS 5 PASSANGER', 53750, '05 Persons/340 Kg.', 'in_person'),
(142, 5, 'CABIN M.S P.C Â + GLASS CAPSULE 5 PASSANGER', 62500, '05 Persons/340 Kg.', 'in_person'),
(143, 6, 'CABIN S.S HAIRLINE FINISH 5 PASSANGER', 56250, '05 Persons/340 Kg.', 'in_person'),
(144, 7, 'CABIN S.S MIRROR FINISH 4 PASSANGER', 66250, '05 Persons/340 Kg.', 'in_person'),
(145, 8, 'CABIN S.S CUSTOMISED FINISH 5 PASSANGER', 75000, '05 Persons/340 Kg.', 'in_person'),
(146, 9, 'CABIN S.S CAPSULE + BACK SIDE GLASS 5 PASSANGER', 77500, '05 Persons/340 Kg.', 'in_person'),
(147, 10, 'CABIN  S.S MAT FINISH 4 PASSANGER', 56250, '05 Persons/340 Kg.', 'in_person'),
(148, 11, 'CABIN Â GLASS CAPSULE 5 PASSANGER', 95000, '05 Persons/340 Kg.', 'in_person'),
(149, 12, 'CABIN Â GLASS CAPSULE CUSTOMISED 5 PASSANGER', 107500, '05 Persons/340 Kg.', 'in_person'),
(150, 14, 'CABIN S S Decorative Laminated Cabin', 5700, '500', 'in_kg'),
(151, 7, 'CABIN S.S MIRROR FINISH', 56985, '2500', 'in_kg'),
(152, 13, 'CABIN S S Decorative', 80000, '25 Persons/1700 Kg.', 'in_person'),
(153, 14, 'CABIN S S Decorative Laminated Cabin', 70000, '25 Persons/1700 Kg.', 'in_person'),
(154, 14, 'CABIN S S Decorative Laminated Cabin', 222334, '15 Persons/1020 Kg.', 'in_person'),
(155, 14, 'CABIN S S Decorative Laminated Cabin', 2333, '1000', 'in_kg'),
(156, 14, 'CABIN S S Decorative Laminated Cabin', 3, '1000', 'in_kg'),
(157, 13, 'CABIN S S Decorative Laminated Cabin', 3200, '1000', 'in_kg'),
(158, 1, 'CABIN M.S POWDER COATED REGULAR SUBTYPE', 75000, '10 Persons/680 Kg.', 'in_person'),
(159, 2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE) SUBTYPE', 60000, '1000', 'in_kg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cabin_type`
--

CREATE TABLE `tbl_cabin_type` (
  `id` int(100) NOT NULL,
  `cabin_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_cabin_type`
--

INSERT INTO `tbl_cabin_type` (`id`, `cabin_type`) VALUES
(1, 'CABIN M.S POWDER COATED REGULAR'),
(2, 'CABIN M.S P.C + S.S MIRROR( BACK SIDE)'),
(3, 'CABIN M.S P.C CUSTOMSIED'),
(4, 'CABIN M.S P.C CAPSULE BACK SIDE GLASS'),
(5, 'CABIN M.S P.C + GLASS CAPSULE '),
(6, 'CABIN S.S HAIRLINE FINISH '),
(7, 'CABIN S.S MIRROR FINISH'),
(8, 'CABIN S.S CUSTOMISED FINISH'),
(9, 'CABIN S.S CAPSULE + BACK SIDE GLASS'),
(10, 'CABIN S.S MAT FINISH '),
(11, 'CABIN GLASS CAPSULE'),
(12, 'CABIN GLASS CAPSULE CUSTOMISED'),
(13, 'CABIN S S Decorative'),
(14, 'CABIN S S Decorative Laminated Cabin');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_car_door_open_type`
--

CREATE TABLE `tbl_car_door_open_type` (
  `car_open_side_id` int(11) NOT NULL,
  `car_door_open_side` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_car_door_open_type`
--

INSERT INTO `tbl_car_door_open_type` (`car_open_side_id`, `car_door_open_side`) VALUES
(1, 'Right Hand Opening'),
(2, 'Left Hand Opening');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_car_door_subtype`
--

CREATE TABLE `tbl_car_door_subtype` (
  `id` int(100) NOT NULL,
  `operator_type` int(100) NOT NULL,
  `car_door_type` int(100) NOT NULL,
  `car_door_subtype` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL,
  `size` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_car_door_subtype`
--

INSERT INTO `tbl_car_door_subtype` (`id`, `operator_type`, `car_door_type`, `car_door_subtype`, `prize`, `size`) VALUES
(1, 1, 1, 'IMPERFORATE MANUAL CABIN DOOR 700 CLEAR OPENING', 7250, 700),
(2, 1, 1, 'IMPERFORATE MANUAL CABIN DOOR 800 CLEAR OPENING', 7250, 800),
(3, 1, 1, 'IMPERFORATE MANUAL CABIN DOOR 900 CLEAR OPENING', 8125, 900),
(4, 1, 2, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION & 600 CLEAR OPENING', 13225, 600),
(5, 1, 2, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION & 700 CLEAR OPENING', 14150, 700),
(6, 1, 2, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION & 800 CLEAR OPENING', 14963, 800),
(7, 1, 2, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION & 900 CLEAR OPENING', 15775, 900),
(8, 1, 3, 'S,S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION DOOR 600 CLEAR OPENING', 26888, 600),
(9, 1, 3, 'S,S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION DOOR 700 CLEAR OPENING', 28300, 700),
(10, 1, 3, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION DOOR 800 CLEAR OPENING', 30125, 800),
(11, 1, 3, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION DOOR 900 CLEAR OPENING', 31963, 900),
(12, 1, 4, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH FULL VISION GLASS DOOR 600 CLEAR OPENING', 23125, 600),
(13, 1, 4, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH FULL VISION GLASS DOOR 700 CLEAR OPENING', 23125, 700),
(14, 1, 4, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH FULL VISION GLASS DOOR 800 CLEAR OPENING', 23125, 800),
(15, 1, 4, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH FULL VISION GLASS DOOR 900 CLEAR OPENING', 26875, 900),
(16, 2, 5, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  700 CLEAR OPENING', 56250, 700),
(17, 2, 5, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  800 CLEAR OPENING', 56250, 800),
(18, 2, 5, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  900 CLEAR OPENING', 65000, 900),
(19, 2, 5, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  1000 CLEAR OPENING', 68750, 1000),
(20, 2, 5, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  1200 CLEAR OPENING', 80000, 1200),
(21, 2, 6, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  700 CLEAR OPENING', 68750, 700),
(22, 2, 6, 'S.S.AAUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  800 CLEAR OPENING', 68750, 800),
(23, 2, 6, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  900 CLEAR OPENING', 75000, 900),
(24, 2, 6, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  1000 CLEAR OPENING', 87500, 1000),
(25, 2, 6, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION  1200 CLEAR OPENING', 92500, 1200),
(26, 2, 7, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  700 CLEAR OPENING', 56250, 700),
(27, 2, 7, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  800 CLEAR OPENING', 56250, 800),
(28, 2, 7, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  900 CLEAR OPENING', 62500, 900),
(29, 2, 7, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  1000 CLEAR OPENING', 75000, 1000),
(30, 2, 7, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  1200 CLEAR OPENING', 81250, 1200),
(31, 2, 8, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  700 CLEAR OPENING', 68750, 700),
(32, 2, 8, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  800 CLEAR OPENING', 68750, 800),
(33, 2, 8, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  900 CLEAR OPENING', 75000, 900),
(34, 2, 8, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  1000 CLEAR OPENING', 87500, 1000),
(35, 2, 8, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION  1200 CLEAR OPENING', 92500, 1200),
(36, 2, 9, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 700 CLEAR OPENING', 77500, 700),
(37, 2, 9, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 800 CLEAR OPENING', 77500, 800),
(38, 2, 9, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 900 CLEAR OPENING', 81250, 900),
(39, 2, 9, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1000 CLEAR OPENING', 86250, 1000),
(40, 2, 9, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1200 CLEAR OPENING', 90000, 1200),
(41, 2, 10, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 700 CLEAR OPENING', 83750, 700),
(42, 2, 10, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 800 CLEAR OPENING', 83750, 800),
(43, 2, 10, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 900 CLEAR OPENING', 88750, 900),
(44, 2, 10, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1000 CLEAR OPENING', 93750, 1000),
(45, 2, 10, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1200 CLEAR OPENING', 98750, 1200),
(46, 2, 11, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 700 CLEAR OPENING', 77500, 700),
(47, 2, 11, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 800 CLEAR OPENING', 77500, 800),
(48, 2, 11, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 900 CLEAR OPENING', 81250, 900),
(49, 2, 11, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1000 CLEAR OPENING', 86250, 1000),
(50, 2, 11, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1200 CLEAR OPENING', 90000, 1200),
(51, 2, 12, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 700 CLEAR OPENING', 83750, 700),
(52, 2, 12, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 800 CLEAR OPENING', 83750, 800),
(53, 2, 12, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 900 CLEAR OPENING', 88750, 900),
(54, 2, 12, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1000 CLEAR OPENING', 93750, 1000),
(55, 2, 12, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR 1200 CLEAR OPENING', 98750, 1200),
(56, 2, 13, 'M.S.AUTOMATIC CENTER OPENING 4 PANEL CABIN DOOR WITH SMALL VISSION  600 CLEAR OPENING', 81250, 600),
(57, 2, 13, 'M.S.AUTOMATIC CENTER OPENING 4 PANEL CABIN DOOR WITH FULL VISSION GLASS DOOR 600 CLEAR OPENING', 88750, 600),
(58, 2, 14, 'S.S.AUTOMATIC CENTER OPENING 4 PANEL CABIN DOOR WITH SMALL VISSION  600 CLEAR OPENING', 88750, 600),
(59, 1, 15, 'COLLAPSIBLE MANUAL CABIN DOOR WITH DOOR FRAME 700 CLEAR OPENING', 4375, 600),
(60, 1, 15, 'COLLAPSIBLE MANUAL CABIN DOOR WITH DOOR FRAME 800 CLEAR OPENING', 4375, 700),
(61, 1, 15, 'COLLAPSIBLE MANUAL CABIN DOOR WITH DOOR FRAME 900 CLEAR OPENING', 6250, 800),
(62, 1, 1, 'IMPERFORATE MANUAL CABIN DOOR subtype', 5000, 0),
(63, 2, 16, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION subtype', 60000, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_car_door_type`
--

CREATE TABLE `tbl_car_door_type` (
  `car_door_id` int(100) NOT NULL,
  `car_door_type` varchar(255) NOT NULL,
  `operator_type` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_car_door_type`
--

INSERT INTO `tbl_car_door_type` (`car_door_id`, `car_door_type`, `operator_type`) VALUES
(1, 'IMPERFORATE MANUAL CABIN DOOR', 1),
(2, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION', 1),
(3, 'S,S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION ', 1),
(4, 'S.S.TELESCOPIC MANUAL CABIN DOOR WITH FULL VISION GLASS DOOR', 1),
(5, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION', 2),
(6, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH SMALL VISSION', 2),
(7, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION ', 2),
(8, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH SMALL VISSION ', 2),
(9, 'M.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR', 2),
(10, 'S.S.AUTOMATIC TELESCOPIC OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR', 2),
(11, 'M.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR', 2),
(12, 'S.S.AUTOMATIC CENTER OPENING CABIN DOOR WITH FULL VISSION  GLASS DOOR', 2),
(13, 'M.S.AUTOMATIC CENTER OPENING 4 PANEL CABIN DOOR', 2),
(14, 'S.S.AUTOMATIC CENTER OPENING 4 PANEL CABIN DOOR', 2),
(15, 'COLLAPSIBLE MANUAL CABIN DOOR', 1),
(16, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_collapsible`
--

CREATE TABLE `tbl_collapsible` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_combination_bracket`
--

CREATE TABLE `tbl_combination_bracket` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_control_panel_make`
--

CREATE TABLE `tbl_control_panel_make` (
  `tbl_control_panel_make_id` int(11) NOT NULL,
  `control_panel_make` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_control_panel_make`
--

INSERT INTO `tbl_control_panel_make` (`tbl_control_panel_make_id`, `control_panel_make`) VALUES
(1, 'Adco AD007');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_control_panel_type`
--

CREATE TABLE `tbl_control_panel_type` (
  `id` int(100) NOT NULL,
  `control_panel_type` varchar(255) NOT NULL,
  `material_type` int(11) NOT NULL,
  `operator_type` int(11) NOT NULL,
  `prize` int(11) NOT NULL,
  `passenger` varchar(255) NOT NULL,
  `capacity_term` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_control_panel_type`
--

INSERT INTO `tbl_control_panel_type` (`id`, `control_panel_type`, `material_type`, `operator_type`, `prize`, `passenger`, `capacity_term`) VALUES
(1, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 1, 1, 75000, '04 Persons/272 Kg. ', 'in_person'),
(2, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 1, 1, 60375, '06 Persons/408 Kg. ', 'in_person'),
(3, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 1, 1, 65875, '08 Persons/544 Kg. ', 'in_person'),
(4, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 1, 1, 76250, '10 Persons/680 Kg. ', 'in_person'),
(5, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 1, 1, 88438, '13 Persons/884 Kg. ', 'in_person'),
(6, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 1, 1, 100938, '15 Persons/1020 Kg. ', 'in_person'),
(7, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 1, 1, 114469, '20 Persons/1360 Kg. ', 'in_person'),
(8, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 1, 1, 125719, '25 Persons/1700 Kg. ', 'in_person'),
(9, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 1, 1, 138219, '30 Persons/2040 Kg. ', 'in_person'),
(10, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 1, 2, 69625, '04 Persons/272 Kg. ', 'in_person'),
(11, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 1, 2, 69625, '06 Persons/408 Kg. ', 'in_person'),
(12, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 1, 2, 77750, '08 Persons/544 Kg. ', 'in_person'),
(13, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 1, 2, 87750, '10 Persons/680 Kg. ', 'in_person'),
(14, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 1, 2, 100250, '13 Persons/884 Kg. ', 'in_person'),
(15, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 1, 2, 112750, '15 Persons/1020 Kg. ', 'in_person'),
(16, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 1, 2, 131250, '20 Persons/1360 Kg. ', 'in_person'),
(17, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 1, 2, 143750, '25 Persons/1700 Kg. ', 'in_person'),
(18, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 1, 2, 150000, '30 Persons/2040 Kg. ', 'in_person'),
(19, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 2, 1, 94375, '04 Persons/272 Kg. ', 'in_person'),
(20, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 2, 1, 94375, '06 Persons/408 Kg. ', 'in_person'),
(21, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 2, 1, 101875, '08 Persons/544 Kg. ', 'in_person'),
(22, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 2, 1, 108125, '10 Persons/680 Kg. ', 'in_person'),
(23, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 2, 1, 120500, '13 Persons/884 Kg. ', 'in_person'),
(24, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 2, 1, 131250, '15 Persons/1020 Kg. ', 'in_person'),
(25, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 2, 1, 143750, '20 Persons/1360 Kg. ', 'in_person'),
(26, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 2, 1, 156250, '25 Persons/1700 Kg. ', 'in_person'),
(27, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 2, 1, 162500, '30 Persons/2040 Kg. ', 'in_person'),
(28, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 2, 2, 94375, '04 Persons/272 Kg. ', 'in_person'),
(29, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 2, 2, 94375, '06 Persons/408 Kg. ', 'in_person'),
(30, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 2, 2, 101875, '08 Persons/544 Kg. ', 'in_person'),
(31, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 2, 2, 108125, '10 Persons/680 Kg. ', 'in_person'),
(32, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 2, 2, 120500, '13 Persons/884 Kg. ', 'in_person'),
(33, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 2, 2, 131250, '15 Persons/1020 Kg.', 'in_person'),
(34, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 2, 2, 143750, '20 Persons/1360 Kg.', 'in_person'),
(35, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 2, 2, 156250, '25 Persons/1700 Kg.', 'in_person'),
(36, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 2, 2, 162500, '30 Persons/2040 Kg.', 'in_person'),
(37, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 3, 2, 54025, '04 Persons/272 Kg. ', 'in_person'),
(38, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 3, 2, 54025, '06 Persons/408 Kg. ', 'in_person'),
(39, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 3, 2, 57775, '08 Persons/544 Kg. ', 'in_person'),
(40, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 3, 2, 61525, '10 Persons/680 Kg. ', 'in_person'),
(41, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 3, 2, 68750, '13 Persons/884 Kg. ', 'in_person'),
(42, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 3, 2, 81250, '15 Persons/1020 Kg. ', 'in_person'),
(43, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 3, 2, 87500, '20 Persons/1360 Kg. ', 'in_person'),
(44, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 3, 2, 93750, '25 Persons/1700 Kg. ', 'in_person'),
(45, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 3, 2, 93750, '30 Persons/2040 Kg. ', 'in_person'),
(46, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 3, 1, 54025, '04 Persons/272 Kg. ', 'in_person'),
(47, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 3, 1, 54025, '06 Persons/408 Kg. ', 'in_person'),
(48, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 3, 1, 57775, '08 Persons/544 Kg. ', 'in_person'),
(49, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 3, 1, 61525, '10 Persons/680 Kg. ', 'in_person'),
(50, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 3, 1, 68750, '13 Persons/884 Kg. ', 'in_person'),
(51, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 3, 1, 81250, '15 Persons/1020 Kg. ', 'in_person'),
(52, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 3, 1, 87500, '20 Persons/1360 Kg. ', 'in_person'),
(53, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 3, 1, 93750, '25 Persons/1700 Kg. ', 'in_person'),
(54, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 3, 1, 93750, '30 Persons/2040 Kg. ', 'in_person'),
(55, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 4, 2, 69625, '04 Persons/272 Kg. ', 'in_person'),
(56, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 4, 2, 69625, '06 Persons/408 Kg. ', 'in_person'),
(57, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 4, 2, 77750, '08 Persons/544 Kg. ', 'in_person'),
(58, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 4, 2, 87750, '10 Persons/680 Kg. ', 'in_person'),
(59, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 4, 2, 100250, '13 Persons/884 Kg. ', 'in_person'),
(60, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 4, 2, 112750, '15 Persons/1020 Kg. ', 'in_person'),
(61, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 4, 2, 131250, '20 Persons/1360 Kg. ', 'in_person'),
(62, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 4, 2, 143750, '25 Persons/1700 Kg. ', 'in_person'),
(63, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 4, 2, 150000, '30 Persons/2040 Kg. ', 'in_person'),
(64, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', 4, 1, 69625, '04 Persons/272 Kg. ', 'in_person'),
(65, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 6 PASSENGER 5 HP', 4, 1, 69625, '06 Persons/408 Kg. ', 'in_person'),
(66, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 4, 1, 77750, '08 Persons/544 Kg. ', 'in_person'),
(67, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 4, 1, 87750, '10 Persons/680 Kg. ', 'in_person'),
(68, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 13 PASSENGER 15 HP', 4, 1, 100250, '13 Persons/884 Kg. ', 'in_person'),
(69, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 15 PASSENGER 20 HP', 4, 1, 112750, '15 Persons/1020 Kg. ', 'in_person'),
(70, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 20 PASSENGER 30 HP', 4, 1, 131250, '20 Persons/1360 Kg. ', 'in_person'),
(71, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 25 PASSENGER 30 HP', 4, 1, 143750, '25 Persons/1700 Kg. ', 'in_person'),
(72, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 30 PASSENGER 30 HP', 4, 1, 150000, '30 Persons/2040 Kg. ', 'in_person'),
(73, 'ELEVACO', 2, 2, 68750, '10 Persons/680 Kg. ', ''),
(74, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 1, 1, 75000, '05 Persons/340 Kg. ', ''),
(75, 'CONTROL PANEL FOR GEARED AUTOMATIC LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 1, 2, 69625, '05 Persons/340 Kg. ', ''),
(76, 'CONTROL PANEL FOR GEARLESS MANUAL LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 2, 1, 94375, '05 Persons/340 Kg. ', ''),
(77, 'CONTROL PANEL FOR GEARLESS AUTOMATIC LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 2, 2, 94375, '05 Persons/340 Kg. ', ''),
(78, 'CONTROL PANEL FOR Hydraulic AUTOMATIC LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 2, 2, 54025, '05 Persons/340 Kg. ', ''),
(79, 'CONTROL PANEL FOR Hydraulic MANUAL LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 2, 1, 54025, '05 Persons/340 Kg. ', ''),
(80, 'CONTROL PANEL FOR DumpWaiter AUTOMATIC LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 2, 2, 69625, '05 Persons/340 Kg. ', ''),
(81, 'CONTROL PANEL FOR DumpWaiter MANUAL LIFT WITH V3F DRIVE FOR 5 PASSENGER 5 HP', 2, 1, 69625, '05 Persons/340 Kg. ', ''),
(82, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 1, 1, 75000, '10 Persons/680 Kg.', 'in_person'),
(83, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', 2, 2, 78000, '08 Persons/544 Kg.', 'in_person'),
(84, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 10 PASSENGER 10 HP', 1, 1, 75000, '10 Persons/680 Kg.', 'in_person');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cop`
--

CREATE TABLE `tbl_cop` (
  `id` int(100) UNSIGNED NOT NULL,
  `cop_name` varchar(255) NOT NULL,
  `operator_type` varchar(255) NOT NULL,
  `floors` varchar(255) NOT NULL,
  `prize` int(100) DEFAULT NULL,
  `cop_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_cop`
--

INSERT INTO `tbl_cop` (`id`, `cop_name`, `operator_type`, `floors`, `prize`, `cop_type`) VALUES
(1, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+1', 10625, ''),
(2, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+2', 10625, ''),
(3, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+3', 10625, ''),
(4, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+4', 10625, ''),
(5, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+5', 10625, ''),
(6, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+6', 10625, ''),
(7, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+7', 10625, ''),
(8, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+8', 10625, ''),
(9, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+9', 10625, ''),
(10, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+10', 10625, ''),
(11, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+11', 10625, ''),
(12, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+12', 10625, ''),
(13, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+13', 10625, ''),
(14, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+14', 10625, ''),
(15, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+15', 10625, ''),
(16, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+16', 10625, ''),
(17, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+17', 10625, ''),
(18, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+18', 10625, ''),
(19, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+19', 10625, ''),
(20, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+20', 10625, ''),
(21, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+21', 10625, ''),
(22, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+22', 10625, ''),
(23, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+23', 10625, ''),
(24, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+24', 10625, ''),
(25, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+25', 10625, ''),
(26, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+1', 10000, ''),
(27, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+2', 10000, ''),
(28, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+3', 10000, ''),
(29, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+4', 10000, ''),
(30, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+5', 10000, ''),
(31, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+6', 10000, ''),
(32, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+7', 10000, ''),
(33, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+8', 10000, ''),
(34, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+9', 10000, ''),
(35, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+10', 10000, ''),
(36, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+11', 10000, ''),
(37, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+12', 10000, ''),
(38, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+13', 10000, ''),
(39, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+14', 10000, ''),
(40, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+15', 10000, ''),
(41, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+16', 10000, ''),
(42, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+17', 10000, ''),
(43, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+18', 10000, ''),
(44, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+19', 10000, ''),
(45, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+20', 10000, ''),
(46, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+21', 10000, ''),
(47, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+22', 10000, ''),
(48, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+23', 10000, ''),
(49, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+24', 10000, ''),
(50, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1', 'G+25', 10000, ''),
(51, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+1', '2', 'G+1', 14188, ''),
(52, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+2', '2', 'G+2', 14188, ''),
(53, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+3', '2', 'G+3', 15606, ''),
(54, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+4', '2', 'G+4', 17025, ''),
(55, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+5', '2', 'G+5', 18444, ''),
(56, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+6', '2', 'G+6', 19579, ''),
(57, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+7', '2', 'G+7', 22416, ''),
(58, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+8', '2', 'G+8', 23835, ''),
(59, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+9', '2', 'G+9', 24550, ''),
(60, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+10', '2', 'G+10', 25538, ''),
(61, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+11', '2', 'G+11', 26673, ''),
(62, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+12', '2', 'G+12', 27949, ''),
(63, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+13', '2', 'G+13', 29226, ''),
(64, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+14', '2', 'G+14', 30500, ''),
(65, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+15', '2', 'G+15', 31780, ''),
(66, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+16', '2', 'G+16', 33500, ''),
(67, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+17', '2', 'G+17', 34334, ''),
(68, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+18', '2', 'G+18', 35625, ''),
(69, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+19', '2', 'G+19', 36888, ''),
(70, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+20', '2', 'G+20', 38169, ''),
(71, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+21', '2', 'G+21', 40625, ''),
(72, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+22', '2', 'G+22', 41875, ''),
(73, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+23', '2', 'G+23', 43125, ''),
(74, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+24', '2', 'G+24', 44375, ''),
(75, 'C.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR AUTOMATIC LIFT G+25', '2', 'G+25', 45625, ''),
(76, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+1', '2', 'G+1', 23125, ''),
(77, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+2', '2', 'G+2', 23125, ''),
(78, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+3', '2', 'G+3', 23125, ''),
(79, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+4', '2', 'G+4', 23750, ''),
(80, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+5', '2', 'G+5', 24375, ''),
(81, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+6', '2', 'G+6', 25000, ''),
(82, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+7', '2', 'G+7', 25625, ''),
(83, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+8', '2', 'G+8', 26250, ''),
(84, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+9', '2', 'G+9', 26875, ''),
(85, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+10', '2', 'G+10', 27500, ''),
(86, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+11', '2', 'G+11', 28125, ''),
(87, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+12', '2', 'G+12', 28750, ''),
(88, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+13', '2', 'G+13', 29375, ''),
(89, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+14', '2', 'G+14', 30000, ''),
(90, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+15', '2', 'G+15', 30625, ''),
(91, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+16', '2', 'G+16', 31875, ''),
(92, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+17', '2', 'G+17', 33125, ''),
(93, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+18', '2', 'G+18', 34375, ''),
(94, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+19', '2', 'G+19', 35625, ''),
(95, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+20', '2', 'G+20', 36875, ''),
(96, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+21', '2', 'G+21', 38125, ''),
(97, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+22', '2', 'G+22', 39375, ''),
(98, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+23', '2', 'G+23', 40625, ''),
(99, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+24', '2', 'G+24', 41875, ''),
(100, 'C.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR AUTOMATIC LIFT G+25', '2', 'G+25', 43125, '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_counter_frame`
--

CREATE TABLE `tbl_counter_frame` (
  `id` int(100) NOT NULL,
  `counter_frame_name` varchar(255) NOT NULL,
  `counter_frame_type` varchar(255) NOT NULL,
  `operator_type` varchar(255) NOT NULL,
  `passenger` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_counter_frame`
--

INSERT INTO `tbl_counter_frame` (`id`, `counter_frame_name`, `counter_frame_type`, `operator_type`, `passenger`, `prize`) VALUES
(1, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 4 PASANGER', '1', '1', '04 Persons/272 Kg. ', 30000),
(2, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 6 PASANGER', '1', '1', '06 Persons/408 Kg.', 30000),
(3, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 8 PASANGER', '1', '1', '08 Persons/544 Kg. ', 31875),
(4, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 10 PASANGER', '1', '1', '10 Persons/680 Kg. ', 35000),
(5, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 12 PASANGER', '1', '1', '12 Persons/669 Kg. ', 37500),
(6, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 13 PASANGER', '1', '1', '13 Persons/884 Kg.', 41250),
(7, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 15 PASANGER', '1', '1', '15 Persons/1020 Kg.', 43750),
(8, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 18 PASANGER', '1', '1', '18 Persons/1224 Kg.', 56250),
(9, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 20 PASANGER', '1', '1', '20 Persons/1360 Kg.', 81250),
(10, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 22 PASANGER', '1', '1', '22 persons/ 1496 Kg.', 93750),
(11, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 25 PASANGER', '1', '1', '25 persons/ 1700 Kg.', 112500),
(12, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 30 PASANGER', '1', '1', '30 persons/ 2040 Kg.', 118750),
(13, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 4 PASANGER', '2', '1', '04 Persons/272 Kg. ', 58750),
(14, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 6 PASANGER', '2', '1', '06 Persons/408 Kg.', 58750),
(15, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 8 PASANGER', '2', '1', '08 Persons/544 Kg. ', 60000),
(16, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 10 PASANGER', '2', '1', '10 Persons/680 Kg. ', 67500),
(17, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 12 PASANGER', '2', '1', '12 Persons/669 Kg. ', 70000),
(18, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 13 PASANGER', '2', '1', '13 Persons/884 Kg.', 72500),
(19, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 15 PASANGER', '2', '1', '15 Persons/1020 Kg.', 106250),
(20, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 18 PASANGER', '2', '1', '18 Persons/1224 Kg.', 117500),
(21, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 20 PASANGER', '2', '1', '20 Persons/1360 Kg.', 131250),
(22, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 22 PASANGER', '2', '1', '22 persons/ 1496 Kg.', 137500),
(23, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 25 PASANGER', '2', '1', '25 persons/ 1700 Kg.', 150000),
(24, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 30 PASANGER', '2', '1', '30 persons/ 2040 Kg.', 156250),
(25, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 4 PASANGER', '2', '2', '04 Persons/272 Kg. ', 58750),
(26, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 6 PASANGER', '2', '2', '06 Persons/408 Kg.', 58750),
(27, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 8 PASANGER', '2', '2', '08 Persons/544 Kg. ', 60000),
(28, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 10 PASANGER', '2', '2', '10 Persons/680 Kg. ', 67500),
(29, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 12 PASANGER', '2', '2', '12 Persons/669 Kg. ', 70000),
(30, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 13 PASANGER', '2', '2', '13 Persons/884 Kg.', 72500),
(31, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 15 PASANGER', '2', '2', '15 Persons/1020 Kg.', 106250),
(32, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 18 PASANGER', '2', '2', '18 Persons/1224 Kg.', 117500),
(33, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 20 PASANGER', '2', '2', '20 Persons/1360 Kg.', 131250),
(34, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 22 PASANGER', '2', '2', '22 persons/ 1496 Kg.', 137500),
(35, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 25 PASANGER', '2', '2', '25 persons/ 1700 Kg.', 150000),
(36, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 30 PASANGER', '2', '2', '30 persons/ 2040 Kg.', 156250),
(37, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 4 PASANGER', '2', '3', '04 Persons/272 Kg. ', 58750),
(38, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 6 PASANGER', '2', '3', '06 Persons/408 Kg.', 58750),
(39, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 8 PASANGER', '2', '3', '08 Persons/544 Kg. ', 60000),
(40, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 10 PASANGER', '2', '3', '10 Persons/680 Kg. ', 67500),
(41, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 12 PASANGER', '2', '3', '12 Persons/669 Kg. ', 72500),
(42, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 13 PASANGER', '2', '3', '13 Persons/884 Kg.', 92500),
(43, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 15 PASANGER', '2', '3', '15 Persons/1020 Kg.', 106250),
(44, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 18 PASANGER', '2', '3', '18 Persons/1224 Kg.', 117500),
(45, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 20 PASANGER', '2', '3', '20 Persons/1360 Kg.', 131250),
(46, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 22 PASANGER', '2', '3', '22 persons/ 1496 Kg.', 137500),
(47, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 25 PASANGER', '2', '3', '25 persons/ 1700 Kg.', 150000),
(48, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 30 PASANGER', '2', '3', '30 persons/ 2040 Kg.', 156250),
(49, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1 ST 1 STANDARD ROPING 5 PASANGER', '1', '1', '05 Persons/340 Kg.', 30000),
(50, 'CAR & COUNTER WEIGHT FRAME SET GEARED 2 ST 1 ROPING WITH PULLY 5 PASANGER', '2', '1', '05 Persons/340 Kg.', 58750),
(51, 'CAR & COUNTER WEIGHT FRAME SET GEARELESS 2 ST 1 ROPING WITH PULLY 5 PASANGER', '2', '2', '05 Persons/340 Kg.', 58750),
(52, 'CAR & COUNTER WEIGHT FRAME SET HYDRALIC 2 ST 1 ROPING WITH PULLY 5 PASANGER', '2', '3', '05 Persons/340 Kg.', 58750);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_counter_weight`
--

CREATE TABLE `tbl_counter_weight` (
  `id` int(11) NOT NULL,
  `counter_frame_name` varchar(255) DEFAULT NULL,
  `counter_frame_type` varchar(255) NOT NULL,
  `floors` varchar(255) NOT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_counter_weight`
--

INSERT INTO `tbl_counter_weight` (`id`, `counter_frame_name`, `counter_frame_type`, `floors`, `prize`) VALUES
(1, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+1', 8500),
(2, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+2', 8500),
(3, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+3', 8500),
(4, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+4', 8500),
(5, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+5', 8500),
(6, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+6', 8500),
(7, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+7', 8500),
(8, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+8', 8500),
(9, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+9', 8500),
(10, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+10', 8500),
(11, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+11', 8500),
(12, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+12', 8500),
(13, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+13', 8500),
(14, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+14', 8500),
(15, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+15', 8500),
(16, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+16', 8500),
(17, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+17', 8500),
(18, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+18', 8500),
(19, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+19', 8500),
(20, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+20', 8500),
(21, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+21', 8500),
(22, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+22', 8500),
(23, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+23', 8500),
(24, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+24', 8500),
(25, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+25', 8500),
(26, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+1', 5375),
(27, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+2', 5375),
(28, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+3', 5375),
(29, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+4', 5375),
(30, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+5', 5375),
(31, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+6', 5375),
(32, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+7', 5375),
(33, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+8', 5375),
(34, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+9', 5375),
(35, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+10', 5375),
(36, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+11', 5375),
(37, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+12', 5375),
(38, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+13', 5375),
(39, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+14', 5375),
(40, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+15', 5375),
(41, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+16', 5375),
(42, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+17', 5375),
(43, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+18', 5375),
(44, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+19', 5375),
(45, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+20', 5375),
(46, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+21', 5375),
(47, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+22', 5375),
(48, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+23', 5375),
(49, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+24', 5375),
(50, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+25', 5375),
(51, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+26', 8500),
(52, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+27', 8500),
(53, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+28', 8500),
(54, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+29', 8500),
(55, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '1', 'G+30', 8500),
(56, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+26', 5375),
(57, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+27', 5375),
(58, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+28', 5375),
(59, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+29', 5375),
(60, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '2', 'G+30', 5375);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_counter_weight_hydraulic`
--

CREATE TABLE `tbl_counter_weight_hydraulic` (
  `id` int(11) NOT NULL,
  `counter_frame_name` varchar(255) NOT NULL,
  `counter_frame_type` varchar(255) NOT NULL,
  `floors` varchar(255) NOT NULL,
  `prize` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_counter_weight_hydraulic`
--

INSERT INTO `tbl_counter_weight_hydraulic` (`id`, `counter_frame_name`, `counter_frame_type`, `floors`, `prize`) VALUES
(1, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+1', '1', 'G+1', 5625),
(2, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+2', '1', 'G+2', 5625),
(3, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+3', '1', 'G+3', 5625),
(4, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+4', '1', 'G+4', 5625),
(5, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+5', '1', 'G+5', 5625),
(6, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+6', '1', 'G+6', 5625),
(7, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+7', '1', 'G+7', 5625),
(8, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+8', '1', 'G+8', 5625),
(9, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+9', '1', 'G+9', 5625),
(10, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+10', '1', 'G+10', 5625),
(11, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+11', '1', 'G+11', 5625),
(12, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+12', '1', 'G+12', 5625),
(13, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+13', '1', 'G+13', 5625),
(14, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+14', '1', 'G+14', 5625),
(15, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+15', '1', 'G+15', 5625),
(16, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+16', '1', 'G+16', 5625),
(17, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+17', '1', 'G+17', 5625),
(18, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+18', '1', 'G+18', 5625),
(19, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+19', '1', 'G+19', 5625),
(20, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+20', '1', 'G+20', 5625),
(21, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+21', '1', 'G+21', 5625),
(22, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+22', '1', 'G+22', 5625),
(23, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+23', '1', 'G+23', 5625),
(24, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+24', '1', 'G+24', 5625),
(25, 'HYDRALIC GUIDE RAIL A WITH HARDWARE 16 MM & 10 MM G+25', '1', 'G+25', 5625);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customer`
--

CREATE TABLE `tbl_customer` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `new_customer_name` varchar(255) DEFAULT NULL,
  `contact_number` varchar(255) NOT NULL,
  `gst_no` varchar(255) DEFAULT '-',
  `email_id` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `is_verified` tinyint(4) DEFAULT NULL,
  `active` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_customer`
--

INSERT INTO `tbl_customer` (`customer_id`, `customer_name`, `new_customer_name`, `contact_number`, `gst_no`, `email_id`, `address`, `is_verified`, `active`) VALUES
(1, 'Mrs.SAKSHI JADHAV', 'Mrs.SAKSHI JADHAV', '8965478596', '-', 'test@gmail.com', 'Dhayari', NULL, 1),
(2, 'Mrs.SNEHA DONGRE', NULL, ' 8596858575', '-', 'sneha@bluemark-test4.com', 'Palm Square, Andheri East, Mumbai, Maharashtra – 400069', NULL, 1),
(3, 'Mrs.SNEHA DONGRE', NULL, ' 8596858575', '-', 'sneha@bluemark-test4.com', 'Palm Square, Andheri East, Mumbai, Maharashtra – 400069', NULL, 1),
(4, 'Mrs.SAKSHI JADHAV', NULL, ' 8965478596', '-', 'test@gmail.com', 'Dhayari', NULL, 1),
(5, 'Mr.MEENAL KHARE', 'Mr.MEENAL KHARE', ' 7895864859', '-', 'meenal@infotonix-test6.com', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL, 1),
(6, 'Mrs.SAKSHI JADHAV', NULL, ' 8965478596', '-', 'test@gmail.com', 'Dhayari', NULL, 1),
(7, 'Mrs.JANKI', NULL, ' 896542', '-', 'test', 'Nexa3', NULL, 1),
(8, 'Mr.RAM', NULL, ' 9999955555', '-', 'test@gmail.com', 'test', NULL, 1),
(9, 'Mrs.PRIYA SATPUTE', 'Mrs.PRIYA SATPUTE', ' 89586858545', '-', 'priya@skyonix-test2.com', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', NULL, 1),
(10, 'Mr.PRIYA SHARMA', NULL, ' 8958654248', '-', 'priya@novasofttest1.com', '18 MG Road, Pune, Maharashtra', NULL, 1),
(11, 'Mr.PRIYA SHARMA', NULL, ' 8958654248', '-', 'priya@novasofttest1.com', '18 MG Road, Pune, Maharashtra', NULL, 1),
(13, 'Mr.PRIYA SHARMA', NULL, ' 8958654248', '-', 'priya@novasofttest1.com', '18 MG Road, Pune, Maharashtra', NULL, 1),
(14, 'Mr.ARJUN KULKARNI', NULL, ' 7845968542', '-', 'arjun@pixelwavetest1.com', '45 Ring Road, thane', NULL, 1),
(15, 'Mr.PRIYA SHARMA', NULL, ' 8958654248', '-', 'priya@novasofttest1.com', '18 MG Road, Pune, Maharashtra', NULL, 1),
(16, 'Mr.ROHAN KULKARNI', NULL, ' 9875584698', '-', 'ohan@alphatechtest1.com', '22 Park Street, Mumbai, Maharashtra', NULL, 1),
(17, 'Mrs.PRIYA SATPUTE', NULL, ' 8954758695', '-', '', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', NULL, 1),
(18, 'Mrs.SAKSHI JADHAV', NULL, ' 8965478596', '-', 'test@gmail.com', 'Dhayari', NULL, 1),
(19, 'Mr.MEENAL KHARE', NULL, ' 7895864859', '-', 'meenal@infotonix-test6.com', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL, 1),
(20, 'Mr.SWARANJALI', NULL, ' 8975654236', '-', 'test@gmail.com', 'Dhayari 411041', NULL, 1),
(21, 'Mr.SWARANJALI', NULL, ' 8975654236', '-', 'test@gmail.com', 'Dhayari 411041', NULL, 1),
(22, 'Mr.ARJUN KULKARNI', NULL, ' 7845968542', '-', 'arjun@pixelwavetest1.com', '45 Ring Road, thane', NULL, 1),
(23, 'Mr.SWARAJ PATIL', NULL, ' 78563654', '-', 'test@gmail.com', 'Dhayari1', NULL, 1),
(24, 'Mr.KARAN MANE', NULL, ' 8965423651', '-', 'test@gmail.com', 'Dhayari123', NULL, 1),
(25, 'Mrs.PRIYA SATPUTE', NULL, ' 8954758695', '-', '', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', NULL, 1),
(26, 'Mr.MEENAL KHARE', NULL, ' 7895864859', '-', 'meenal@infotonix-test6.com', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL, 1),
(27, 'Mr.MEENAL KHARE', NULL, ' 7895864859', '-', 'meenal@infotonix-test6.com', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customer_activity`
--

CREATE TABLE `tbl_customer_activity` (
  `activity_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `activity_title` varchar(255) NOT NULL,
  `feedback` varchar(255) NOT NULL,
  `activity_by` int(11) NOT NULL,
  `activity_date` date NOT NULL,
  `activity_time` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_customer_activity`
--

INSERT INTO `tbl_customer_activity` (`activity_id`, `customer_id`, `activity_title`, `feedback`, `activity_by`, `activity_date`, `activity_time`) VALUES
(1, 1, 'follow up', 'not attend', 30, '2025-08-04', '03 : 03'),
(2, 7, 'call', 'Not good', 30, '2025-09-09', '04 : 06'),
(3, 10, 'customer activity call', 'very good', 30, '2025-10-08', '04 : 06'),
(4, 16, 'follow up', 'Not good', 30, '2025-11-04', '08 : 08'),
(5, 17, 'backup call', 'gg', 30, '2025-11-05', '08 : 04');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customer_mail`
--

CREATE TABLE `tbl_customer_mail` (
  `customer_mail_id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `mail_date` date NOT NULL,
  `mail_subject` varchar(255) NOT NULL,
  `mail_body` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customer_todo`
--

CREATE TABLE `tbl_customer_todo` (
  `cust_todo_id` int(11) NOT NULL,
  `customer_site_id` int(11) NOT NULL,
  `user` int(11) NOT NULL,
  `purpose` varchar(255) NOT NULL,
  `todo_date` date NOT NULL,
  `time` varchar(255) NOT NULL,
  `venue` varchar(255) NOT NULL,
  `activity_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_customer_todo`
--

INSERT INTO `tbl_customer_todo` (`cust_todo_id`, `customer_site_id`, `user`, `purpose`, `todo_date`, `time`, `venue`, `activity_id`) VALUES
(1, 1, 1, 'First Demo of Software', '2025-05-05', '02:02:00', 'Pune', NULL),
(2, 2, 2, 'service discussion', '2025-09-01', '04:06:00', 'Virtual', NULL),
(3, 3, 3, 'service', '2025-11-24', '03:02:00', 'Wagholi', NULL),
(4, 4, 3, 'First Demo of Software', '2025-11-10', '04:02:00', 'pune', NULL),
(5, 5, 4, 'second Demo of Software', '2025-11-25', '05:11:00', 'Virtual', NULL),
(6, 3, 4, 'vgib', '2025-11-12', '05:05:00', 'in place', NULL),
(7, 5, 4, 'ertwer', '2025-11-21', '06:05:00', 'dfghd', NULL),
(8, 5, 5, 'asdf', '2025-11-25', '06:06:00', 'asdasd', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_dbg_calculation`
--

CREATE TABLE `tbl_dbg_calculation` (
  `dbg_id` int(11) NOT NULL,
  `dbg_calculation` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_dbg_calculation`
--

INSERT INTO `tbl_dbg_calculation` (`dbg_id`, `dbg_calculation`) VALUES
(1, '1150'),
(2, '1500 mm');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_document_master`
--

CREATE TABLE `tbl_document_master` (
  `document_id` int(11) NOT NULL,
  `document_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_document_master`
--

INSERT INTO `tbl_document_master` (`document_id`, `document_name`) VALUES
(1, 'Adhar Card'),
(2, 'A1 form'),
(3, 'B1 Form'),
(4, 'B17 Form'),
(5, 'Pan Card'),
(6, 'Experience Letter');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_drive_capacity`
--

CREATE TABLE `tbl_drive_capacity` (
  `drive_capacity_id` int(11) NOT NULL,
  `drive_capacity` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_drive_capacity`
--

INSERT INTO `tbl_drive_capacity` (`drive_capacity_id`, `drive_capacity`) VALUES
(1, '3.7 kw/5 hp');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_drive_make`
--

CREATE TABLE `tbl_drive_make` (
  `drive_make_id` int(11) NOT NULL,
  `drive_make` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_drive_make`
--

INSERT INTO `tbl_drive_make` (`drive_make_id`, `drive_make`) VALUES
(1, 'Fuji');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employee`
--

CREATE TABLE `tbl_employee` (
  `employee_id` int(11) NOT NULL,
  `employee_name` varchar(255) NOT NULL,
  `contact_number` varchar(255) NOT NULL,
  `email_id` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `dob` date NOT NULL,
  `joining_date` date NOT NULL,
  `role_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `emp_photo` varchar(255) NOT NULL,
  `active` tinyint(4) NOT NULL,
  `employee_code` varchar(255) NOT NULL,
  `employee_sign` blob
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_employee`
--

INSERT INTO `tbl_employee` (`employee_id`, `employee_name`, `contact_number`, `email_id`, `address`, `dob`, `joining_date`, `role_id`, `username`, `password`, `emp_photo`, `active`, `employee_code`, `employee_sign`) VALUES
(1, 'Owner\r\n', '9876543210', 'owner@test.com', 'India', '1999-01-01', '2020-01-01', 1, 'admin', 'admin@123', '', 1, 'emp-1', NULL),
(2, 'Kedar', '0987654321', 'kedar.nexa@test.com', 'Pune', '2000-01-01', '2024-07-01', 9, 'kedar', 'kedar123', '', 1, 'emp-2', NULL),
(3, 'ram', '9999955555', 'test@gmail.com', 'Pune', '2000-01-01', '2025-07-01', 6, 'ram', 'ram@1234', '', 1, 'emp-3', NULL),
(4, 'pooja', '8965234152', 'test23@gmail.com', 'dhayari', '2021-11-17', '2025-11-12', 14, 'pooja', 'admin@123', '', 1, 'FT-50', NULL),
(5, 'sajal', '9021364505', 'sajalnexa@gmail.com', 'pune', '2007-11-06', '2025-09-01', 5, 'ft5', 'admin123', '', 1, 'EMP001', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_enquiry`
--

CREATE TABLE `tbl_enquiry` (
  `enquiry_id` int(11) NOT NULL,
  `enq_date` datetime NOT NULL,
  `lead_id` int(11) NOT NULL,
  `type_of_lift` int(100) NOT NULL,
  `lift_type` int(100) NOT NULL,
  `cabin_type` varchar(255) NOT NULL,
  `no_of_lift` varchar(255) NOT NULL,
  `capacity_term` varchar(255) NOT NULL,
  `person_capacity` varchar(255) NOT NULL,
  `kg_capacity` varchar(255) NOT NULL,
  `no_of_stops` varchar(255) NOT NULL,
  `no_of_openings` varchar(255) NOT NULL,
  `no_of_floors` varchar(255) NOT NULL,
  `park_floor` varchar(255) NOT NULL,
  `floors_designations` varchar(255) NOT NULL,
  `req_machine_room` varchar(255) NOT NULL,
  `shafts_width` varchar(255) NOT NULL,
  `shafts_depth` varchar(255) NOT NULL,
  `project_rate` varchar(255) NOT NULL,
  `project_stage` varchar(255) NOT NULL,
  `build_type` varchar(255) NOT NULL,
  `req_machine_width` varchar(255) NOT NULL,
  `req_machine_depth` varchar(255) NOT NULL,
  `car_internal_width` varchar(255) NOT NULL,
  `car_internal_depth` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_enquiry`
--

INSERT INTO `tbl_enquiry` (`enquiry_id`, `enq_date`, `lead_id`, `type_of_lift`, `lift_type`, `cabin_type`, `no_of_lift`, `capacity_term`, `person_capacity`, `kg_capacity`, `no_of_stops`, `no_of_openings`, `no_of_floors`, `park_floor`, `floors_designations`, `req_machine_room`, `shafts_width`, `shafts_depth`, `project_rate`, `project_stage`, `build_type`, `req_machine_width`, `req_machine_depth`, `car_internal_width`, `car_internal_depth`) VALUES
(1, '2025-07-21 08:52:13', 1, 1, 1, '1', '2', 'in_person', '06 Persons/408 Kg.', '', '8', '8', '8', '', 'G+7', 'MACHINE ROOM', '', '', '', 'Slab 2', '', '', '', '', ''),
(2, '2025-08-20 06:56:31', 2, 1, 2, '1', '3', 'in_person', '05 Persons/340 Kg.', '', '9', '9', '9', '', 'G+8', 'MACHINE ROOM', '1600', '1400', 'MEDIUM', 'Slab 5', 'RESIDENTIAL', '', '', '', ''),
(3, '2025-08-20 06:58:03', 3, 1, 1, '1', '12', 'in_person', '08 Persons/544 Kg.', '', '13', '13', '13', '', 'G+12', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(4, '2025-11-03 04:04:59', 4, 1, 1, '6', '4', 'in_person', '04 Persons/272 Kg.', '', '7', '7', '7', '', 'G+6', 'MACHINE ROOM', '1600', '1100', 'LOW', '7', 'RESIDENTIAL', '3100', '3600', '1100', '700'),
(5, '2025-11-05 03:04:45', 5, 1, 1, '13', '4', 'in_person', '04 Persons/272 Kg.', '', '4', '4', '4', '', 'G+3', 'MACHINE ROOM LESS', '1600', '1100', 'LOW', '4', 'COMMERCIAL', '3100', '3600', '1100', '700'),
(6, '2025-11-05 03:14:31', 6, 2, 2, '6', '5', 'in_person', '04 Persons/272 Kg.', '', '6', '6', '6', '', 'G+5', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(7, '2025-11-11 10:12:42', 5, 3, 1, '1', '1', 'in_person', '04 Persons/272 Kg.', '', '4', '4', '4', '', 'G+3', 'MACHINE ROOM', '1600', '1100', 'LOW', '4', 'COMMERCIAL', '3100', '3600', '1100', '700'),
(8, '2025-11-13 12:43:07', 7, 2, 2, '7', '3', 'in_person', '08 Persons/544 Kg.', '', '7', '7', '7', '', 'G+6', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(9, '2025-11-18 11:48:44', 13, 1, 1, '13', '18', 'in_person', '25 Persons/1700 Kg.', '', '18', '18', '18', '', 'G+17', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(10, '2025-11-18 11:50:01', 15, 2, 2, '11', '17', 'in_kg', '', '1500', '16', '16', '16', '', 'G+15', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(11, '2025-11-18 11:50:44', 17, 3, 2, '9', '17', 'in_person', '15 Persons/1020 Kg.', '', '14', '14', '14', '', 'G+13', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(12, '2025-11-18 11:51:36', 15, 2, 2, '11', '7', 'in_person', '15 Persons/1020 Kg.', '', '5', '5', '5', '', 'G+4', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(13, '2025-11-18 11:52:16', 6, 1, 1, '14', '15', 'in_kg', '', '750', '13', '13', '13', '', 'G+12', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(14, '2025-11-18 12:09:07', 12, 1, 1, '13', '18', 'in_person', '30 Persons/2040 Kg.', '', '17', '17', '17', '', 'G+16', 'MACHINE ROOM', '2600', '2500', 'LOW', '17', 'COMMERCIAL', '4200', '5000', '2100', '1800'),
(15, '2025-11-18 12:09:59', 11, 2, 2, '13', '14', 'in_person', '25 Persons/1700 Kg.', '', '15', '15', '15', '', 'G+14', 'MACHINE ROOM LESS', '2600', '2500', 'MEDIUM', '15', 'RESIDENTIAL', '4200', '5000', '2100', '1800'),
(16, '2025-11-18 12:11:30', 9, 3, 1, '7', '12', 'in_kg', '', '2500', '17', '17', '17', '', 'G+16', 'MACHINE ROOM', '7455', '8599', 'MEDIUM', '17', 'HOSPITAL', '', '', '', ''),
(17, '2025-11-18 12:12:37', 9, 2, 2, '11', '7', 'in_person', '08 Persons/544 Kg.', '', '11', '11', '11', '', 'G+10', 'MACHINE ROOM', '1800', '1550', 'LOW', '11', 'INDUSTRIAL', '3300', '4050', '1300', '1100'),
(18, '2025-11-18 12:17:04', 8, 3, 1, '14', '18', 'in_person', '30 Persons/2040 Kg.', '', '17', '17', '17', '', 'G+16', 'MACHINE ROOM', '2600', '2500', 'HIGH', '17', 'HOSPITAL', '4200', '5000', '2100', '1800'),
(19, '2025-11-18 12:19:08', 10, 2, 1, '14', '6', 'in_kg', '', '500', '5', '5', '5', '', 'G+4', 'MACHINE ROOM LESS', '855', '795', 'MEDIUM', '5', 'RESIDENTIAL', '', '', '', ''),
(20, '2025-11-18 01:04:13', 8, 2, 1, '14', '10', 'in_person', '15 Persons/1020 Kg.', '', '16', '16', '16', '', 'G+15', 'MACHINE ROOM', '2500', '2100', 'MEDIUM', '16', 'RESIDENTIAL', '4000', '4600', '2000', '1300'),
(21, '2025-11-18 01:06:09', 8, 2, 2, '14', '16', 'in_kg', '', '1000', '15', '15', '15', '', 'G+14', 'MACHINE ROOM LESS', '4500', '5000', 'MEDIUM', '15', 'RESIDENTIAL', '', '', '', ''),
(22, '2025-11-18 01:07:47', 8, 2, 1, '13', '17', 'in_kg', '', '1000', '14', '14', '14', '', 'G+13', 'MACHINE ROOM', '1200', '1000', 'MEDIUM', '14', 'RESIDENTIAL', '', '', '', ''),
(23, '2025-11-18 01:27:57', 18, 1, 1, '13', '16', 'in_kg', '', '1000', '10', '10', '10', '', 'G+9', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(24, '2025-11-18 01:31:10', 19, 2, 1, '13', '14', 'in_kg', '', '1000', '15', '15', '15', '', 'G+14', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(25, '2025-11-18 01:32:59', 23, 1, 1, '13', '20', 'in_kg', '', '1000', '13', '13', '13', '', 'G+12', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(26, '2025-11-18 01:34:30', 24, 2, 1, '13', '19', 'in_kg', '', '1000', '8', '8', '8', '', 'G+7', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(27, '2025-11-18 01:35:37', 25, 1, 2, '13', '16', 'in_kg', '', '1500', '13', '13', '13', '', 'G+12', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(28, '2025-11-18 01:37:53', 26, 2, 1, '13', '19', 'in_kg', '', '1500', '14', '14', '14', '', 'G+13', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(29, '2025-11-18 01:38:59', 27, 2, 1, '12', '13', 'in_person', '15 Persons/1020 Kg.', '', '14', '14', '14', '', 'G+13', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(30, '2025-11-18 01:44:27', 15, 2, 1, '13', '17', 'in_kg', '', '1500', '9', '9', '9', '', 'G+8', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(31, '2025-11-18 01:46:00', 13, 3, 2, '13', '16', 'in_kg', '', '1000', '12', '12', '12', '', 'G+11', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(32, '2025-11-18 01:48:41', 7, 2, 1, '14', '15', 'in_kg', '', '300', '11', '11', '11', '', 'G+10', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(33, '2025-11-18 01:53:52', 17, 2, 1, '13', '15', 'in_kg', '', '1000', '14', '14', '14', '', 'G+13', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(34, '2025-11-19 11:25:54', 28, 1, 1, '1', '3', 'in_person', '08 Persons/544 Kg.', '', '10', '10', '10', '', 'G+9', 'MACHINE ROOM', '1800', '1550', 'MEDIUM', '10', 'RESIDENTIAL', '3300', '4050', '1300', '1100'),
(35, '2025-11-19 03:33:09', 10, 1, 1, '13', '1', 'in_kg', '', '1000', '2', '2', '2', '', 'G+1', 'MACHINE ROOM', '2500', '2400', 'MEDIUM', '25', 'COMMERCIAL', '', '', '', ''),
(36, '2025-11-20 11:43:24', 29, 1, 1, '7', '1', 'in_person', '06 Persons/408 Kg.', '', '7', '7', '7', '', 'G+6', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(37, '2025-11-20 05:07:45', 30, 1, 1, '1', '1', 'in_person', '10 Persons/680 Kg.', '', '12', '12', '12', '', 'G+11', 'MACHINE ROOM', '1900', '2100', 'MEDIUM', '12', 'HOSPITAL', '3400', '4600', '1350', '1300'),
(38, '2025-11-20 05:59:04', 30, 1, 1, '1', '1', 'in_person', '10 Persons/680 Kg.', '', '10', '10', '10', '', 'G+8', 'MACHINE ROOM', '1900', '2100', 'MEDIUM', '10', 'HOSPITAL', '3400', '4600', '1350', '1300'),
(39, '2025-11-21 12:08:22', 29, 1, 1, '1', '1', 'in_person', '10 Persons/680 Kg.', '', '10', '10', '10', '', 'G+8', 'MACHINE ROOM', '', '', '', '', '', '', '', '', ''),
(40, '2025-11-21 12:19:14', 31, 1, 1, '1', '1', 'in_person', '10 Persons/680 Kg.', '', '10', '10', '10', '', 'G+8', 'MACHINE ROOM', '1900', '2100', 'HIGH', '25', 'HOSPITAL', '3400', '4600', '1350', '1300'),
(41, '2025-11-21 11:35:51', 17, 2, 1, '1', '7', 'in_kg', '', '1500', '14', '14', '14', '', 'G+13', 'MACHINE ROOM LESS', '', '', '', '', '', '', '', '', ''),
(42, '2025-11-21 04:49:19', 32, 1, 1, '1', '1', 'in_person', '08 Persons/544 Kg.', '', '10', '10', '10', '', 'G+9', 'MACHINE ROOM', '1900', '2100', 'HIGH', '25', 'RESIDENTIAL', '3300', '4050', '1300', '1100'),
(43, '2025-11-22 12:23:09', 33, 1, 1, '8', '1', 'in_person', '04 Persons/272 Kg.', '', '5', '5', '5', '', 'G+4', 'MACHINE ROOM', '', '', '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_fastener`
--

CREATE TABLE `tbl_fastener` (
  `id` int(100) NOT NULL,
  `fastener_name` varchar(255) NOT NULL,
  `floors` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_fastener`
--

INSERT INTO `tbl_fastener` (`id`, `fastener_name`, `floors`, `prize`) VALUES
(1, 'HARDWARE WITH FASTNER For G+1', 'G+1', 4000),
(2, 'HARDWARE WITH FASTNER For G+2', 'G+2', 5500),
(3, 'HARDWARE WITH FASTNER For G+3', 'G+3', 7000),
(4, 'HARDWARE WITH FASTNER For G+4', 'G+4', 8500),
(5, 'HARDWARE WITH FASTNER For G+5', 'G+5', 10000),
(6, 'HARDWARE WITH FASTNER For G+6', 'G+6', 11500),
(7, 'HARDWARE WITH FASTNER For G+7', 'G+7', 13000),
(8, 'HARDWARE WITH FASTNER For G+8', 'G+8', 14500),
(9, 'HARDWARE WITH FASTNER For G+9', 'G+9', 16000),
(10, 'HARDWARE WITH FASTNER For G+10', 'G+10', 17500),
(11, 'HARDWARE WITH FASTNER For G+11', 'G+11', 19000),
(12, 'HARDWARE WITH FASTNER For G+12', 'G+12', 20500),
(13, 'HARDWARE WITH FASTNER For G+13', 'G+13', 22000),
(14, 'HARDWARE WITH FASTNER For G+14', 'G+14', 23500),
(15, 'HARDWARE WITH FASTNER For G+15', 'G+15', 25000),
(16, 'HARDWARE WITH FASTNER For G+16', 'G+16', 26500),
(17, 'HARDWARE WITH FASTNER For G+17', 'G+17', 28000),
(18, 'HARDWARE WITH FASTNER For G+18', 'G+18', 29500),
(19, 'HARDWARE WITH FASTNER For G+19', 'G+19', 31000),
(20, 'HARDWARE WITH FASTNER For G+20', 'G+20', 32500),
(21, 'HARDWARE WITH FASTNER For G+21', 'G+21', 34000),
(22, 'HARDWARE WITH FASTNER For G+22', 'G+22', 35500),
(23, 'HARDWARE WITH FASTNER For G+23', 'G+23', 37000),
(24, 'HARDWARE WITH FASTNER For G+24', 'G+24', 38500),
(25, 'HARDWARE WITH FASTNER For G+25', 'G+25', 40000),
(49, 'HARDWARE WITH FASTNER For G+26', 'G+26', 41500),
(50, 'HARDWARE WITH FASTNER For G+27', 'G+27', 43000),
(51, 'HARDWARE WITH FASTNER For G+28', 'G+28', 44500),
(52, 'HARDWARE WITH FASTNER For G+29', 'G+29', 46000),
(53, 'HARDWARE WITH FASTNER For G+30', 'G+30', 47500);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_generated_boq`
--

CREATE TABLE `tbl_generated_boq` (
  `generate_boq_id` int(11) NOT NULL,
  `quatation_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_governor_rope`
--

CREATE TABLE `tbl_governor_rope` (
  `id` int(100) NOT NULL,
  `governor_name` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL,
  `floor` varchar(255) NOT NULL,
  `quantity` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_governor_rope`
--

INSERT INTO `tbl_governor_rope` (`id`, `governor_name`, `prize`, `floor`, `quantity`) VALUES
(65, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+1', 1625, 'G+1', '20 mts'),
(66, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+2', 2275, 'G+2', '28 mts'),
(67, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+3', 2600, 'G+3', '32 mts'),
(68, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+4', 3250, 'G+4', '40 mts'),
(69, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+5', 3738, 'G+5', '46 mts\n'),
(70, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+6', 4225, 'G+6', '52 mts'),
(71, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+7', 4713, 'G+7', '58 mts'),
(72, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+8', 5200, 'G+8', '64 mts'),
(73, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+9', 5688, 'G+9', '70 mts'),
(74, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+10', 6094, 'G+10', '75 mts'),
(75, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+11', 6500, 'G+11', '80 mts'),
(76, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+12', 6988, 'G+12', '86 mts'),
(77, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+13', 7475, 'G+13', '92 mts'),
(78, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+14', 7963, 'G+14', '98 mts'),
(79, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+15', 8450, 'G+15', '104 mts'),
(80, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+16', 8938, 'G+16', '110 mts'),
(81, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+17', 9425, 'G+17', '116 mts'),
(82, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+18', 9913, 'G+18', '122 mts'),
(83, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+19', 10400, 'G+19', '128 mts'),
(84, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+20', 10888, 'G+20', '134 mts'),
(85, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+21', 11375, 'G+21', '140 mts'),
(86, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+22', 11863, 'G+22', '146 mts'),
(87, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+23', 12350, 'G+23', '152 mts'),
(88, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+24', 12838, 'G+24', '158 mts'),
(89, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+25', 13325, 'G+25', '164 mts'),
(90, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+26', 13813, 'G+26', '170 mts'),
(91, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+27', 14300, 'G+27', '176 mts'),
(92, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+28', 14788, 'G+28', '182 mts'),
(93, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+29', 15275, 'G+29', '188 mts'),
(94, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+30', 15763, 'G+30', '194 mts');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_guide_rail`
--

CREATE TABLE `tbl_guide_rail` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_harnes`
--

CREATE TABLE `tbl_harnes` (
  `harnes_id` int(100) NOT NULL,
  `harnes_name` varchar(255) DEFAULT NULL,
  `harnes_prize` int(11) NOT NULL,
  `floors` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_harnes`
--

INSERT INTO `tbl_harnes` (`harnes_id`, `harnes_name`, `harnes_prize`, `floors`) VALUES
(1, 'WIRING PLUGABLE HARNES FOR G+1', 13750, 'G+1'),
(2, 'WIRING PLUGABLE HARNES FOR G+2', 15625, 'G+2'),
(3, 'WIRING PLUGABLE HARNES FOR G+3', 15625, 'G+3'),
(4, 'WIRING PLUGABLE HARNES FOR G+4', 16875, 'G+4'),
(5, 'WIRING PLUGABLE HARNES FOR G+5', 19375, 'G+5'),
(6, 'WIRING PLUGABLE HARNES FOR G+6', 21875, 'G+6'),
(7, 'WIRING PLUGABLE HARNES FOR G+7', 24375, 'G+7'),
(8, 'WIRING PLUGABLE HARNES FOR G+8', 26875, 'G+8'),
(9, 'WIRING PLUGABLE HARNES FOR G+9', 29375, 'G+9'),
(10, 'WIRING PLUGABLE HARNES FOR G+10', 31875, 'G+10'),
(11, 'WIRING PLUGABLE HARNES FOR G+11', 34375, 'G+11'),
(12, 'WIRING PLUGABLE HARNES FOR G+12', 36875, 'G+12'),
(13, 'WIRING PLUGABLE HARNES FOR G+13', 39375, 'G+13'),
(14, 'WIRING PLUGABLE HARNES FOR G+14', 41875, 'G+14'),
(15, 'WIRING PLUGABLE HARNES FOR G+15', 44375, 'G+15'),
(16, 'WIRING PLUGABLE HARNES FOR G+16', 46875, 'G+16'),
(17, 'WIRING PLUGABLE HARNES FOR G+17', 49375, 'G+17'),
(18, 'WIRING PLUGABLE HARNES FOR G+18', 51875, 'G+18'),
(19, 'WIRING PLUGABLE HARNES FOR G+19', 54375, 'G+19'),
(20, 'WIRING PLUGABLE HARNES FOR G+20', 56875, 'G+20'),
(21, 'WIRING PLUGABLE HARNES FOR G+21', 59375, 'G+21'),
(22, 'WIRING PLUGABLE HARNES FOR G+22', 61875, 'G+22'),
(23, 'WIRING PLUGABLE HARNES FOR G+23', 64375, 'G+23'),
(24, 'WIRING PLUGABLE HARNES FOR G+24', 66875, 'G+24'),
(25, 'WIRING PLUGABLE HARNES FOR G+25', 69375, 'G+25'),
(26, 'WIRING PLUGABLE HARNES FOR G+26', 71875, 'G+26'),
(27, 'WIRING PLUGABLE HARNES FOR G+27', 74375, 'G+27'),
(28, 'WIRING PLUGABLE HARNES FOR G+28', 76875, 'G+28'),
(29, 'WIRING PLUGABLE HARNES FOR G+29', 79375, 'G+29'),
(30, 'WIRING PLUGABLE HARNES FOR G+30', 81875, 'G+30');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_imperforate`
--

CREATE TABLE `tbl_imperforate` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_invoice`
--

CREATE TABLE `tbl_invoice` (
  `invoice_id` int(11) NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `invoice_date` date NOT NULL,
  `job_no` int(11) NOT NULL,
  `desc_of_service` text,
  `sac_code` varchar(255) NOT NULL,
  `base_amt` decimal(10,2) NOT NULL,
  `cgst_amt` decimal(10,2) NOT NULL,
  `sgst_amt` decimal(10,2) NOT NULL,
  `total_amt` decimal(10,2) NOT NULL,
  `pay_for` varchar(255) NOT NULL,
  `is_cleared` tinyint(4) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_invoice`
--

INSERT INTO `tbl_invoice` (`invoice_id`, `invoice_no`, `invoice_date`, `job_no`, `desc_of_service`, `sac_code`, `base_amt`, `cgst_amt`, `sgst_amt`, `total_amt`, `pay_for`, `is_cleared`) VALUES
(1, '001', '2025-11-18', 1, NULL, '9954', 2446.19, 220.16, 220.16, 2887.00, '', 1),
(2, '002', '2025-11-04', 2, NULL, '9954', 1035.59, 93.20, 93.20, 1222.00, '', 1),
(3, '003', '2025-11-18', 2, NULL, '9954', 611.86, 55.07, 55.07, 722.00, '', 0),
(4, '004', '2025-11-21', 1, NULL, '9954', 423728.81, 38135.59, 38135.59, 500000.00, '', 1),
(5, '005', '2025-11-21', 7, NULL, '9954', 2478447.46, 223060.27, 223060.27, 2924568.00, '', 0),
(6, '006', '2025-11-21', 4, NULL, '9954', 310625.42, 27956.29, 27956.29, 366538.00, '', 0),
(7, '007', '2025-11-21', 3, NULL, '9954', 1190000.00, 107100.00, 107100.00, 1404200.00, '', 1),
(8, '008', '2025-11-21', 2, NULL, '9954', 355.93, 32.03, 32.03, 420.00, '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_job`
--

CREATE TABLE `tbl_job` (
  `job_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `quat_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `job_no` varchar(255) NOT NULL,
  `job_type` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `sales_executive_id` int(11) NOT NULL,
  `job_amount` varchar(255) NOT NULL,
  `deal_date` date NOT NULL,
  `job_lift_detail` varchar(255) NOT NULL,
  `job_status` varchar(255) NOT NULL,
  `is_handover` tinyint(4) NOT NULL,
  `handover_date` date NOT NULL,
  `pwd_status` varchar(255) NOT NULL,
  `pwd_act_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_job_activity`
--

CREATE TABLE `tbl_job_activity` (
  `job_activity_id` int(11) NOT NULL,
  `job_no` varchar(255) NOT NULL,
  `job_activity_type` int(11) NOT NULL,
  `activity_date` date NOT NULL,
  `activity_title` varchar(255) NOT NULL,
  `activity_description` text NOT NULL,
  `job_service` varchar(255) NOT NULL,
  `job_type_work` varchar(255) NOT NULL,
  `job_activity_by` varchar(255) NOT NULL,
  `remark` text NOT NULL,
  `mail_sent` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_job_activity`
--

INSERT INTO `tbl_job_activity` (`job_activity_id`, `job_no`, `job_activity_type`, `activity_date`, `activity_title`, `activity_description`, `job_service`, `job_type_work`, `job_activity_by`, `remark`, `mail_sent`) VALUES
(1, '1', 4, '2025-11-18', 'Lift install', 'a', '', '', 'ram', 'lift done', NULL),
(2, '1', 3, '2025-11-18', 'small issue', 'gib', '', '', 'Kedar', 'done', NULL),
(3, '3', 4, '2025-11-18', 'title lift install', 'lift done', '', '', 'Owner\r\n', 'installled', NULL),
(4, '1', 2, '2025-11-04', 'breakdown', 'done', '', 'light', 'Kedar', 'done', NULL),
(5, '1', 3, '2025-11-12', 'repair', 'done', '', '', 'Kedar', 'done', NULL),
(6, '2', 2, '2025-10-06', 'breakdown', 'done', '', 'breakdowc', 'pooja', 'done', NULL),
(7, '2', 3, '2025-10-24', 'repair', 'done', '', '', 'pooja', 'done', NULL),
(8, '2', 4, '2025-09-09', 'new lift installed', 'done', '', '', 'pooja', 'done', NULL),
(9, '4', 2, '2025-11-21', 'breakdown', 'done', '', 'breakdown', 'ram', 'done', NULL),
(10, '4', 3, '2025-11-03', 'reapir', 'done', '', '', 'ram', 'done', NULL),
(11, '4', 4, '2025-05-19', 'new lift installed', 'done', '', '', 'sajal', 'done', NULL),
(12, '7', 2, '2025-10-06', 'breakdown', 'done', '', 'breakdown', 'ram', 'done', NULL),
(13, '7', 3, '2025-10-06', 'reapir', 'done', '', '', 'ram', 'done', NULL),
(14, '7', 4, '2025-03-17', 'installed new lift', 'done', '', '', 'ram', 'done', NULL),
(15, '5', 2, '2025-11-21', 'breakdown', 'done', '', 'breakwon', 'ram', 'done', NULL),
(16, '5', 4, '2024-09-17', 'new lift installed', 'done', '', '', 'ram', 'done', NULL),
(17, '5', 3, '2025-03-11', 'repair', 'done', '', '', 'ram', 'done', NULL),
(18, '3', 3, '2025-11-04', 'reapir', 'repair', '', '', 'sajal', 'done', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_job_activity_type`
--

CREATE TABLE `tbl_job_activity_type` (
  `job_activity_type_id` int(11) NOT NULL,
  `job_activity_type` varchar(255) NOT NULL,
  `type` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_job_activity_type`
--

INSERT INTO `tbl_job_activity_type` (`job_activity_type_id`, `job_activity_type`, `type`) VALUES
(1, 'Service', '1'),
(2, 'Breakdown', '1'),
(3, 'Repair', '1'),
(4, 'Installation of lift', '2');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_job_payment`
--

CREATE TABLE `tbl_job_payment` (
  `payment_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `pay_for` varchar(255) NOT NULL,
  `payment_type` varchar(255) NOT NULL,
  `cheque_no` varchar(255) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `amount_paid` varchar(255) NOT NULL,
  `payment_cleared` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_job_payment`
--

INSERT INTO `tbl_job_payment` (`payment_id`, `job_id`, `payment_date`, `invoice_no`, `pay_for`, `payment_type`, `cheque_no`, `bank_name`, `branch_name`, `amount_paid`, `payment_cleared`) VALUES
(1, 1, '2025-11-21', '001', '', 'Cash', '', '', '', '28587.00', 'Yes'),
(2, 2, '2025-11-21', '002', '', 'Cash', '', '', '', '1222.00', 'Yes'),
(3, 3, '2025-11-18', '007', '', 'Cash', '', '', '', '1404200.00', 'Yes'),
(4, 2, '2025-11-19', '008', '', 'Cash', '', '', '', '420.00', 'Yes'),
(5, 1, '2025-09-16', '004', '', 'Cash', '', '', '', '4512320', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_landing_door_open_side`
--

CREATE TABLE `tbl_landing_door_open_side` (
  `door_open_id` int(11) NOT NULL,
  `door_open_side` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_landing_door_open_side`
--

INSERT INTO `tbl_landing_door_open_side` (`door_open_id`, `door_open_side`) VALUES
(1, 'Left Hand Opening'),
(2, 'Right Hand Opening');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_landing_door_subtype`
--

CREATE TABLE `tbl_landing_door_subtype` (
  `id` int(100) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `operator_type` int(11) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL,
  `main_door_type` int(11) NOT NULL,
  `size` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_landing_door_subtype`
--

INSERT INTO `tbl_landing_door_subtype` (`id`, `name`, `operator_type`, `prize`, `main_door_type`, `size`) VALUES
(1, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 600 CLEAR OPENING', 1, 6250, 1, 600),
(2, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 700 CLEAR OPENING', 1, 4375, 1, 700),
(3, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 800 CLEAR OPENING', 1, 4375, 1, 800),
(4, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 900 CLEAR OPENING', 1, 6250, 1, 900),
(5, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 1000 CLEAR OPENING', 1, 12500, 1, 1000),
(8, 'M.S.SWING MANUAL LANDING DOOR WITH DOOR FRAME 600 CLEAR OPENING', 1, 13438, 2, 600),
(9, 'M.S.SWING MANUAL LANDING DOOR WITH DOOR FRAME 700 CLEAR OPENING', 1, 13650, 2, 700),
(10, 'M.S.SWING MANUAL LANDING DOOR WITH DOOR FRAME 800 CLEAR OPENING', 1, 14550, 2, 800),
(11, 'IMPERFORATE MANUAL LANDING DOOR WITH DOOR FRAME 600 CLEAR OPENING', 1, 10000, 3, 600),
(12, 'IMPERFORATE MANUAL LANDING DOOR WITH DOOR FRAME 700 CLEAR OPENING', 1, 10625, 3, 700),
(13, 'IMPERFORATE MANUAL LANDING DOOR WITH DOOR FRAME 800 CLEAR OPENING', 1, 11875, 3, 800),
(14, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 600 CLEAR OPENING', 1, 13838, 4, 600),
(15, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 700 CLEAR OPENING', 1, 14775, 4, 700),
(16, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 800 CLEAR OPENING', 1, 15588, 4, 800),
(17, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 900 CLEAR OPENING', 1, 16400, 4, 900),
(18, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 600 CLEAR OPENING', 1, 27500, 5, 600),
(19, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 700 CLEAR OPENING', 1, 28913, 5, 700),
(20, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 800 CLEAR OPENING', 1, 30750, 5, 800),
(21, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 900 CLEAR OPENING', 1, 32588, 5, 900),
(22, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 600 CLEAR OPENING', 1, 16875, 6, 600),
(23, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 700 CLEAR OPENING', 1, 16875, 6, 700),
(24, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 800 CLEAR OPENING', 1, 16875, 6, 800),
(25, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 900 CLEAR OPENING', 1, 19375, 6, 900),
(26, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 600 CLEAR OPENING', 1, 29375, 7, 600),
(27, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 700 CLEAR OPENING', 1, 29375, 7, 700),
(28, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 800 CLEAR OPENING', 1, 30000, 7, 800),
(29, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR & DOOR FRAME IN 900 CLEAR OPENING', 1, 33125, 7, 900),
(30, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 700 CLEAR OPENING', 2, 17500, 8, 700),
(31, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 800 CLEAR OPENING', 2, 17500, 8, 800),
(32, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 900 CLEAR OPENING', 2, 21250, 8, 900),
(33, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 1000 CLEAR OPENING', 2, 29375, 8, 1000),
(34, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 1200 CLEAR OPENING', 2, 35000, 8, 1200),
(35, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 700 CLEAR OPENING', 2, 27000, 9, 700),
(36, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 800 CLEAR OPENING', 2, 27000, 9, 800),
(37, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 900 CLEAR OPENING', 2, 29375, 9, 900),
(38, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 1000 CLEAR OPENING', 2, 33750, 9, 1000),
(39, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION 1200 CLEAR OPENING', 2, 38750, 9, 1200),
(40, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 700 CLEAR OPENING', 2, 17500, 10, 700),
(41, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 800 CLEAR OPENING', 2, 17500, 10, 800),
(42, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 900 CLEAR OPENING', 2, 21250, 10, 900),
(43, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 1000 CLEAR OPENING', 2, 29000, 10, 1000),
(44, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 1200 CLEAR OPENING', 2, 35000, 10, 1200),
(45, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 700 CLEAR OPENING', 2, 25625, 11, 700),
(46, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 800 CLEAR OPENING', 2, 25625, 11, 800),
(47, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 900 CLEAR OPENING', 2, 29375, 11, 900),
(48, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 1000 CLEAR OPENING', 2, 33750, 11, 1000),
(49, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION 1200 CLEAR OPENING', 2, 38750, 11, 1200),
(50, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 700 CLEAR OPENING', 2, 35000, 12, 700),
(51, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 800 CLEAR OPENING', 2, 35000, 12, 800),
(52, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 900 CLEAR OPENING', 2, 36250, 12, 900),
(53, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1000 CLEAR OPENING', 2, 36250, 12, 1000),
(54, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1200 CLEAR OPENING', 2, 38750, 12, 1200),
(55, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 700 CLEAR OPENING', 2, 40000, 13, 700),
(56, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 800 CLEAR OPENING', 2, 40000, 13, 800),
(57, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 900 CLEAR OPENING', 2, 42500, 13, 900),
(58, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1000 CLEAR OPENING', 2, 43750, 13, 1000),
(59, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1200 CLEAR OPENING', 2, 46250, 13, 1200),
(60, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 700 CLEAR OPENING', 2, 35000, 14, 700),
(61, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 800 CLEAR OPENING', 2, 35000, 14, 800),
(62, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 900 CLEAR OPENING', 2, 36250, 14, 900),
(63, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1000 CLEAR OPENING', 2, 36250, 14, 1000),
(64, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1200 CLEAR OPENING', 2, 38750, 14, 1200),
(65, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 700 CLEAR OPENING', 2, 40000, 15, 700),
(66, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 800 CLEAR OPENING', 2, 40000, 15, 800),
(67, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 900 CLEAR OPENING', 2, 42500, 15, 900),
(68, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1000 CLEAR OPENING', 2, 43750, 15, 1000),
(69, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION GLASS DOOR 1200 CLEAR OPENING', 2, 46250, 15, 1200),
(70, 'M.S.AUTOMATIC CENTER OPENING 4 PANEL LANDING DOOR WITH SMALL VISSION 600 CLEAR OPENING', 2, 32500, 16, 600),
(71, 'S.S.AUTOMATIC CENTER OPENING 4 PANEL LANDING DOOR WITH SMALL VISSION 600 CLEAR OPENING', 2, 41250, 17, 600),
(72, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 1, 5000, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_landing_door_type`
--

CREATE TABLE `tbl_landing_door_type` (
  `door_type_id` int(100) NOT NULL,
  `door_type` varchar(255) NOT NULL,
  `operator_type` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_landing_door_type`
--

INSERT INTO `tbl_landing_door_type` (`door_type_id`, `door_type`, `operator_type`) VALUES
(1, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 1),
(2, 'M.S.SWING MANUAL LANDING DOOR', 1),
(3, 'IMPERFORATE MANUAL LANDING DOOR', 1),
(4, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION', 1),
(5, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION', 1),
(6, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR', 1),
(7, 'S.S.TELESCOPIC MANUAL LANDING DOOR WITH FULL VISION GLASS DOOR', 1),
(8, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION', 2),
(9, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH SMALL VISSION', 2),
(10, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION ', 2),
(11, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH SMALL VISSION ', 2),
(12, 'M.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION  GLASS DOOR', 2),
(13, 'S.S.AUTOMATIC TELESCOPIC OPENING LANDING DOOR WITH FULL VISSION  GLASS DOOR', 2),
(14, 'M.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION  GLASS DOOR', 2),
(15, 'S.S.AUTOMATIC CENTER OPENING LANDING DOOR WITH FULL VISSION  GLASS DOOR', 2),
(16, 'M.S.AUTOMATIC CENTER OPENING 4 PANEL LANDING DOOR', 2),
(17, 'S.S.AUTOMATIC CENTER OPENING 4 PANEL LANDING DOOR', 2),
(18, 'M S Collapsible Car Door', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_leads`
--

CREATE TABLE `tbl_leads` (
  `lead_id` int(11) NOT NULL,
  `lead_date` date NOT NULL,
  `lead_name` varchar(255) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `contact_person` varchar(255) NOT NULL,
  `email_id` varchar(255) NOT NULL,
  `contact_no` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `lead_type` varchar(255) NOT NULL,
  `lead_stage` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `reason` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lead_mail`
--

CREATE TABLE `tbl_lead_mail` (
  `lead_mail_id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `mail_date` date NOT NULL,
  `mail_subject` varchar(255) NOT NULL,
  `mail_body` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_lead_mail`
--

INSERT INTO `tbl_lead_mail` (`lead_mail_id`, `customer_name`, `mail_date`, `mail_subject`, `mail_body`) VALUES
(1, 'Mr.KEDAR MORE', '2025-07-23', 'Send Modernization Quotation For KEDAR INDUSTRIES site.', 'Quotation For Your Requirement for your prestigious project at KEDAR INDUSTRIES site.'),
(2, 'Mr.KEDAR MORE', '2025-07-23', 'Send Modernization Quotation For KEDAR INDUSTRIES site.', 'Quotation For Your Requirement for your prestigious project at KEDAR INDUSTRIES site.');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lead_management`
--

CREATE TABLE `tbl_lead_management` (
  `lead_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `activity_title` varchar(255) NOT NULL,
  `activity_type` varchar(255) NOT NULL,
  `person` varchar(255) NOT NULL,
  `actvity_date` date NOT NULL,
  `actvity_time` varchar(255) NOT NULL,
  `note` varchar(255) NOT NULL,
  `lead_stage` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lead_stage`
--

CREATE TABLE `tbl_lead_stage` (
  `stage_id` int(11) NOT NULL,
  `stage_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_lead_stage`
--

INSERT INTO `tbl_lead_stage` (`stage_id`, `stage_name`) VALUES
(1, 'Contact'),
(2, 'Negociation'),
(3, 'Agreement'),
(4, 'Closed'),
(5, 'Prospect');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lead_status`
--

CREATE TABLE `tbl_lead_status` (
  `lead_status_id` int(11) NOT NULL,
  `status_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_lead_status`
--

INSERT INTO `tbl_lead_status` (`lead_status_id`, `status_name`) VALUES
(1, 'Active'),
(2, 'Inactive'),
(3, 'Closed');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lift_capacity`
--

CREATE TABLE `tbl_lift_capacity` (
  `capacity_id` int(11) NOT NULL,
  `unit` varchar(255) NOT NULL,
  `capacity` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_lift_capacity`
--

INSERT INTO `tbl_lift_capacity` (`capacity_id`, `unit`, `capacity`) VALUES
(1, 'Person', '6'),
(2, 'Person', '10');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lift_type`
--

CREATE TABLE `tbl_lift_type` (
  `lift_type_id` int(11) NOT NULL,
  `lift_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lop`
--

CREATE TABLE `tbl_lop` (
  `id` int(100) NOT NULL,
  `lop_name` varchar(255) NOT NULL,
  `floors` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL,
  `lop_type` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_lop`
--

INSERT INTO `tbl_lop` (`id`, `lop_name`, `floors`, `prize`, `lop_type`) VALUES
(1, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+1', 'G+1', 3250, ''),
(2, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+2', 'G+2', 4875, ''),
(3, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+3', 'G+3', 6500, ''),
(4, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+4', 'G+4', 8125, ''),
(5, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+5', 'G+5', 9750, ''),
(6, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+6', 'G+6', 11375, ''),
(7, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+7', 'G+7', 13000, ''),
(8, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+8', 'G+8', 14625, ''),
(9, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+9', 'G+9', 16250, ''),
(10, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+10', 'G+10', 17875, ''),
(11, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+11', 'G+11', 19500, ''),
(12, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+12', 'G+12', 21125, ''),
(13, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+13', 'G+13', 22750, ''),
(14, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+14', 'G+14', 24375, ''),
(15, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+15', 'G+15', 26000, ''),
(16, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+16', 'G+16', 27625, ''),
(17, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+17', 'G+17', 29250, ''),
(18, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+18', 'G+18', 30875, ''),
(19, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+19', 'G+19', 32500, ''),
(20, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+20', 'G+20', 34125, ''),
(21, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+21', 'G+21', 35750, ''),
(22, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+22', 'G+22', 37375, ''),
(23, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+23', 'G+23', 39000, ''),
(24, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+24', 'G+24', 40625, ''),
(25, 'L.O.P WITH INDIAN SWITCH WITH SURFACE MOUNTED S.S. HAIRLINE FINISH FOR MANUAL LIFT G+25', 'G+25', 42250, ''),
(26, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+1', 'G+1', 6250, '1'),
(27, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+2', 'G+2', 9375, '1'),
(28, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+3', 'G+3', 12500, '1'),
(29, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+4', 'G+4', 15625, '1'),
(30, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+5', 'G+5', 18750, '1'),
(31, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+6', 'G+6', 21875, '1'),
(32, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+7', 'G+7', 25000, '1'),
(33, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+8', 'G+8', 28125, '1'),
(34, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+9', 'G+9', 31250, '1'),
(35, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+10', 'G+10', 34375, '1'),
(36, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+11', 'G+11', 37500, '1'),
(37, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+12', 'G+12', 40625, '1'),
(38, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+13', 'G+13', 43750, '1'),
(39, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+14', 'G+14', 46875, '1'),
(40, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+15', 'G+15', 50000, '1'),
(41, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+16', 'G+16', 53125, '1'),
(42, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+17', 'G+17', 56250, '1'),
(43, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+18', 'G+18', 59375, '1'),
(44, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+19', 'G+19', 62500, '1'),
(45, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+20', 'G+20', 65625, '1'),
(46, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+21', 'G+21', 68750, '1'),
(47, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+22', 'G+22', 71875, '1'),
(48, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+23', 'G+23', 75000, '1'),
(49, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+24', 'G+24', 78125, '1'),
(50, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+25', 'G+25', 81250, '1'),
(51, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+1', 'G+1', 7500, '2'),
(52, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+2', 'G+2', 11250, '2'),
(53, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+3', 'G+3', 15000, '2'),
(54, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+4', 'G+4', 18750, '2'),
(55, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+5', 'G+5', 22500, '2'),
(56, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+6', 'G+6', 26250, '2'),
(57, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+7', 'G+7', 30000, '2'),
(58, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+8', 'G+8', 33750, '2'),
(59, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+9', 'G+9', 37500, '2'),
(60, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+10', 'G+10', 41250, '2'),
(61, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+11', 'G+11', 45000, '2'),
(62, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+12', 'G+12', 48750, '2'),
(63, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+13', 'G+13', 52500, '2'),
(64, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+14', 'G+14', 56250, '2'),
(65, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+15', 'G+15', 60000, '2'),
(66, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+16', 'G+16', 63750, '2'),
(67, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+17', 'G+17', 67500, '2'),
(68, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+18', 'G+18', 71250, '2'),
(69, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+19', 'G+19', 75000, '2'),
(70, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+20', 'G+20', 78750, '2'),
(71, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+21', 'G+21', 82500, '2'),
(72, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+22', 'G+22', 86250, '2'),
(73, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+23', 'G+23', 90000, '2'),
(74, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+24', 'G+24', 93750, '2'),
(75, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+25', 'G+25', 97500, '2'),
(76, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+26', 'G+26', 84375, '1'),
(77, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+27', 'G+27', 87500, '1'),
(78, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+28', 'G+28', 90625, '1'),
(79, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+29', 'G+29', 93750, '1'),
(80, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+30', 'G+30', 96875, '1'),
(81, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+26', 'G+26', 101250, '2'),
(82, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+27', 'G+27', 105000, '2'),
(83, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+28', 'G+28', 108750, '2'),
(84, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+29', 'G+29', 112500, '2'),
(85, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED ACRYLIC FINISH FOR G+30', 'G+30', 116250, '2');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lop_main`
--

CREATE TABLE `tbl_lop_main` (
  `id` int(100) NOT NULL,
  `lop_name` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_lop_main`
--

INSERT INTO `tbl_lop_main` (`id`, `lop_name`) VALUES
(1, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH'),
(2, 'L.O.P WITH TOUCH SWITCH WITH SURFACE MOUNTED LINEN FINISH');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_machine_capacity`
--

CREATE TABLE `tbl_machine_capacity` (
  `machine_capacity_id` int(11) NOT NULL,
  `machine_capacity` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_machine_capacity`
--

INSERT INTO `tbl_machine_capacity` (`machine_capacity_id`, `machine_capacity`) VALUES
(1, '3.7 kw/5 hp'),
(2, '5.5 kw/5 hp');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_machine_room`
--

CREATE TABLE `tbl_machine_room` (
  `machine_room_id` int(11) NOT NULL,
  `req_machine_room` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_machine_room`
--

INSERT INTO `tbl_machine_room` (`machine_room_id`, `req_machine_room`) VALUES
(1, 'MACHINE ROOM'),
(2, 'MACHINE ROOM LESS'),
(3, 'Machine Room Elevator');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_machine_type`
--

CREATE TABLE `tbl_machine_type` (
  `machine_type_id` int(11) NOT NULL,
  `machine_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_machine_type`
--

INSERT INTO `tbl_machine_type` (`machine_type_id`, `machine_type`) VALUES
(1, 'Maxton');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_main_rope`
--

CREATE TABLE `tbl_main_rope` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_material_detail`
--

CREATE TABLE `tbl_material_detail` (
  `material_id` int(11) NOT NULL,
  `material_type` varchar(255) NOT NULL,
  `material_unit` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_material_detail`
--

INSERT INTO `tbl_material_detail` (`material_id`, `material_type`, `material_unit`, `rate`) VALUES
(1, 'Car Guide Rails', 'nos', '2310'),
(2, 'Counter Guide Rails', 'nos', '1320'),
(3, 'GP Bracket', 'no of entities', '260'),
(4, 'L-Bracket', 'no of entities', '180'),
(5, 'Car Guide Clip', 'no of entities', '32'),
(6, 'Counter Guide Clip', 'no of entities', '32'),
(7, 'Car Guiderail Fasteners', 'no of entities', '42'),
(8, 'CWT  Guiderail Fasteners', 'no of entities', '42'),
(9, 'E Packing', 'no of entities', '6'),
(10, 'Hardware', 'nos', '90'),
(11, 'GI Trough', 'nos', '280'),
(12, 'PVC Trough', 'nos', '180'),
(13, 'Car  Counterweight Frameset', 'nos', '2150'),
(14, 'MS Collapsible Door', 'nos', '3300'),
(15, 'Landing Operating Panel(LOP)', 'nos', '700'),
(16, 'Car Operating Panel(COP)', 'nos', '8500'),
(17, 'Left Hand Side Gate Lock', 'nos', '800'),
(18, 'Counterweight Block(41kgs)', 'nos', '697'),
(19, 'Usha Martin Rope(13mm)', 'mtrs', '97'),
(20, 'Usha Martin Rope(8mm)', 'mtrs', '54'),
(21, 'BullDog Grip Set', 'set', '1250'),
(22, 'Retiring Cam(Otis type)', 'nos', '3000'),
(23, 'Final Limit switch', 'nos', '400'),
(24, 'Reed Switch with Al Bracket', 'nos', '170'),
(25, 'Door Open Bell', 'nos', '390'),
(26, 'Car Gate Switch', 'nos', '450'),
(27, '12 core insulation cable', 'mtrs', '25'),
(28, 'Cabin Fan', 'nos', '1385'),
(29, 'MS Powder Coated', 'nos', '23500'),
(30, '16/98 wire coils', 'nos', '335'),
(31, 'Junction Box', 'nos', '600'),
(32, 'Maintenance Box', 'nos', '500'),
(33, '12 core traveling cable', 'mtrs', '77'),
(34, 'Motor Wire', 'mtrs', '27'),
(35, 'Cable Hanger', 'nos', '225'),
(36, 'Limit Switch Cut Cam', 'nos', '500'),
(37, 'Rubber Pad', 'nos', '80'),
(38, 'Magnet Round Pata', 'nos', '32'),
(39, 'Pencil Read', 'nos', '190'),
(40, 'Pit Switch', 'nos', '300'),
(41, 'Car Top Railing', 'nos', '1100'),
(42, 'Cabin Spot Light/Tubelight', 'nos', '300'),
(43, 'Adco AD009', 'nos', '20000'),
(44, 'Yashkawa', 'nos', '20000'),
(45, 'Kinjal', 'nos', '52500'),
(46, 'ARD', 'nos', '27000'),
(47, 'Overload Device', 'nos', '15000'),
(48, 'Adco AD007', 'nos', '15000'),
(49, 'Elecon', 'nos', '16000'),
(50, 'MS Swing Door', 'nos', '5500'),
(51, 'MS Imperforated Door', 'nos', '3900'),
(52, 'MSPC Telescopic Door', 'nos', '9500'),
(53, 'SS Telescopic Door', 'nos', '12500'),
(54, 'Accordion Door', 'nos', '5500'),
(55, 'MS Powder Coated with Mirror Panel', 'nos', '33500'),
(56, 'Stainless Steel Hairline Finish', 'nos', '35000'),
(57, 'Stainless Steel Finish With mirror Panel', 'nos', '45000'),
(58, 'Right Hand Side Gate Lock', 'nos', '800'),
(59, 'Cabin Blower', 'nos', '3500'),
(60, 'Monarch', 'nos', '33000'),
(61, 'SID', 'nos', '20000'),
(62, 'Fuji', 'nos', '20000'),
(63, 'Delta 7.5', 'nos', '22500'),
(64, 'LG', 'nos', '20000'),
(65, 'Mitshubishi', 'nos', '27000'),
(66, 'L & T', 'nos', '18000'),
(67, 'Crompton', 'nos', '18000'),
(68, 'Sharp 115', 'nos', '63000'),
(69, 'Sharp 125', 'nos', '66000'),
(70, 'Sharp MP61', 'nos', '66000'),
(71, 'Maxton', 'nos', '60000'),
(72, 'Montenory', 'nos', '79500'),
(73, 'Kama', 'nos', '63000'),
(74, 'Elecon', 'nos', '70000'),
(75, 'Power Backup', 'nos', '40000'),
(76, 'PVC Trough', '122', '500');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_material_mode`
--

CREATE TABLE `tbl_material_mode` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_material_mode`
--

INSERT INTO `tbl_material_mode` (`id`, `name`) VALUES
(1, 'Geared'),
(2, 'Gearless'),
(3, 'Hydralic'),
(4, 'DumpWaiter');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_model`
--

CREATE TABLE `tbl_model` (
  `model_id` int(11) NOT NULL,
  `model_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_model`
--

INSERT INTO `tbl_model` (`model_id`, `model_name`) VALUES
(1, '4000');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_modern_quot`
--

CREATE TABLE `tbl_modern_quot` (
  `modern_quot_id` int(11) NOT NULL,
  `quatation_no` varchar(255) NOT NULL,
  `quatation_date` date NOT NULL,
  `lead_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `note` text NOT NULL,
  `gst` int(11) NOT NULL,
  `work_period` varchar(255) NOT NULL,
  `amount` decimal(10,2) DEFAULT '0.00',
  `amount_with_gst` decimal(10,2) DEFAULT '0.00',
  `is_final` tinyint(4) NOT NULL,
  `quot_final_date` date NOT NULL,
  `gst_applicable` varchar(10) NOT NULL,
  `gst_percentage` decimal(5,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `gst_amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_modern_quot`
--

INSERT INTO `tbl_modern_quot` (`modern_quot_id`, `quatation_no`, `quatation_date`, `lead_id`, `job_id`, `note`, `gst`, `work_period`, `amount`, `amount_with_gst`, `is_final`, `quot_final_date`, `gst_applicable`, `gst_percentage`, `subtotal`, `gst_amount`) VALUES
(1, '1', '2025-07-22', 1, 1, 'test', 0, '3-5 Days', 2000.00, 2360.00, 1, '2025-07-23', 'yes', 0.00, 2000.00, 0.00),
(2, '2', '2025-07-22', 1, 1, 'test', 0, '5-7 Days', 5980.00, 5980.00, 1, '2025-11-18', '', 0.00, 0.00, 0.00),
(3, '3', '2025-11-18', 23, 23, '', 18, '7-10 Days', 674776.00, 796235.68, 1, '2025-11-18', '', 0.00, 0.00, 0.00),
(4, '4', '2025-11-18', 24, 24, '', 18, '1-3 Days', 36048.00, 42536.64, 1, '2025-11-18', '', 0.00, 0.00, 0.00),
(5, '5', '2025-11-18', 25, 25, '', 18, '5-7 Days', 18879.00, 22277.22, 1, '2025-11-18', '', 0.00, 0.00, 0.00),
(6, '6', '2025-11-18', 26, 26, '', 18, '10-15 Days', 85448.00, 100828.64, 1, '2025-11-18', '', 0.00, 0.00, 0.00),
(7, '7', '2025-11-18', 27, 27, '', 18, '3-5 Days', 16495.00, 19464.10, 0, '0000-00-00', '', 0.00, 0.00, 0.00),
(8, '8', '2025-11-21', 23, 23, '', 18, '5-7 Days', 37200.00, 43896.00, 1, '2025-11-21', '', 0.00, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_modern_quot_detail`
--

CREATE TABLE `tbl_modern_quot_detail` (
  `mod_quot_detail_id` int(11) NOT NULL,
  `mod_quot_id` int(11) NOT NULL,
  `material_name` varchar(255) NOT NULL,
  `hsn` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `guarantee` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_modern_quot_detail`
--

INSERT INTO `tbl_modern_quot_detail` (`mod_quot_detail_id`, `mod_quot_id`, `material_name`, `hsn`, `quantity`, `rate`, `amount`, `guarantee`) VALUES
(1, 1, 'Cargate Swich', '', 1, 2000.00, 2000.00, ''),
(2, 2, 'Cargate Swich', '', 2, 2000.00, 4000.00, ''),
(3, 2, 'Door Sensor (WECO)', '', 1, 1980.00, 1980.00, ''),
(4, 3, 'cabin', '', 1, 5000.00, 5000.00, ''),
(5, 3, 'door', '', 4, 150000.00, 600000.00, ''),
(6, 3, 'celling', '', 2, 34888.00, 69776.00, ''),
(7, 4, 'lights', '', 12, 3004.00, 36048.00, ''),
(8, 5, 'LED ', '', 3, 293.00, 879.00, ''),
(9, 5, 'control panel', '', 4, 4500.00, 18000.00, ''),
(10, 6, 'lift door', '', 22, 3884.00, 85448.00, ''),
(11, 7, 'infrared light', '', 5, 3299.00, 16495.00, ''),
(12, 8, 'door', '', 2, 5100.00, 10200.00, ''),
(13, 8, 'flooring', '', 5, 5400.00, 27000.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_mod_job`
--

CREATE TABLE `tbl_mod_job` (
  `job_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `job_no` varchar(255) NOT NULL,
  `job_type` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `sales_executive_id` int(11) NOT NULL,
  `job_amount` varchar(255) NOT NULL,
  `deal_date` date NOT NULL,
  `job_lift_detail` varchar(255) NOT NULL,
  `job_status` varchar(255) NOT NULL,
  `is_handover` tinyint(4) DEFAULT NULL,
  `handover_date` date DEFAULT NULL,
  `pwd_status` varchar(255) DEFAULT NULL,
  `pwd_act_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_mod_job_activity`
--

CREATE TABLE `tbl_mod_job_activity` (
  `job_activity_id` int(11) NOT NULL,
  `job_no` varchar(255) NOT NULL,
  `job_activity_type` int(11) NOT NULL,
  `activity_date` date NOT NULL,
  `activity_title` varchar(255) NOT NULL,
  `activity_description` text NOT NULL,
  `job_service` varchar(255) NOT NULL,
  `job_type_work` varchar(255) NOT NULL,
  `job_activity_by` varchar(255) NOT NULL,
  `remark` text NOT NULL,
  `mail_sent` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_mod_quot`
--

CREATE TABLE `tbl_mod_quot` (
  `mod_quot_id` int(11) NOT NULL,
  `quatation_no` varchar(255) NOT NULL,
  `quatation_date` date NOT NULL,
  `job_id` int(11) NOT NULL,
  `note` text NOT NULL,
  `gst` int(11) NOT NULL,
  `work_period` varchar(255) NOT NULL,
  `is_final` tinyint(4) DEFAULT NULL,
  `quot_final_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_mod_quot`
--

INSERT INTO `tbl_mod_quot` (`mod_quot_id`, `quatation_no`, `quatation_date`, `job_id`, `note`, `gst`, `work_period`, `is_final`, `quot_final_date`) VALUES
(1, '1', '2025-11-21', 1, '', 18, '20-30 Days', 1, '2025-11-21'),
(2, '2', '2025-11-21', 8, '', 16, '5-7 Days', NULL, NULL),
(3, '3', '2025-11-21', 2, '', 18, '20-30 Days', 1, '2025-11-21'),
(4, '4', '2025-11-21', 9, '', 18, '5-7 Days', 1, '2025-11-21'),
(5, '5', '2025-11-21', 11, '', 18, '20-30 Days', 1, '2025-11-21'),
(6, '6', '2025-11-21', 9, '', 18, '15-20 Days', 1, '2025-11-21');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_mod_quot_detail`
--

CREATE TABLE `tbl_mod_quot_detail` (
  `mod_quot_detail_id` int(11) NOT NULL,
  `mod_quot_id` int(11) NOT NULL,
  `material_name` varchar(255) NOT NULL,
  `hsn` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `guarantee` varchar(255) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_mod_quot_detail`
--

INSERT INTO `tbl_mod_quot_detail` (`mod_quot_detail_id`, `mod_quot_id`, `material_name`, `hsn`, `quantity`, `rate`, `amount`, `guarantee`) VALUES
(1, 1, 'MS Swing Door', '445', 3, 87545.00, 262635.00, '12'),
(2, 2, 'MSPC Telescopic Door', '', 5, 3452.00, 17260.00, '2'),
(3, 3, 'floor', '', 45, 23423.00, 1054035.00, '23'),
(4, 4, 'GI Trough', '', 3, 123123.00, 369369.00, '12'),
(5, 5, 'MS Swing Door', '23', 213, 123123.00, 26225199.00, '12'),
(6, 6, 'Accordion Door', '', 30, 2344.00, 70320.00, '12');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_motor_type`
--

CREATE TABLE `tbl_motor_type` (
  `motor_type_id` int(11) NOT NULL,
  `motor_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_motor_type`
--

INSERT INTO `tbl_motor_type` (`motor_type_id`, `motor_type`) VALUES
(1, 'test');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ms_swing`
--

CREATE TABLE `tbl_ms_swing` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ms_telephonic`
--

CREATE TABLE `tbl_ms_telephonic` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_new_counter_weight`
--

CREATE TABLE `tbl_new_counter_weight` (
  `id` int(11) NOT NULL,
  `new_counter_weight_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `passenger` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `quantity` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `prize` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `tbl_new_counter_weight`
--

INSERT INTO `tbl_new_counter_weight` (`id`, `new_counter_weight_name`, `passenger`, `quantity`, `prize`) VALUES
(1, 'COUNTER WEIGHT FOR 4 PASSENGER', '04 Persons/272 Kg.', '392 kg', 7350),
(2, 'COUNTER WEIGHT FOR 6 PASSENGER', '06 Persons/408 Kg.', '588 kg', 11025),
(3, 'COUNTER WEIGHT FOR 8 PASSENGER', '08 Persons/544 Kg.', '784 kg', 14700),
(4, 'COUNTER WEIGHT FOR 10 PASSENGER', '10 Persons/680 Kg.', '980 kg', 18375),
(5, 'COUNTER WEIGHT FOR 12 PASSENGER', '12 Persons/816 Kg.', '1176 kg', 22050),
(6, 'COUNTER WEIGHT FOR 13 PASSENGER', '13 Persons/884 Kg.', '1274 kg', 23888),
(7, 'COUNTER WEIGHT FOR 15 PASSENGER', '15 Persons/1020 Kg.', '1470 kg', 27563),
(8, 'COUNTER WEIGHT FOR 18 PASSENGER', '18 Persons/1224 Kg.', '1764 kg', 33075),
(9, 'COUNTER WEIGHT FOR 20 PASSENGER', '20 Persons/1360 Kg.', '1960 kg', 36750),
(10, 'COUNTER WEIGHT FOR 22 PASSENGER', '22 Persons/1496 Kg.', '2156 kg', 86240),
(11, 'COUNTER WEIGHT FOR 25 PASSENGER', '25 Persons/1700 Kg.', '2450 kg', 98000),
(12, 'COUNTER WEIGHT FOR 30 PASSENGER', '30 Persons/2040 Kg.', '2940 kg', 117600),
(15, 'COUNTER WEIGHT FOR 5 PASSENGER', '05 Persons/340 Kg. ', '392 kg', 7350);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_new_leads`
--

CREATE TABLE `tbl_new_leads` (
  `lead_id` int(11) NOT NULL,
  `lead_date` datetime NOT NULL,
  `activity_by` varchar(255) NOT NULL,
  `lead_source` varchar(255) NOT NULL,
  `lead_type` varchar(255) NOT NULL,
  `lead_company_name` varchar(255) NOT NULL,
  `salutations` varchar(255) NOT NULL,
  `salutations2` varchar(255) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `customer_name2` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `designation2` varchar(255) NOT NULL,
  `email_id` varchar(255) NOT NULL,
  `email_id2` varchar(255) NOT NULL,
  `country_code` varchar(255) NOT NULL,
  `contact_no` varchar(255) NOT NULL,
  `contact_no2` varchar(255) NOT NULL,
  `contact_no1` varchar(250) NOT NULL,
  `address` varchar(255) NOT NULL,
  `site_name` varchar(255) NOT NULL,
  `site_address` varchar(255) NOT NULL,
  `lead_stage` tinyint(4) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `is_send_quotation` int(11) DEFAULT NULL,
  `quatation_id` int(11) DEFAULT NULL,
  `amc_quatation_id` int(11) DEFAULT NULL,
  `mod_quot_id` int(11) DEFAULT NULL,
  `oncall_quot_id` int(11) DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `place` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_new_leads`
--

INSERT INTO `tbl_new_leads` (`lead_id`, `lead_date`, `activity_by`, `lead_source`, `lead_type`, `lead_company_name`, `salutations`, `salutations2`, `customer_name`, `customer_name2`, `designation`, `designation2`, `email_id`, `email_id2`, `country_code`, `contact_no`, `contact_no2`, `contact_no1`, `address`, `site_name`, `site_address`, `lead_stage`, `status`, `reason`, `is_send_quotation`, `quatation_id`, `amc_quatation_id`, `mod_quot_id`, `oncall_quot_id`, `expiry_date`, `place`) VALUES
(1, '2025-07-21 08:51:14', 'Owner', 'Indiamart', 'Modernization', 'KEDAR INDUSTRIES', 'Mr.', '', 'KEDAR MORE', '', 'Owner', '', 'kedar.nexa@gmail.com', '', '', '9999955555', '', '', 'Pune', 'KEDAR INDUSTRIES', 'Pune', 4, '1', '', NULL, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', 'Pune'),
(2, '2025-08-20 06:55:22', 'Owner', 'Indiamart', 'New Installation', 'DIPALI PVT', 'Mrs.', '', 'DIPALI', '', 'Partner', '', 'dipa@test.com', '', '', '12345', '', '', 'Mumbai', 'DIPALI PVT', 'Mumbai', 1, '1', '', NULL, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', 'Mumbai City'),
(3, '2025-08-20 06:57:41', 'Owner', 'Indiamart', 'AMC', 'TEST', 'Mr.', '', 'RAM', '', 'Owner', '', 'test@gmail.com', '', '', '9999955555', '', '', 'test', 'TEST', 'test', 1, NULL, NULL, 1, NULL, 1, NULL, NULL, NULL, 'Latur'),
(5, '2025-11-05 01:22:47', 'Kedar', '', 'New Installation', 'NEXA1', 'Mr.', '', 'SWARAJ PATIL', '', 'Owner', '', 'test@gmail.com', '', '', '78563654', '', '', 'Dhayari1', 'NEXA1', 'Dhayari1', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Akola'),
(6, '2025-11-05 03:12:35', 'ram', 'Referance', 'AMC', 'NEXA2', 'Mrs.', '', 'JANKI', '', 'Owner', '', 'test', '', '', '896542', '', '', 'Nexa3', 'NEXA2', 'Nexa3', 0, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, 'Pune'),
(7, '2025-11-13 12:42:23', 'Owner', 'Referance', 'AMC', 'SILVER NEST', 'Mrs.', 'Miss', 'Mrs.SAKSHI JADHAV', 'JANKI JADHAV', 'Partner', 'Partner', 'test@gmail.com', '', '', '8965478596', '9856321456', '', 'Dhayari', 'SILVER NEST', 'Dhayari', 1, NULL, NULL, 1, NULL, 11, NULL, NULL, NULL, 'Pune'),
(8, '2025-11-18 11:11:10', 'Owner', 'Referance', 'New Installation', 'NEXORA TECHNOLOGIES PVT. LTD.', 'Mr.', '', 'ROHAN KULKARNI', '', 'Owner', '', 'ohan@alphatechtest1.com', '', '', '9875584698', '', '', '22 Park Street, Mumbai, Maharashtra', 'NEXORA TECHNOLOGIES PVT. LTD.', '22 Park Street, Mumbai, Maharashtra', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mumbai Suburban'),
(9, '2025-11-18 11:13:19', 'Kedar', '', 'New Installation', 'NOVASOFT LABS', 'Mr.', '', 'PRIYA SHARMA', '', 'Architect', '', 'priya@novasofttest1.com', '', '', '8958654248', '', '', '18 MG Road, Pune, Maharashtra', 'NOVASOFT LABS', '18 MG Road, Pune, Maharashtra', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(10, '2025-11-18 11:14:42', 'Kedar', '', 'New Installation', 'PIXELWAVE SYSTEMS', 'Mr.', '', 'ARJUN KULKARNI', '', 'Site Supervisor', '', 'arjun@pixelwavetest1.com', '', '', '7845968542', '', '', '45 Ring Road, thane', 'PIXELWAVE SYSTEMS', '45 Ring Road, thane', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Thane'),
(11, '2025-11-18 11:16:13', 'Owner', 'Site Visit', 'New Installation', 'SKYONIX SOLUTIONS', 'Mrs.', '', 'PRIYA SATPUTE', '', 'Project Manager', '', 'priya@skyonix-test2.com', '', '', '89586858545', '', '', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', 'SKYONIX SOLUTIONS', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Nagpur'),
(12, '2025-11-18 11:17:12', 'ram', '', 'New Installation', 'NEXORA TECH PVT LTD', 'Mr.', '', 'ROHAN KALE', '', 'Chairman', '', '', '', '', '7868574458484848', '', '', 'Office 301, Baner Road, Baner, Pune, Maharashtra – 411045', 'NEXORA TECH PVT LTD', 'Office 301, Baner Road, Baner, Pune, Maharashtra – 411045', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(13, '2025-11-18 11:18:18', 'ram', '', 'AMC', 'SKYONIX SOLUTIONS', 'Mrs.', '', 'PRIYA SATPUTE', '', 'Owner', '', '', '', '', '8954758695', '', '', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', 'SKYONIX SOLUTIONS', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', 1, NULL, NULL, 1, NULL, 15, NULL, NULL, NULL, 'Nagpur'),
(14, '2025-08-12 00:00:00', 'pooja', 'Referance', 'AMC', 'VELTRON SYSTEMS', 'Mr.', '', 'AKSHAY BENDRE', '', 'Site Supervisor', '', 'akshay@veltron-test3.com', '', '', '7845986985', '', '', 'B-14, MIDC Industrial Area, Nashik, Maharashtra – 422010', 'VELTRON SYSTEMS', 'B-14, MIDC Industrial Area, Nashik, Maharashtra – 422010', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Nashik'),
(15, '2025-11-18 11:20:42', 'Kedar', 'Justdial', 'AMC', 'BLUEMARK SERVICES', 'Mrs.', '', 'SNEHA DONGRE', '', 'Owner', '', 'sneha@bluemark-test4.com', '', '', '8596858575', '', '', 'Palm Square, Andheri East, Mumbai, Maharashtra – 400069', 'BLUEMARK SERVICES', 'Palm Square, Andheri East, Mumbai, Maharashtra – 400069', 1, NULL, NULL, 1, NULL, 9, NULL, NULL, NULL, 'Mumbai Suburban'),
(16, '2025-02-05 00:00:00', 'Kedar', 'Justdial', 'AMC', 'TECHVANTA LABS', 'Mr.', '', 'KARAN JAGTAP', '', 'Secretary', '', 'prathamesh@cloudspire-test15.com', '', '', '8595685957', '', '', '22/3, Vishrantwadi, Pune, Maharashtra – 411015', 'TECHVANTA LABS', '22/3, Vishrantwadi, Pune, Maharashtra – 411015', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(17, '2025-05-18 00:00:00', 'pooja', 'Referance', 'AMC', 'INFOTONIX NETWORKS', 'Mr.', '', 'MEENAL KHARE', '', 'Architect', '', 'meenal@infotonix-test6.com', '', '', '7895864859', '', '', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', 'INFOTONIX NETWORKS', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', 1, NULL, NULL, 1, NULL, 16, NULL, NULL, NULL, 'Mumbai'),
(18, '2025-11-18 11:26:12', 'Kedar', 'Justdial', 'On Call', 'REDCUBE DIGITAL', 'Mr.', '', 'SHUBHAM GHODKE', '', 'Site Supervisor', '', 'shubham@redcube-test7.com', '', '', '7859458564', '', '', 'MG Road, Akurdi, Pune, Maharashtra – 411035', 'REDCUBE DIGITAL', 'MG Road, Akurdi, Pune, Maharashtra – 411035', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(19, '2025-10-22 00:00:00', 'Kedar', 'Justdial', 'On Call', 'SOFTNERA GLOBAL', 'Mr.', '', 'AARTI PAWAR', '', 'Architect', '', 'aarti@softnera-test8.com', '', '', '8459586595', '', '', 'Sambhaji Nagar, Aurangabad, Maharashtra – 431001', 'SOFTNERA GLOBAL', 'Sambhaji Nagar, Aurangabad, Maharashtra – 431001', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Sambhajinagar'),
(20, '2025-08-21 00:00:00', 'Kedar', 'Justdial', 'On Call', 'CODEVISTA TECHNOLOGIES', 'Mr.', '', 'NILESH PATANKAR', '', 'Architect', '', 'nilesh@codevista-test9.com', '', '', '8759586423', '', '', 'Kalyan West, Thane, Maharashtra – 421301', 'CODEVISTA TECHNOLOGIES', 'Kalyan West, Thane, Maharashtra – 421301', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ichalkaranji'),
(21, '2025-07-20 00:00:00', 'Owner', 'Indiamart', 'On Call', 'BRIGHTWAVE INFOTECH', 'Mr.', '', 'ISHITA LONKAR', '', 'Owner', '', 'ishita@brightwave-test10.com', '', '', '8957568495', '', '', '18/2, Civil Lines, Nagpur, Maharashtra – 440001', 'BRIGHTWAVE INFOTECH', '18/2, Civil Lines, Nagpur, Maharashtra – 440001', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Nagpur'),
(22, '2025-05-18 00:00:00', 'ram', 'Others', 'On Call', 'ZENITHORA ANALYTICS', 'Mr.', '', 'AMOL JADHAV', '', 'Partner', '', 'amol@zenithora-test11.com', '', '', '8954586575', '', '', 'Office 7, Gangapur Road, Nashik, Maharashtra – 422013', 'ZENITHORA ANALYTICS', 'Office 7, Gangapur Road, Nashik, Maharashtra – 422013', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Nashik'),
(23, '2025-11-18 11:32:06', 'pooja', 'Referance', 'Modernization', 'ORBITX CONSULTANCY', 'Mrs.', '', 'KSHITIJA RANE', '', 'Site Supervisor', '', '', '', '', '7859864859', '', '', 'Prabhat Colony, Santacruz East, Mumbai, Maharashtra – 400055', 'ORBITX CONSULTANCY', 'Prabhat Colony, Santacruz East, Mumbai, Maharashtra – 400055', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mumbai Suburban'),
(24, '2025-10-22 00:00:00', 'pooja', '', 'Modernization', 'MAXTRONIX DIGITAL HUB', 'Mr.', '', 'TUSHAR NIKAM', '', 'Contractor', '', 'amol@zenithora-test11.com', '', '', '8596243516', '', '', 'Laxmi Nagar, Nagpur, Maharashtra – 440027', 'MAXTRONIX DIGITAL HUB', 'Laxmi Nagar, Nagpur, Maharashtra – 440027', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Satara'),
(25, '2025-08-21 00:00:00', 'Owner', 'Indiamart', 'Modernization', 'INNOVORA SOLUTIONS', 'Miss', '', 'NEHA TENDULKAR', '', 'Project Manager', '', 'neha@innovora-test14.com', '', '', '8596234157', '', '', 'Row House 8, Kothrud, Pune, Maharashtra – 411038', 'INNOVORA SOLUTIONS', 'Kothrud, Pune, Maharashtra – 411038', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'PCMC'),
(26, '2025-07-19 00:00:00', 'pooja', 'Referance', 'Modernization', 'CLOUDSPIRE SYSTEMS', 'Mr.', '', 'PRATHAMESH KULKARNI', '', 'Owner', '', 'prathamesh@cloudspire-test15.com', '', '', '7485961245', '', '', 'Navi Mumbai, Maharashtra – 400614', 'CLOUDSPIRE SYSTEMS', 'Sector 15, CBD Belapur, Navi Mumbai, Maharashtra – 400614', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Solapur'),
(27, '2025-05-18 00:00:00', 'Kedar', 'Justdial', 'Modernization', 'NEXORA TECH PVT LTD', 'Mr.', '', 'ROHAN KALETECH PVT LTD', '', 'Partner', '', 'test1@gmail.com', '', '', '8956859685', '', '', 'Baner Road, Baner, Pune, Maharashtra – 411045', 'NEXORA TECH PVT LTD', 'Baner Road, Baner, Pune, Maharashtra – 411045', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'PCMC'),
(28, '2025-11-19 11:25:18', 'Owner', 'Indiamart', 'New Installation', 'NEXA2', 'Mr.', '', 'KARAN MANE', '', 'Owner', '', 'test@gmail.com', '', '', '8965423651', '', '', 'Dhayari123', 'NEXA2', 'Dhayari123', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(29, '2025-11-20 11:42:29', 'Kedar', 'Justdial', 'AMC', 'NEXA3', 'Mr.', '', 'SWARANJALI', '', 'Owner', '', 'test@gmail.com', '', '', '8975654236', '', '', 'Dhayari 411041', 'NEXA3', 'Dhayari 411041', 1, NULL, NULL, 1, NULL, 14, NULL, NULL, NULL, 'Akola'),
(30, '2025-11-20 05:03:37', 'Owner', 'Indiamart', 'New Installation', 'RAVI LIMITED', 'Mr.', '', 'RAVI', '', 'Owner', '', 'ravitest@gmail.com', '', '', '8956428596', '', '', 'Pune', 'RAVI LIMITED', 'Pune', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(31, '2025-11-21 12:16:18', 'Owner', 'Indiamart', 'New Installation', 'MUKESH LIMITED', 'Mr.', '', 'MUKESH', '', 'Owner', '', 'mukesh@gmail.com', '', '', '999999999', '', '', 'pune', 'MUKESH LIMITED', 'pune', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(32, '2025-11-21 04:45:57', 'Owner', 'Indiamart', 'New Installation', 'RAJESH LTD', 'Mr.', '', 'RAJESH', '', 'Project Manager', '', 'rajesh@test.com', '', '', '8956428596', '', '', 'pune', 'RAJESH LTD', 'pune', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune'),
(33, '2025-11-22 12:22:39', 'Kedar', 'Indiamart', 'AMC', 'NEXA2', 'Mrs.', '', 'SWARANJALI', '', 'Owner', '', 'test@gmail.com', '', '', '8965423651', '', '', 'Dhayari3', 'NEXA2', 'Dhayari3', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pune');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ni_job`
--

CREATE TABLE `tbl_ni_job` (
  `job_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `job_no` varchar(255) NOT NULL,
  `customer_gst_no` varchar(255) NOT NULL,
  `job_type` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `sales_executive_id` int(11) NOT NULL,
  `service_engineer_id` int(11) NOT NULL,
  `job_amount` varchar(255) NOT NULL,
  `deal_date` date NOT NULL,
  `job_lift_detail` varchar(255) NOT NULL,
  `job_status` varchar(255) NOT NULL,
  `is_handover` tinyint(4) DEFAULT NULL,
  `handover_date` date DEFAULT NULL,
  `pwd_status` varchar(255) DEFAULT NULL,
  `pwd_act_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_ni_job`
--

INSERT INTO `tbl_ni_job` (`job_id`, `lead_id`, `customer_id`, `site_id`, `job_no`, `customer_gst_no`, `job_type`, `start_date`, `sales_executive_id`, `service_engineer_id`, `job_amount`, `deal_date`, `job_lift_detail`, `job_status`, `is_handover`, `handover_date`, `pwd_status`, `pwd_act_date`) VALUES
(1, 9, 10, 10, '1', '78956', 'New Installation', '0000-00-00', 1, 2, '10457043.475', '0000-00-00', 'Automatic', 'Hold', NULL, NULL, NULL, NULL),
(2, 10, 14, 14, '2', '', 'New Installation', '0000-00-00', 4, 2, '2950', '0000-00-00', 'Manual', 'WIP', NULL, NULL, NULL, NULL),
(3, 11, 9, 9, '3', '', 'New Installation', '0000-00-00', 4, 2, '1404200', '0000-00-00', 'Automatic', 'Service', NULL, NULL, NULL, NULL),
(4, 8, 16, 16, '4', '', 'New Installation', '0000-00-00', 3, 2, '3665388.275', '0000-00-00', 'Manual', 'Service', NULL, NULL, NULL, NULL),
(5, 5, 23, 23, '5', '', 'New Installation', '0000-00-00', 1, 2, '778396', '0000-00-00', 'Manual', 'Service', NULL, NULL, NULL, NULL),
(6, 10, 14, 14, '6', '', 'New Installation', '0000-00-00', 3, 2, '2950', '0000-00-00', 'Manual', 'Service', NULL, NULL, NULL, NULL),
(7, 28, 7, 7, '7', '', 'New Installation', '0000-00-00', 1, 2, '2924568.05', '0000-00-00', 'Manual', 'Service', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_office_activity`
--

CREATE TABLE `tbl_office_activity` (
  `id` int(11) NOT NULL,
  `purpose` varchar(256) NOT NULL,
  `todo_date` date NOT NULL,
  `status` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_oncall_invoice`
--

CREATE TABLE `tbl_oncall_invoice` (
  `oc_invoice_id` int(11) NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `oncall_quot_id` int(11) NOT NULL,
  `invoice_date` date NOT NULL,
  `sac_code` varchar(255) NOT NULL,
  `base_amt` decimal(10,2) NOT NULL,
  `cgst_amt` decimal(10,2) NOT NULL,
  `sgst_amt` decimal(10,2) NOT NULL,
  `total_amt` decimal(10,2) NOT NULL,
  `is_cleared` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_oncall_payment`
--

CREATE TABLE `tbl_oncall_payment` (
  `oncall_payment_id` int(11) NOT NULL,
  `oncall_quot_id` int(11) NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_type` varchar(255) NOT NULL,
  `cheque_no` varchar(255) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `amount_paid` varchar(255) NOT NULL,
  `payment_cleared` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_oncall_quot`
--

CREATE TABLE `tbl_oncall_quot` (
  `oncall_quot_id` int(11) NOT NULL,
  `quatation_no` varchar(255) NOT NULL,
  `quatation_date` date NOT NULL,
  `lead_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `gst` decimal(10,2) NOT NULL,
  `amount_with_gst` decimal(10,2) NOT NULL,
  `is_final` tinyint(4) NOT NULL,
  `quot_final_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_oncall_quot_detail`
--

CREATE TABLE `tbl_oncall_quot_detail` (
  `oncall_quot_detail_id` int(11) NOT NULL,
  `oncall_quot_id` int(11) NOT NULL,
  `material_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_operator_elevator`
--

CREATE TABLE `tbl_operator_elevator` (
  `id` int(11) NOT NULL,
  `name` char(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_operator_elevator`
--

INSERT INTO `tbl_operator_elevator` (`id`, `name`) VALUES
(1, 'Manual'),
(2, 'Automatic');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_other_material`
--

CREATE TABLE `tbl_other_material` (
  `id` int(100) NOT NULL,
  `operator_type` int(11) DEFAULT NULL,
  `material_type` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL,
  `passenger` varchar(255) DEFAULT NULL,
  `lift_type` int(11) DEFAULT NULL,
  `quantity` varchar(255) DEFAULT NULL,
  `floors` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_other_material`
--

INSERT INTO `tbl_other_material` (`id`, `operator_type`, `material_type`, `prize`, `passenger`, `lift_type`, `quantity`, `floors`) VALUES
(1, 3, 'GEARED MACHINE UNIT 4 PASSENGER', 69375, '04 Persons/272 Kg.', 1, '', ''),
(2, 3, 'GEARED MACHINE UNIT 6 PASSENGER', 69375, '06 Persons/408 Kg.', 1, '', ''),
(3, 3, 'GEARED MACHINE UNIT 8 PASSENGER', 89375, '08 Persons/544 Kg.', 1, '', ''),
(4, 3, 'GEARED MACHINE UNIT 10 PASSENGER', 100625, '10 Persons/680 Kg.', 1, '', ''),
(5, 3, 'GEARED MACHINE UNIT 13 PASSENGER', 140625, '13 Persons/884 Kg', 1, '', ''),
(6, 3, 'GEARED MACHINE UNIT 15 PASSENGER', 145625, '15 Persons/1020 Kg. ', 1, '', ''),
(7, 3, 'GEARED MACHINE UNIT 20 PASSENGER', 210625, '20 Persons/1360 Kg. ', 1, '', ''),
(8, 3, 'GEARED MACHINE UNIT 25 PASSENGER', 212500, '25 Persons/1700 Kg. ', 1, '', ''),
(9, 3, 'GEARED MACHINE UNIT 30 PASSENGER', 212500, '30 Persons/2040 Kg. ', 1, '', ''),
(10, 3, 'GEARLESS MACHINE UNIT 4 PASSENGER', 105000, '04 Persons/272 Kg.', 2, '', ''),
(11, 3, 'GEARLESS MACHINE UNIT 6 PASSENGER', 106250, '06 Persons/408 Kg.', 2, '', ''),
(12, 3, 'GEARLESS MACHINE UNIT 8 PASSENGER', 135000, '08 Persons/544 Kg.', 2, '', ''),
(13, 3, 'GEARLESS MACHINE UNIT 10 PASSENGER', 144550, '', 0, '', ''),
(14, 3, 'GEARLESS MACHINE UNIT 13 PASSENGER', 181250, '13 Persons/884 Kg', 2, '', ''),
(15, 3, 'GEARLESS MACHINE UNIT 15 PASSENGER', 194375, '15 Persons/1020 Kg. ', 2, '', ''),
(16, 3, 'GEARLESS MACHINE UNIT 20 PASSENGER', 385000, '20 Persons/1360 Kg. ', 2, '', ''),
(17, 3, 'GEARLESS MACHINE UNIT 25 PASSENGER', 425000, '25 Persons/1700 Kg. ', 2, '', ''),
(18, 3, 'GEARLESS MACHINE UNIT 30 PASSENGER', 487500, '30 Persons/2040 Kg. ', 2, '', ''),
(19, 3, 'HYDRALIC MACHINE FOR 4 PASSENGER', 212500, '04 Persons/272 Kg.', 3, '', NULL),
(20, 3, 'HYDRALIC MACHINE FOR 6 PASSENGER', 212500, '06 Persons/408 Kg.', 3, '', NULL),
(21, 3, 'HYDRALIC MACHINE FOR 8 PASSENGER', 231250, '08 Persons/544 Kg.', 3, '', NULL),
(22, 3, 'HYDRALIC MACHINE FOR 10 PASSENGER', 250000, '10 Persons/680 Kg.', 3, '', NULL),
(23, 3, 'HYDRALIC MACHINE FOR 13 PASSENGER', 268750, '13 Persons/884 Kg.', 3, '', NULL),
(24, 3, 'HYDRALIC MACHINE FOR 15 PASSENGER', 268750, '15 Persons/1020 Kg. ', 3, '', NULL),
(25, 3, 'HYDRALIC MACHINE FOR 20 PASSENGER', 343750, '20 Persons/1360 Kg. ', 3, '', NULL),
(26, 3, 'HYDRALIC MACHINE FOR 25 PASSENGER', 437500, '25 Persons/1700 Kg. ', 3, '', NULL),
(27, 3, 'HYDRALIC MACHINE FOR 30 PASSENGER', 437500, '30 Persons/2040 Kg. ', 3, '', NULL),
(28, 3, 'PENCIL READ', 250, '0', 0, '1', '0'),
(29, 3, 'PIT SWITCH BOX', 188, '0', 0, '1', '0'),
(30, 3, 'TARMINAL PATA WITH G. CLIP BIG AND HARDWARE', 188, '0', 0, '1', '0'),
(31, 3, 'TARMINAL SWITCH O/S TYPE', 375, '0', 0, '1', '0'),
(32, 2, 'DOOR SAFETUY SENSOR  ONLY FOR AUTOMATIC LIFT', 7500, '0', 0, '1', '0'),
(33, 3, 'WIRE TIE', 125, '0', 0, '1', '0'),
(34, 3, 'POWER WIRE FOR MOTOR 2.5 SQMM 4 CORE (6 MTR)', 875, '0', 0, '1', '0'),
(35, 3, 'GEAR OIL 90 NO', 938, '0', 0, '5 lit', '0'),
(36, 3, 'GREACE', 125, '0', 0, '1', '0'),
(37, 3, 'COTTON WEASTE 1 KG', 125, '0', 0, '1', '0'),
(38, 3, 'CWT GUIDE CLIP SMALL WITH HARDWARE', NULL, '0', 0, '1', '0'),
(39, 3, 'EARTH - WIRE.BIG 3 KG GALVENISE', 125, '0', 0, '2 kg', '0'),
(40, 3, 'EARTH - WIRE SMALL Â 0.5 MM', 406, '0', 0, '1', '0'),
(41, 3, 'EARTHING BRACKET', 125, '0', 0, '1', '0'),
(42, 3, 'FLEXIBLE PIPE 3/4\"', 344, '0', 0, '1', '0'),
(43, 3, 'MACHINE RUBBER', 350, '0', 0, '1', '0'),
(44, 3, 'SADDLE BOX 3/4\"', 125, '0', 0, '1', '0'),
(45, 1, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', 1063, '0', 0, '1', NULL),
(46, 1, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', 5000, '0', 0, '1', NULL),
(47, 1, 'CARGET ANGLE ONLY FOR MANUAL LIFT', 375, '0', 0, '1', NULL),
(48, 1, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', 188, '0', 0, '1', NULL),
(49, 1, 'CARGET T ONLY FOR MANUAL LIFT', 250, '0', 0, '1', NULL),
(50, 1, 'DOOR OPEN BELL FOR MANUAL LIFT', 375, '0', 0, '1', '0'),
(51, 3, 'FINAL LIMIT CAMP 10FT', 1250, '0', 0, '1', '0'),
(52, 3, 'CABLE HENGER YELLOW', 188, '0', 0, '1', '0'),
(53, 3, 'JUNCTION BOX & CARTOP JUNCTION AND MAINTENANCE BOX', 3750, '0', 0, '1', '0'),
(54, 3, 'MAGNET SQR SET', 31, '0', 0, '1', '0'),
(55, 3, 'TRUFFING PLASTIC', 225, NULL, 0, NULL, NULL),
(56, 3, 'OVER LOAD ROPE TYPE 1 st 1', 11250, '1', 0, '1', NULL),
(57, 3, 'OVER LOAD ROPE TYPE 2 st 1', 16875, '2', 0, '1', NULL),
(58, 3, 'DYVATOR 200 MM (8MM/6GRUV)', 3375, '', 0, '', NULL),
(59, 2, 'DYVATOR 320 MM (8MM/6GRUV)', 4250, '10 Persons/680 Kg. ', 0, '1', NULL),
(60, 3, 'GEARED MACHINE UNIT 5 PASSENGER', 69375, '05 Persons/340 Kg.', 1, NULL, NULL),
(61, 3, 'GEARLESS MACHINE UNIT 5 PASSENGER', 105000, '05 Persons/340 Kg.', 2, NULL, NULL),
(62, 3, 'HYDRALIC MACHINE FOR 5 PASSENGER', 212500, '05 Persons/340 Kg.', 3, NULL, NULL),
(63, 1, 'GEARED MACHINE UNIT 10 PASSENGER', 45000, '10 Persons/680 Kg. ', 1, '1', NULL),
(64, 2, 'GEARED MACHINE UNIT 10 PASSENGER', 45000, '10 Persons/680 Kg. ', 0, '1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_overspeed`
--

CREATE TABLE `tbl_overspeed` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_overspeed_governor`
--

CREATE TABLE `tbl_overspeed_governor` (
  `id` int(11) NOT NULL,
  `name` varchar(256) COLLATE utf8_unicode_ci NOT NULL,
  `prize` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `tbl_overspeed_governor`
--

INSERT INTO `tbl_overspeed_governor` (`id`, `name`, `prize`) VALUES
(1, 'Overspeed Governor Set', 6250);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_purchase_order`
--

CREATE TABLE `tbl_purchase_order` (
  `po_id` int(11) NOT NULL,
  `po_no` int(11) DEFAULT NULL,
  `generated_key` varchar(255) NOT NULL,
  `lead_id` int(11) DEFAULT NULL,
  `vendor_id` int(11) NOT NULL,
  `material_id` int(100) NOT NULL,
  `order_date` date NOT NULL,
  `material_name` varchar(255) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `is_deliverd` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pwd_doc`
--

CREATE TABLE `tbl_pwd_doc` (
  `pwd_doc_id` int(11) NOT NULL,
  `job_no` int(11) NOT NULL,
  `status` varchar(255) NOT NULL,
  `pwd_act_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_quatation`
--

CREATE TABLE `tbl_quatation` (
  `quatation_id` int(11) NOT NULL,
  `quatation_no` varchar(255) NOT NULL,
  `quatation_date` date NOT NULL,
  `quatation_edition` varchar(255) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `enquiry_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  `lift_type` int(11) NOT NULL,
  `capacity` varchar(255) NOT NULL,
  `speed` varchar(255) NOT NULL,
  `car_travel` varchar(255) NOT NULL,
  `no_of_stops` varchar(255) NOT NULL,
  `no_of_openings` varchar(255) NOT NULL,
  `no_of_floors` varchar(255) NOT NULL,
  `floors_designations` varchar(255) NOT NULL,
  `cabin_type` int(11) NOT NULL,
  `cabin_flooring` int(11) NOT NULL,
  `cabin_ceiling` int(11) NOT NULL,
  `cabin_air_system` int(11) NOT NULL,
  `cabin_color` varchar(255) NOT NULL,
  `light_fitting` varchar(255) NOT NULL,
  `car_enterance` int(11) NOT NULL,
  `car_enterance_subtype` int(11) NOT NULL,
  `landing_enterance` int(11) NOT NULL,
  `landing_subtype` int(100) NOT NULL,
  `shafts_width` varchar(255) NOT NULL,
  `shafts_depth` varchar(255) NOT NULL,
  `req_machine_room_width` varchar(255) NOT NULL,
  `req_machine_room_depth` varchar(255) NOT NULL,
  `fastener_type` varchar(255) NOT NULL,
  `machine_make` varchar(255) NOT NULL,
  `machine_capacity` varchar(255) NOT NULL,
  `req_drive` varchar(255) NOT NULL,
  `req_drive_capacity` varchar(255) NOT NULL,
  `main_supply_system` varchar(255) NOT NULL,
  `auxl_supply_system` varchar(255) NOT NULL,
  `control_panel` varchar(255) NOT NULL,
  `control_panel_type` varchar(255) NOT NULL,
  `wiring_harness` varchar(255) NOT NULL,
  `VFD_main_drive` varchar(255) NOT NULL,
  `door_operator` varchar(255) NOT NULL,
  `main_machine_set` varchar(255) NOT NULL,
  `car_rails` varchar(255) NOT NULL,
  `counter_weight_rails` varchar(255) NOT NULL,
  `wire_rope` varchar(255) NOT NULL,
  `ss_sheet` varchar(255) NOT NULL,
  `signals` varchar(255) NOT NULL,
  `dbg_calculation` varchar(255) NOT NULL,
  `car_internal_width` varchar(255) NOT NULL,
  `car_internal_depth` varchar(255) NOT NULL,
  `car_internal_height` varchar(255) NOT NULL,
  `standard_features` longtext NOT NULL,
  `payment_terms` varchar(255) NOT NULL,
  `warranty_period` varchar(255) NOT NULL,
  `rate` varchar(255) DEFAULT NULL,
  `lift_qnty` varchar(255) NOT NULL,
  `pwd_including` varchar(255) NOT NULL,
  `ard_device` decimal(10,2) NOT NULL,
  `pwd_amt` decimal(10,2) NOT NULL,
  `power_backup` varchar(255) NOT NULL,
  `overload_device` decimal(10,2) NOT NULL,
  `fabricated_structure` decimal(10,2) NOT NULL,
  `beam_amt` varchar(255) NOT NULL,
  `duplex_amt` varchar(255) NOT NULL,
  `telephonic_amt` varchar(255) NOT NULL,
  `gsm_amt` text NOT NULL,
  `number_lock_amt` varchar(255) NOT NULL,
  `thumb_amt` varchar(255) NOT NULL,
  `pit_depth` varchar(255) NOT NULL,
  `bamboo_scaf_amt` varchar(255) NOT NULL,
  `scaf_including` varchar(255) NOT NULL,
  `electrical_work_amt` varchar(255) DEFAULT NULL,
  `final_amount` varchar(255) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `gst_show` varchar(255) NOT NULL,
  `is_final` tinyint(4) DEFAULT NULL,
  `quot_final_date` date DEFAULT NULL,
  `installation_amt` decimal(10,0) DEFAULT NULL,
  `transport_amt` decimal(10,0) DEFAULT NULL,
  `load_amt` int(11) DEFAULT NULL,
  `load_per_amt` int(100) DEFAULT NULL,
  `cash_discount_amt` int(100) DEFAULT NULL,
  `other_amt` int(100) DEFAULT NULL,
  `gross_amt` varchar(255) DEFAULT NULL,
  `basic_amt` int(100) NOT NULL,
  `guide_rail_type` varchar(255) NOT NULL,
  `overhead` int(100) NOT NULL,
  `overload_rope` varchar(255) DEFAULT NULL,
  `operation_type` int(11) NOT NULL,
  `landing_door2` varchar(100) NOT NULL,
  `no_floor_landing1` varchar(255) NOT NULL,
  `no_floor_landing2` varchar(255) NOT NULL,
  `landing_door_subtype2` int(100) NOT NULL,
  `job_status` int(100) DEFAULT NULL,
  `tax_amount` varchar(255) DEFAULT NULL,
  `gst_per` varchar(255) DEFAULT NULL,
  `created_by` int(4) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_quatation`
--

INSERT INTO `tbl_quatation` (`quatation_id`, `quatation_no`, `quatation_date`, `quatation_edition`, `lead_id`, `enquiry_id`, `customer_id`, `site_id`, `lift_type`, `capacity`, `speed`, `car_travel`, `no_of_stops`, `no_of_openings`, `no_of_floors`, `floors_designations`, `cabin_type`, `cabin_flooring`, `cabin_ceiling`, `cabin_air_system`, `cabin_color`, `light_fitting`, `car_enterance`, `car_enterance_subtype`, `landing_enterance`, `landing_subtype`, `shafts_width`, `shafts_depth`, `req_machine_room_width`, `req_machine_room_depth`, `fastener_type`, `machine_make`, `machine_capacity`, `req_drive`, `req_drive_capacity`, `main_supply_system`, `auxl_supply_system`, `control_panel`, `control_panel_type`, `wiring_harness`, `VFD_main_drive`, `door_operator`, `main_machine_set`, `car_rails`, `counter_weight_rails`, `wire_rope`, `ss_sheet`, `signals`, `dbg_calculation`, `car_internal_width`, `car_internal_depth`, `car_internal_height`, `standard_features`, `payment_terms`, `warranty_period`, `rate`, `lift_qnty`, `pwd_including`, `ard_device`, `pwd_amt`, `power_backup`, `overload_device`, `fabricated_structure`, `beam_amt`, `duplex_amt`, `telephonic_amt`, `gsm_amt`, `number_lock_amt`, `thumb_amt`, `pit_depth`, `bamboo_scaf_amt`, `scaf_including`, `electrical_work_amt`, `final_amount`, `discount`, `status`, `gst_show`, `is_final`, `quot_final_date`, `installation_amt`, `transport_amt`, `load_amt`, `load_per_amt`, `cash_discount_amt`, `other_amt`, `gross_amt`, `basic_amt`, `guide_rail_type`, `overhead`, `overload_rope`, `operation_type`, `landing_door2`, `no_floor_landing1`, `no_floor_landing2`, `landing_door_subtype2`, `job_status`, `tax_amount`, `gst_per`, `created_by`) VALUES
(1, '1', '2025-11-03', 'First', 4, 4, NULL, NULL, 1, '04 Persons/272 Kg. ', '0.65', '18000', '7', '7', '7', 'G+6', 56, 2, 1, 1, '', 'LED LIGHT FITTING', 1, 1, 1, 2, '1600', '1100', '3100', '3600', 'HARDWARE WITH FASTNER For G+6', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'Fuji', 'Manual Operate', 'Varsha', 'Marazzi', 'Marazzi', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '1100 mm Width ', '700 mm Depth ', '2100 mm Height ', 'Extra Door Time of Lobby & Parking.**Manual Rescue Operation.**Auto Fan Cut Off.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '12', '512360', '4', '1', 12000.00, 30000.00, '0', 9000.00, 0.00, '0', '0', '0', '0', '0', '', '1500', '15000', '1', '0', '3806149', NULL, NULL, '1', NULL, NULL, 36000, 0, 761230, 25, NULL, 0, '3044919.2', 3044919, '2', 4800, '', 2, '1', '1,2,3,4,5,6,7', '0', 0, NULL, '464479.2', '18', 1),
(2, '2', '2025-11-03', 'First', 4, 4, NULL, NULL, 1, '04 Persons/272 Kg. ', '0.30', '18000', '7', '7', '7', 'G+6', 56, 2, 1, 1, '', 'LED LIGHT FITTING', 1, 1, 1, 2, '1600', '1100', '3100', '3600', 'HARDWARE WITH FASTNER For G+6', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'Yashkawa', 'Manual Operate', 'Varsha', 'Marazzi', 'Marazzi', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '1100 mm Width ', '700 mm Depth ', '2100 mm Height ', '', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '12', '512360', '4', '0', 0.00, 0.00, '0', 0.00, 0.00, '0', '0', '', '', '', '', '1500', '0', '1', '0', '3022924', NULL, NULL, '1', NULL, NULL, 36000, 0, 604585, 25, NULL, 0, '2418339.2', 2418339, '2', 4800, '', 2, '1', '1,2,3,4,5,6,7', '0', 0, NULL, '368899.2', '18', 1),
(3, '3', '2025-11-11', 'First', 5, 7, NULL, NULL, 1, '04 Persons/272 Kg. ', '0.25', '9000', '4', '4', '4', 'G+3', 1, 2, 1, 1, '', 'LED LIGHT FITTING', 1, 1, 1, 2, '1600', '1100', '3100', '3600', 'HARDWARE WITH FASTNER For G+3', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'Yashkawa', 'Manual Operate', 'Varsha', 'Marazzi', 'Marazzi', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '1100 mm Width ', '700 mm Depth ', '2100 mm Height ', '', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '6', '506215', '1', '0', 0.00, 0.00, '0', 13500.00, 0.00, '0', '00', '0', '0', '0', '0', '1500', '0', '0', '0', '778396', NULL, NULL, '1', 1, '2025-11-21', 0, 0, 129732, 20, 0, 0, '648663', 648664, '2', 4800, '', 2, '1', '1,2,3,4', '0', 0, 1, '98948', '18', 1),
(4, '4', '2025-11-18', 'First', 10, 19, NULL, NULL, 1, '500 Kg', '1', '12000', '5', '5', '5', 'G+4', 150, 2, 1, 1, '', 'LED LIGHT FITTING', 2, 0, 3, 1, '855', '795', '', '', 'HARDWARE WITH FASTNER For G+4', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'Yashkawa', 'Fermator', 'Dymax', 'Axis', 'Marazzi', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '500 mm Width ', '74 mm Depth ', '2100 mm Height ', 'Emergency Firemans Service.**Door Time Protection.**Door Open/Close Button.**Auto Fan Cut Off.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '11', '45000', '6', '1', 500.00, 8500.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '', '1', '', '2950', NULL, NULL, '1', 1, '2025-11-18', 36000, 0, 590, 25, NULL, 0, '2360', 2360, '2', 4800, '', 2, '1', '', '5', 0, 1, '360', '18', 1),
(5, '5', '2025-11-18', 'First', 9, 17, NULL, NULL, 2, '15 Persons/1020 Kg. ', '1.50', '30000', '11', '11', '11', 'G+10', 112, 0, 2, 1, '', 'LED LIGHT FITTING', 8, 31, 13, 55, '1800', '1550', '3300', '4050', 'HARDWARE WITH FASTNER For G+10', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'QMA', 'Synergy', 'Sharp', 'Bonly', 'Axis', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '1300 mm Width ', '1100 mm Depth ', '2100 mm Height ', 'Infrared Curtain Door Protection.**Manual Rescue Operation.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '18', '894203', '7', '1', 0.00, 60000.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '600', '1', '', '10457043.475', NULL, NULL, '1', 1, '2025-11-18', 45000, 0, 2091409, 25, NULL, 0, '8365634.78', 8365635, '1', 4800, '', 2, '8', '', '11', 0, 1, '1276113.78', '18', 1),
(6, '6', '2025-11-18', 'First', 9, 16, NULL, NULL, 1, '2500 Kg', '1.75', '48000', '17', '17', '17', 'G+16', 151, 2, 3, 2, '', 'LED LIGHT FITTING', 2, 4, 3, 11, '7455', '8599', '411', '200', 'HARDWARE WITH FASTNER For G+16', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'SELF', 'QMA', ' Revati Manual', 'Techtronics', 'Bonly', 'Axis', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '800 mm Width ', '700 mm Depth ', '2100 mm Height ', 'Emergency Firemans Service.**Door Time Protection.**Auto Rescue Device.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '18', '345345', '12', '0', 0.00, 0.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '000', '0', '', '6988756.5', NULL, NULL, '1', 1, '2025-11-18', 36000, 0, 1397751, 25, NULL, 0, '5591005.2', 5591005, '1', 4800, '', 2, '1', '', '17', 0, 1, '852865.2', '18', 1),
(7, '7', '2025-11-18', 'First', 9, 16, NULL, NULL, 1, '2500 Kg', '1.75', '48000', '17', '17', '17', 'G+16', 151, 2, 3, 2, '', 'LED LIGHT FITTING', 2, 0, 3, 0, '7455', '8599', '411', '200', 'HARDWARE WITH FASTNER For G+16', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'SELF', 'QMA', ' Revati Manual', 'Techtronics', 'Bonly', 'Axis', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '800 mm Width ', '700 mm Depth ', '2100 mm Height ', 'Emergency Firemans Service.**Door Time Protection.**Auto Rescue Device.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '18', '600000', '12', '0', 0.00, 0.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '0001', '0', '', '11496151.475', NULL, NULL, '1', 1, '2025-11-18', 36000, 0, 2299230, 25, NULL, 0, '9196921.18', 9196921, '1', 4800, '', 2, '1', '', '17', 0, 1, '1402920.18', '18', 1),
(8, '8', '2025-11-18', 'First', 9, 16, NULL, NULL, 1, '2500 Kg', '1.75', '48000', '17', '17', '17', 'G+16', 151, 2, 3, 2, '', 'LED LIGHT FITTING', 2, 0, 3, 1, '7455', '8599', '411', '200', 'HARDWARE WITH FASTNER For G+16', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'SELF', 'QMA', ' Revati Manual', 'Techtronics', 'Bonly', 'Axis', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '800 mm Width ', '700 mm Depth ', '2100 mm Height ', 'Emergency Firemans Service.**Door Time Protection.**Auto Rescue Device.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '18', '8000', '12', '0', 0.00, 0.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '', '0', '', '1017750', NULL, NULL, '1', 1, '2025-11-18', 36000, 0, 203550, 25, NULL, 0, '814200', 814200, '1', 4800, '', 2, '1', '', '17', 0, 1, '124200', '18', 1),
(9, '9', '2025-11-18', 'First', 11, 15, NULL, NULL, 2, '20 Persons/1360 Kg. ', '1', '42000', '15', '15', '15', 'G+14', 152, 2, 3, 2, '', 'LED LIGHT FITTING', 10, 44, 12, 53, '2600', '2500', '', '', 'HARDWARE WITH FASTNER For G+14', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'INDITECH', '', 'SELF', 'Yashkawa', 'Synergy', 'SP Engineering', 'Bonly', 'Bonly', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '2100 mm Width ', '1800 mm Depth ', '2100 mm Height ', 'Emergency Alarm Button.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '18', '5000', '14', '0', 0.00, 4500.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '', '0', '', '1404200', NULL, NULL, '1', 1, '2025-11-18', 45000, 0, 280840, 25, NULL, 0, '1123360', 1123360, '1', 4800, '', 2, '8', '', '15', 0, 1, '171360', '18', 1),
(10, '10', '2025-11-18', 'First', 8, 22, NULL, NULL, 1, '1000 Kg', '0.65', '39000', '14', '14', '14', 'G+13', 157, 2, 1, 1, '', 'LED LIGHT FITTING', 3, 0, 5, 0, '1200', '1000', '122', '122', 'HARDWARE WITH FASTNER For G+13', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'INDITECH', '', 'INDITECH', 'Yashkawa', 'Synergy', 'Dymax', 'Bonly', 'Marazzi', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '665 mm Width ', '352 mm Depth ', '2100 mm Height ', 'Door Time Protection.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '12', '56677', '17', '1', 0.00, 40000.00, '', 13500.00, 0.00, '', '', '', '', '', '', '1500', '000', '0', '', '3665388.275', NULL, NULL, '1', 1, '2025-11-18', 36000, 0, 733078, 25, NULL, 0, '2932310.62', 2932311, '1', 4800, '', 2, '1', '', '14', 0, 1, '447301.62', '18', 1),
(11, '11', '2025-11-19', 'First', 28, 34, NULL, NULL, 1, '08 Persons/544 Kg. ', '0.65', '27000', '10', '10', '10', 'G+9', 3, 2, 0, 1, '', 'LED LIGHT FITTING', 2, 4, 1, 1, '1800', '1550', '3300', '4050', 'HARDWARE WITH FASTNER For G+9', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'Yashkawa', 'Manual Operate', 'Varsha', 'Marazzi', 'Marazzi', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '1300 mm Width ', '1100 mm Depth ', '2100 mm Height ', 'Extra Door Time of Lobby & Parking.**Auto Fan Cut Off.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '12', '567586', '3', '1', 15000.00, 15000.00, '0', 9000.00, 0.00, '0', '0', '0', '0', '0', '0', '1500', '10000', '0', '0', '2924568.05', NULL, NULL, '1', 1, '2025-11-21', 36000, 0, 584914, 25, NULL, 0, '2339654.44', 2339654, '2', 4800, '', 2, '1', '1,2,3,4,5,6,7,8,9,10', '0', 0, 1, '356896.44', '18', 1),
(12, '12', '2025-11-19', 'First', 10, 35, NULL, NULL, 1, '1000 Kg', '1', '3000', '2', '2', '2', 'G+1', 157, 2, 2, 2, '', 'LED LIGHT FITTING', 3, 8, 4, 14, '2500', '2400', '7800', '8500', 'HARDWARE WITH FASTNER For G+1', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'ELECON', '', 'INDITECH', 'QMA', 'Synergy', 'Sharp', 'Bonly', 'Bonly', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '450 mm Width ', '500 mm Depth ', '2100 mm Height ', 'Emergency Car Light Unit.**Door Time Protection.**Extra Door Time of Lobby & Parking.', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '12', '200000', '1', '0', 0.00, 450.00, '00', 9000.00, 0.00, '00', '00', '00', '00', '00', '00', '1500', '0000', '1', '00', '353188.75', NULL, NULL, '1', 1, '2025-11-21', 36000, 0, 70638, 25, NULL, 0, '282551', 282551, '2', 4800, '', 2, '1', '', '2', 0, 1, '43101', '18', 1),
(13, '13', '2025-11-21', 'First', 32, 42, NULL, NULL, 1, '08 Persons/544 Kg. ', '1', '27000', '10', '10', '10', 'G+8', 3, 2, 1, 1, '', 'LED LIGHT FITTING', 2, 4, 1, 1, '1900', '2100', '3300', '4050', 'HARDWARE WITH FASTNER For G+9', '0', '0', '', '', '415 Volts,3 Phase, 50HZ A.C. (By Client)', '220/230 Volts, Single Phase 50Hz A.C. (By Client)', 'INDITECH', '', 'INDITECH', 'Yashkawa', 'Fermator', 'Sharp', 'Bonly', 'Bonly', 'Usha Martine', '', 'Alarm Bell, Up/Dn. Direction Indicators at all landings', '', '1300 mm Width ', '1100 mm Depth ', '2100 mm Height ', '', '50% of the contract value as interest-free advance along with the order.*40% of the contract value upon delivery of material.*10% of the contract value upon lifts handing over.', '5', '672194', '1', '0', 38000.00, 0.00, '00', 0.00, 0.00, '00', '00', '00', '00', '00', '00', '1500', '000', '0', '00', '1169961.15', NULL, NULL, '1', NULL, NULL, 36000, 0, 233992, 25, NULL, 0, '935968.92', 935969, '1', 4800, '', 2, '1', '1,2,3,4,5,6,7,8,9,10', '0', 0, NULL, '142774.92', '18', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_raw_material`
--

CREATE TABLE `tbl_raw_material` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_revised_amc_quatation`
--

CREATE TABLE `tbl_revised_amc_quatation` (
  `quatation_edition` varchar(255) NOT NULL,
  `amc_quatation_id` int(11) NOT NULL,
  `quatation_date` date NOT NULL,
  `lead_id` int(11) NOT NULL,
  `revised_quatation_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  `no_of_elevator` varchar(255) NOT NULL,
  `make_of_elevator` varchar(255) NOT NULL,
  `type_of_elevator` varchar(255) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `amount_ordinary` varchar(255) DEFAULT NULL,
  `gst_ordinary` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `is_final_ordinary` int(100) DEFAULT NULL,
  `quot_final_date` date DEFAULT NULL,
  `amount_semicomp` int(100) DEFAULT NULL,
  `gst_semi` int(100) DEFAULT NULL,
  `is_final_semicomp` int(100) DEFAULT NULL,
  `amount_comp` int(100) DEFAULT NULL,
  `gst_comp` int(100) DEFAULT NULL,
  `is_final_comp` int(100) DEFAULT NULL,
  `type_contract` varchar(255) NOT NULL,
  `no_of_services` int(11) NOT NULL,
  `gst_percentage` int(11) NOT NULL,
  `is_final` int(100) DEFAULT NULL,
  `job_status` int(100) NOT NULL DEFAULT '0',
  `payment_term` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_revised_amc_quatation`
--

INSERT INTO `tbl_revised_amc_quatation` (`quatation_edition`, `amc_quatation_id`, `quatation_date`, `lead_id`, `revised_quatation_id`, `customer_id`, `site_id`, `no_of_elevator`, `make_of_elevator`, `type_of_elevator`, `from_date`, `to_date`, `amount_ordinary`, `gst_ordinary`, `status`, `is_final_ordinary`, `quot_final_date`, `amount_semicomp`, `gst_semi`, `is_final_semicomp`, `amount_comp`, `gst_comp`, `is_final_comp`, `type_contract`, `no_of_services`, `gst_percentage`, `is_final`, `job_status`, `payment_term`) VALUES
('Revised 1', 4, '2025-11-13', 7, 1, NULL, NULL, '3', 'Otis', 'Automatic', '2025-12-01', '2026-11-30', '0', '0', NULL, 0, '2025-11-13', 0, 0, 0, 75000, 40500, 265500, 'Comprehensive', 7, 18, 1, 0, 'Quarterly'),
('Revised 1', 6, '2025-11-18', 15, 2, NULL, NULL, '17', 'Schindler', 'Automatic', '2025-09-01', '2032-08-26', '0', '0', NULL, 0, NULL, 20000, 61200, 401200, 0, 0, 0, 'Semi-Comprehensive', 10, 18, NULL, 0, 'Quarterly'),
('Revised 1', 8, '2025-11-18', 17, 3, NULL, NULL, '17', 'Johnson', 'Automatic', '2024-08-01', '2025-07-31', '85600', '0', NULL, 1455200, '2025-11-21', 0, 0, 0, 85922, 0, 1460674, 'Non-Comprehensive', 18, 0, 1, 0, 'Yearly'),
('Revised 1', 2, '2025-11-18', 6, 4, NULL, NULL, '5', 'Otis', 'Automatic', '2025-11-14', '2026-11-13', '20000', '0', NULL, 100000, NULL, 5000, 0, 25000, 0, 0, 0, 'Non-Comprehensive, Semi-Comprehensive', 7, 0, NULL, 0, 'Monthly'),
('Revised 1', 13, '2025-11-20', 29, 5, NULL, NULL, '1', 'Schindler', 'Manual', '2025-11-26', '2026-11-25', '24000', '4320', NULL, 28320, '2025-11-20', 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 6, 18, 1, 0, 'Quarterly'),
('Revised 1', 10, '2025-11-21', 13, 6, NULL, NULL, '16', 'Johnson', 'Automatic', '2024-07-08', '2025-07-07', '3999', '11517', NULL, 75501, NULL, 0, 0, 0, 0, 0, 0, 'Non-Comprehensive', 13, 18, NULL, 0, 'Half Yearly');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_revised_quatation`
--

CREATE TABLE `tbl_revised_quatation` (
  `quatation_date` date NOT NULL,
  `quatation_id` int(11) NOT NULL,
  `main_price` decimal(10,2) NOT NULL,
  `revised_quatation_id` int(11) NOT NULL,
  `quatation_edition` varchar(255) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `final_amount` decimal(10,2) NOT NULL,
  `gross_amt` decimal(10,0) NOT NULL,
  `basic_amt` int(100) NOT NULL,
  `installation_amt` decimal(10,2) NOT NULL,
  `transport_amt` decimal(10,2) NOT NULL,
  `load_amt` decimal(10,2) NOT NULL,
  `load_per_amt` decimal(10,2) NOT NULL,
  `cash_discount_amt` decimal(10,2) NOT NULL,
  `other_amt` decimal(10,2) NOT NULL,
  `is_final` tinyint(4) DEFAULT NULL,
  `job_status` int(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_revised_quatation`
--

INSERT INTO `tbl_revised_quatation` (`quatation_date`, `quatation_id`, `main_price`, `revised_quatation_id`, `quatation_edition`, `lead_id`, `final_amount`, `gross_amt`, `basic_amt`, `installation_amt`, `transport_amt`, `load_amt`, `load_per_amt`, `cash_discount_amt`, `other_amt`, `is_final`, `job_status`) VALUES
('2025-11-17', 3, 810829.63, 1, 'Revised 1', 5, 800000.00, 648664, 648664, 0.00, 0.00, 0.00, 162166.00, 10829.00, 0.00, NULL, NULL),
('2025-11-18', 8, 1017750.00, 2, 'Revised 1', 9, 1008751.00, 814200, 814200, 0.00, 0.00, 0.00, 203550.00, 8999.00, 0.00, NULL, NULL),
('2025-11-18', 6, 6988756.50, 3, 'Revised 1', 9, 6988757.00, 5591005, 5591005, 0.00, 0.00, 0.00, 1397751.00, 0.00, 0.00, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_revised_quotation_material`
--

CREATE TABLE `tbl_revised_quotation_material` (
  `id` int(100) NOT NULL,
  `revised_quatation_id` int(100) NOT NULL,
  `quotation_material_name` varchar(255) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `lead_id` int(100) NOT NULL,
  `quatation_id` int(100) NOT NULL,
  `material_id` int(100) NOT NULL,
  `quatation_date` datetime NOT NULL,
  `prize` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_revised_quotation_material`
--

INSERT INTO `tbl_revised_quotation_material` (`id`, `revised_quatation_id`, `quotation_material_name`, `quantity`, `lead_id`, `quatation_id`, `material_id`, `quatation_date`, `prize`) VALUES
(1, 1, '', 'NULL', 5, 3, 44, '2025-11-17 00:00:00', 'NULL'),
(2, 1, '', '', 5, 3, 45, '2025-11-17 00:00:00', ''),
(3, 1, '', '', 5, 3, 35, '2025-11-17 00:00:00', ''),
(4, 1, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '4 Set', 5, 3, 3, '2025-11-17 00:00:00', '1000'),
(5, 1, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '1 Set', 5, 3, 4, '2025-11-17 00:00:00', '5000'),
(6, 1, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '1 Set', 5, 3, 5, '2025-11-17 00:00:00', '375'),
(7, 1, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '1 Set', 5, 3, 6, '2025-11-17 00:00:00', '188'),
(8, 1, 'CARGET T ONLY FOR MANUAL LIFT', '1', 5, 3, 7, '2025-11-17 00:00:00', '250'),
(9, 1, 'DOOR OPEN BELL FOR MANUAL LIFT', '1 Set', 5, 3, 8, '2025-11-17 00:00:00', '375'),
(10, 1, 'Chequered Plate ', ' ', 5, 3, 31, '2025-11-17 00:00:00', 'Price:'),
(11, 1, 'Standard False Ceiling', ' ', 5, 3, 32, '2025-11-17 00:00:00', 'Price:'),
(12, 1, 'CABIN M.S POWDER COATED REGULAR', '', 5, 3, 52, '2025-11-17 00:00:00', 'NULL'),
(13, 1, '', '', 5, 3, 33, '2025-11-17 00:00:00', ''),
(14, 1, '', ' ', 5, 3, 34, '2025-11-17 00:00:00', ''),
(15, 2, '', 'NULL', 9, 8, 44, '2025-11-18 00:00:00', 'NULL'),
(16, 2, '', '', 9, 8, 45, '2025-11-18 00:00:00', ''),
(17, 2, '', '', 9, 8, 35, '2025-11-18 00:00:00', ''),
(18, 2, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '204 Set', 9, 8, 3, '2025-11-18 00:00:00', '12000'),
(19, 2, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '12 Set', 9, 8, 4, '2025-11-18 00:00:00', '60000'),
(20, 2, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '12 Set', 9, 8, 5, '2025-11-18 00:00:00', '4500'),
(21, 2, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '12 Set', 9, 8, 6, '2025-11-18 00:00:00', '2256'),
(22, 2, 'CARGET T ONLY FOR MANUAL LIFT', '12', 9, 8, 7, '2025-11-18 00:00:00', '3000'),
(23, 2, 'DOOR OPEN BELL FOR MANUAL LIFT', '12 Set', 9, 8, 8, '2025-11-18 00:00:00', '4500'),
(24, 2, 'Chequered Plate ', ' ', 9, 8, 31, '2025-11-18 00:00:00', 'Price:'),
(25, 2, 'Standard False Ceiling', ' ', 9, 8, 32, '2025-11-18 00:00:00', 'Price:'),
(26, 2, 'CABIN M.S POWDER COATED REGULAR', '', 9, 8, 52, '2025-11-18 00:00:00', 'NULL'),
(27, 2, '', '', 9, 8, 33, '2025-11-18 00:00:00', ''),
(28, 2, '', ' ', 9, 8, 34, '2025-11-18 00:00:00', ''),
(29, 3, '', 'NULL', 9, 6, 44, '2025-11-18 00:00:00', 'NULL'),
(30, 3, '', '', 9, 6, 45, '2025-11-18 00:00:00', ''),
(31, 3, '', '', 9, 6, 35, '2025-11-18 00:00:00', ''),
(32, 3, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '204 Set', 9, 6, 3, '2025-11-18 00:00:00', '12000'),
(33, 3, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '12 Set', 9, 6, 4, '2025-11-18 00:00:00', '60000'),
(34, 3, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '12 Set', 9, 6, 5, '2025-11-18 00:00:00', '4500'),
(35, 3, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '12 Set', 9, 6, 6, '2025-11-18 00:00:00', '2256'),
(36, 3, 'CARGET T ONLY FOR MANUAL LIFT', '12', 9, 6, 7, '2025-11-18 00:00:00', '3000'),
(37, 3, 'DOOR OPEN BELL FOR MANUAL LIFT', '12 Set', 9, 6, 8, '2025-11-18 00:00:00', '4500'),
(38, 3, 'Chequered Plate ', ' ', 9, 6, 31, '2025-11-18 00:00:00', 'Price:'),
(39, 3, 'Standard False Ceiling', ' ', 9, 6, 32, '2025-11-18 00:00:00', 'Price:'),
(40, 3, 'CABIN M.S POWDER COATED REGULAR', '', 9, 6, 52, '2025-11-18 00:00:00', 'NULL'),
(41, 3, '', '', 9, 6, 33, '2025-11-18 00:00:00', ''),
(42, 3, '', ' ', 9, 6, 34, '2025-11-18 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_revised_renewal_amc_quatation`
--

CREATE TABLE `tbl_revised_renewal_amc_quatation` (
  `revised_renewl_id` int(11) NOT NULL,
  `quatation_edition` varchar(255) NOT NULL,
  `amc_renewl_quatation_id` int(11) NOT NULL,
  `pre_job_id` int(11) NOT NULL,
  `quatation_dt` date NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `no_of_elevator` varchar(255) NOT NULL,
  `make_of_elevator` varchar(255) NOT NULL,
  `type_of_elevator` varchar(255) NOT NULL,
  `form_date` date NOT NULL,
  `to_date` date NOT NULL,
  `amount_ordinary` varchar(255) NOT NULL,
  `gst_ordinary` varchar(255) NOT NULL,
  `is_final_ordinary` int(100) NOT NULL,
  `quot_final_date` date NOT NULL,
  `amount_semicomp` int(100) NOT NULL,
  `gst_semi` int(100) NOT NULL,
  `is_final_semicomp` int(100) NOT NULL,
  `amount_comp` int(100) NOT NULL,
  `gst_comp` int(100) NOT NULL,
  `is_final_comp` int(100) NOT NULL,
  `type_contract` varchar(255) NOT NULL,
  `no_of_services` int(11) NOT NULL,
  `gst_percentage` int(11) NOT NULL,
  `is_final` int(100) NOT NULL,
  `job_status` int(100) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_rights_master`
--

CREATE TABLE `tbl_rights_master` (
  `id` int(11) NOT NULL,
  `name_of_url` varchar(250) NOT NULL,
  `url` varchar(250) NOT NULL,
  `is_shown` int(11) NOT NULL,
  `sub_id` int(11) NOT NULL,
  `sub_sub_id` int(100) NOT NULL,
  `is_uppermost` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_rights_master`
--

INSERT INTO `tbl_rights_master` (`id`, `name_of_url`, `url`, `is_shown`, `sub_id`, `sub_sub_id`, `is_uppermost`) VALUES
(1, 'User/Resource', '#', 1, 0, 0, 1),
(2, 'Material Management', '#', 1, 0, 0, 1),
(3, 'Purchase Management', '#', 1, 0, 0, 1),
(4, 'Lead Management', '#', 1, 0, 0, 1),
(5, 'Customers', '#', 1, 0, 0, 1),
(6, 'Quotations', '#', 1, 0, 0, 1),
(7, 'OnCall Quotations', '#', 0, 0, 0, 0),
(8, 'Jobs', '#', 1, 0, 0, 1),
(9, 'Add User Role', 'add_user_role.php', 1, 1, 0, 0),
(10, 'Add Employee', 'add_employee.php', 0, 1, 0, 0),
(11, 'Employee List', 'employee_list.php', 1, 1, 0, 0),
(12, 'Edit Employee', 'edit_employee.php', 0, 1, 0, 0),
(13, 'Activate Employee', 'activate_employee.php', 0, 1, 0, 0),
(14, 'Deactivate Employee', 'deactivate_employee.php', 0, 1, 0, 0),
(15, 'Change Password', 'change_password.php', 1, 1, 0, 0),
(16, 'Assign Role', 'assign_role.php', 1, 1, 0, 0),
(17, 'Add Tax Type', 'add_tax_type.php', 1, 1, 0, 0),
(18, 'Edit Tax', 'edit_tax_type.php', 0, 1, 0, 0),
(19, 'Add Required Document', 'add_require_document.php', 1, 1, 0, 0),
(20, 'Employee In Time', 'user_intime.php', 1, 1, 0, 0),
(21, 'Employee Out Time', 'user_outtime.php', 1, 1, 0, 0),
(22, 'Employee Leave Entry', 'leave_entry.php', 1, 1, 0, 0),
(23, 'Employee Attendance List', 'attendance_list.php', 1, 1, 0, 0),
(24, 'Elevator Operation', 'add_lift_type.php', 1, 2, 0, 0),
(25, 'Door Opening Side Type', 'landing_door_open_side.php', 0, 0, 0, 0),
(26, 'Landing Door Type', 'landing_door_type.php', 1, 2, 0, 0),
(27, 'Car Door Opening Side Type', 'car_door_open_side.php', 0, 0, 0, 0),
(28, 'Car Door Type', 'car_door_type.php', 1, 2, 0, 0),
(29, 'Cabin Type', 'add_cabin_type.php', 1, 2, 0, 0),
(30, 'Cabin Flooring', 'add_cabin_flooring.php', 1, 2, 29, 0),
(31, 'Cabin False Ceiling', 'add_cabin_false_ceiling.php', 1, 2, 29, 0),
(32, 'Air System Type', 'add_air_system.php', 1, 2, 0, 0),
(33, 'Machine Type', 'add_machine_type.php', 0, 0, 0, 0),
(34, 'Machine Capacity', 'add_machine_capacity.php', 0, 0, 0, 0),
(35, 'Lift Capacity', 'add_lift_capacity.php', 0, 2, 24, 0),
(36, 'DBG Detail', 'add_dbg_detail.php', 0, 2, 0, 0),
(37, 'Control Panel Make', 'control_panel_make.php', 0, 0, 0, 0),
(38, 'Control Panel Type', 'control_panel_type.php', 1, 2, 0, 0),
(39, 'Drive Make Type', 'add_drive_make.php', 0, 2, 40, 0),
(40, 'Drive Capacity', 'add_drive_capacity.php', 0, 2, 0, 0),
(41, 'Accessories Detail', 'add_accessories_detail.php', 0, 2, 0, 0),
(42, 'Machine Room Type', 'required_machine_room.php', 1, 2, 33, 0),
(43, 'Material Type Detail', 'add_material_type.php', 0, 3, 0, 0),
(44, 'Edit Material', 'edit_material_type.php', 0, 3, 0, 0),
(45, 'Add Vendor', 'add_vender.php', 0, 3, 0, 0),
(46, 'Vendor List', 'vendor_list.php', 1, 3, 0, 0),
(47, 'Add Purchase Order', 'add_purchase_order.php', 0, 3, 0, 0),
(48, 'Purchase Order List', 'purchase_order_list.php', 1, 3, 0, 0),
(49, 'View Order', 'view_purchase_order.php', 0, 3, 0, 0),
(50, 'Edit Order', 'edit_purchase_order.php', 0, 3, 0, 0),
(51, 'Send Order By Mail', 'send_order_email.php', 0, 3, 0, 0),
(52, 'Add Vendor Payment', 'vendor_payment.php', 0, 3, 0, 0),
(53, 'Vendor Payment List', 'vendor_payment_list.php', 1, 3, 0, 0),
(54, 'Send Mail To Vendor', 'send_mail_to_vendor.php', 0, 3, 0, 0),
(55, 'List All Mail To Vendor', 'vendor_mail_send_list.php', 1, 3, 0, 0),
(56, 'Add Lead', 'create_lead.php', 0, 4, 0, 0),
(57, 'Lead List', 'lead_list.php', 1, 4, 0, 0),
(58, 'Edit Lead', 'edit_lead.php', 0, 4, 0, 0),
(59, 'View Lead Detail', 'lead_detail.php', 0, 4, 0, 0),
(60, 'Create To Do', 'create_to_do.php', 0, 4, 0, 0),
(61, 'To Do List', 'todo_list.php', 1, 4, 0, 0),
(62, 'Create Activity', 'lead_activity.php', 0, 4, 0, 0),
(63, 'Activity List', 'activity_list.php', 1, 4, 0, 0),
(64, 'Change Lead Stage', 'change_lead_stage.php', 0, 4, 0, 0),
(65, 'Change Lead Status', 'Update_lead_status.php', 0, 4, 0, 0),
(66, 'Send Mail To Lead', 'send_mail_to_lead.php', 0, 4, 0, 0),
(67, 'List All Mail To Lead', 'mail_to_lead_list.php', 1, 4, 0, 0),
(68, 'Add Customer', 'add_customer.php', 0, 5, 0, 0),
(69, 'Customer List', 'customer_list.php', 1, 5, 0, 0),
(70, 'View jobs', 'jobs_by_customer.php', 0, 5, 0, 0),
(71, 'Edit Customer', 'edit_customer.php', 0, 5, 0, 0),
(72, 'Action To Deactivate Customer', 'deactivate_customer.php', 0, 5, 0, 0),
(73, 'Action To Activate Customer', 'activate_customer.php', 0, 5, 0, 0),
(74, 'Add Customer Site Detail', 'add_customer_site.php', 0, 5, 0, 0),
(75, 'Customer Site List', 'customer_site_list.php', 1, 5, 0, 0),
(76, 'Create Customer ToDo', 'customer_todo.php', 0, 5, 0, 0),
(77, 'Customer ToDo List', 'customer_todo_list.php', 1, 5, 0, 0),
(78, 'Create Activity', 'customer_activity.php', 0, 5, 0, 0),
(79, 'Activity List', 'customer_activity_list.php', 1, 5, 0, 0),
(80, 'Send Mail To Customer', 'send_mail_to_customer.php', 0, 5, 0, 0),
(81, 'List All Mail To Customer', 'mail_send_list.php', 1, 5, 0, 0),
(82, 'Add Quotation For<br> New Installation', 'add_quatation.php', 0, 6, 0, 0),
(83, 'New Installation<br> Quotation List', 'quatation_list.php', 1, 6, 0, 0),
(84, 'View New Installation Quotation', 'view_quatation.php', 0, 6, 0, 0),
(85, 'Edit New Installation Quotation', 'edit_quotation.php', 0, 6, 0, 0),
(86, 'Genarate Quotation', 'print_quatation.php', 0, 6, 0, 0),
(87, 'Revise Quotation', 'add_quot_revision.php', 0, 6, 0, 0),
(88, 'Revision Quotation List', 'revised_quatation_list.php', 0, 6, 0, 0),
(89, 'View Revised Quotation ', 'view_revised_quatation.php', 0, 6, 0, 0),
(90, 'Print Revised Quotation', 'print_revised_quatation.php', 0, 6, 0, 0),
(91, 'Is Final quotation', 'set_quot_final.php', 0, 6, 0, 0),
(92, 'Add Quotation For AMC', 'add_amc_quatation.php', 0, 6, 0, 0),
(93, 'AMC Quotation List', 'amc_quatation_list.php', 1, 6, 0, 0),
(94, 'View AMC quotation', 'view_amc_quatation.php', 0, 6, 0, 0),
(95, 'Edit AMC Quotation', 'edit_amc_quotation.php', 0, 6, 0, 0),
(96, 'Print AMC Quotation', 'print_amc_quatation.php', 0, 6, 0, 0),
(97, 'Is Final AMC Quotation', 'set_amc_quot_final.php', 0, 6, 0, 0),
(98, 'Add Quoation For<br> Modernisation', 'add_mod_quot.php', 0, 6, 0, 0),
(99, 'Material Repair<br> Quotation List', 'mod_quot_list.php', 1, 6, 0, 0),
(100, 'Edit Modernisation Quotation', 'edit_mod_quot.php', 0, 6, 0, 0),
(101, 'View Mod Quotation', 'view_mod_quot_detail.php', 0, 6, 0, 0),
(102, 'Generate Mod Quotation', 'print_mod_quatation.php', 0, 6, 0, 0),
(103, 'Is Final Modernisation Quotation', 'set_mod_quot_final.php', 0, 6, 0, 0),
(104, 'Generate BOQ', 'generate_boq.php', 0, 0, 0, 0),
(105, 'Generated BOQ List', 'boq_generated.php', 0, 0, 0, 0),
(106, 'View BOQ Detail', 'view_detail_boq.php', 0, 0, 0, 0),
(107, 'Generate Purchase Order On BOQ', 'generate_boq_po.php', 0, 0, 0, 0),
(108, 'Add Quotation For On Call', 'add_oncall_quotation.php', 0, 0, 0, 0),
(109, 'Oncall Quotation List', 'oncall_quot_list.php', 1, 6, 0, 0),
(110, 'View Oncall Quotation Detail', 'view_oncall_quot_detail.php', 0, 0, 0, 0),
(111, 'Print Oncall Quotation', 'print_oncall_quatation.php', 0, 0, 0, 0),
(112, 'Is Final Oncall Quotation', 'set_oncall_quot_final.php', 0, 0, 0, 0),
(113, 'Make Payment For Oncall', 'payment_for_oncall.php', 1, 0, 0, 0),
(114, 'Oncall Payment List', 'oncall_payment_list.php', 1, 0, 0, 0),
(115, 'Add Job Activity Type', 'add_job_activity_type.php', 0, 8, 0, 0),
(116, 'Add New Job Detail', 'add_job_detail.php', 1, 8, 0, 0),
(117, 'Job Detail List', 'job_list.php', 0, 8, 0, 0),
(118, 'Update Job Status', 'add_job_status.php', 0, 8, 0, 0),
(119, 'View Job Detail', 'view_job_detail.php', 0, 8, 0, 0),
(120, 'Add Job Activity ', 'add_job_activity.php', 0, 8, 0, 0),
(121, 'Add Job Document', 'add_job_document.php', 0, 8, 0, 0),
(122, 'Add PWD Document Status', 'update_pwddoc_status.php', 0, 8, 0, 0),
(123, 'Add Job Handover Date', 'send_handover.php', 0, 8, 0, 0),
(124, 'Download A1 Form', 'download_a1_form.php', 0, 8, 0, 0),
(125, 'Download B1 Form', 'download_b1_form.php', 0, 8, 0, 0),
(126, 'Download B17 Form', 'download_b17_form.php', 0, 8, 0, 0),
(127, 'Print Handover Certificate', 'print_handover_certificate', 0, 8, 0, 0),
(128, 'Add Payment', 'make_payment.php', 1, 8, 0, 0),
(129, 'NI Job Payment List', 'payment_list.php', 1, 8, 0, 0),
(130, 'Add Job Status', 'add_job_status.php', 0, 8, 0, 0),
(131, 'NI Payment Invoice', 'invoice_list.php', 1, 8, 0, 0),
(132, 'Installation Job', 'installation_list.php', 1, 8, 0, 0),
(133, 'AMC JOB', 'amc_job_list.php', 1, 8, 0, 0),
(134, 'AMC Payment Invoice', 'amc_payment_list.php', 1, 8, 0, 0),
(135, 'AMC Invoices', 'amc_invoice_list.php', 1, 8, 0, 0),
(136, 'Accounts', '#', 1, 0, 0, 1),
(137, 'Site Expenses List', 'site_expense_list.php', 1, 136, 0, 0),
(138, 'Type Of Lift', 'lift_gear_type.php', 1, 2, 0, 0),
(139, 'Cabin Subtypes Prizes', 'add_cabin_subtype.php', 1, 2, 29, 0),
(140, 'Landing door Prizes', 'landing_door_subtype.php', 1, 2, 26, 0),
(141, 'WIRING PLUGABLE HARNES', 'add_harnes.php', 1, 2, 0, 0),
(142, 'Add ARD Type', 'add_ard_type.php', 1, 2, 0, 0),
(143, 'Car Bracket & Counter Bracket', 'add_bracket.php', 1, 2, 0, 0),
(144, 'COP Type', 'add_cop_type.php', 0, 2, 0, 0),
(145, 'GOVERNER SAFETY ROPE', 'governor_rop.php', 1, 2, 0, 0),
(146, 'Car Door SubType', 'car_door_subtype.php', 1, 2, 28, 0),
(147, 'LOP Type', 'lop_type.php', 1, 2, 0, 0),
(148, 'Other material', 'other_material.php', 1, 2, 0, 0),
(149, 'Cop Main type', 'add_cop_main_type.php', 1, 2, 144, 0),
(150, 'Lop Main Type', 'lop_main_type.php', 1, 2, 147, 0),
(151, 'Attedance', '#', 0, 1, 0, 0),
(152, 'Wire rope', 'add_wire_rope_main_type.php', 1, 2, 0, 0),
(153, 'Guide Rail', 'add_guiderail.php', 1, 2, 0, 0),
(154, 'Counter Weight', 'counter_weight.php', 1, 2, 0, 0),
(155, 'AMC Renewals<br>Quotation list', 'amc_renewals_quatation_list.php', 1, 6, 0, 0),
(156, 'Modernization<br>Quotation list', 'modern_quot_list.php', 1, 6, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_role`
--

CREATE TABLE `tbl_role` (
  `role_id` int(11) NOT NULL,
  `role` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_role`
--

INSERT INTO `tbl_role` (`role_id`, `role`) VALUES
(1, 'Admin'),
(2, 'Account'),
(3, 'Manager'),
(5, 'QA Test'),
(6, 'Sales Executive'),
(7, 'Sales Engineer'),
(8, 'Sales coordinator'),
(9, 'Service Engineer'),
(10, 'Office Boy'),
(11, 'HR Admin'),
(12, 'Telecalling'),
(14, 'BDE');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_same_quatation_forsamelead`
--

CREATE TABLE `tbl_same_quatation_forsamelead` (
  `same_quatation_forsamelead_id` int(11) NOT NULL,
  `quatation_id` int(11) NOT NULL,
  `quatation_no` varchar(255) NOT NULL,
  `quatation_date` date NOT NULL,
  `quatation_edition` varchar(255) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  `lift_type` int(11) NOT NULL,
  `capacity` varchar(255) NOT NULL,
  `speed` varchar(255) NOT NULL,
  `car_travel` varchar(255) NOT NULL,
  `no_of_stops` varchar(255) NOT NULL,
  `no_of_openings` varchar(255) NOT NULL,
  `no_of_floors` varchar(255) NOT NULL,
  `floors_designations` varchar(255) NOT NULL,
  `cabin_type` int(11) NOT NULL,
  `cabin_flooring` int(11) NOT NULL,
  `cabin_ceiling` int(11) NOT NULL,
  `cabin_air_system` int(11) NOT NULL,
  `cabin_color` varchar(255) NOT NULL,
  `light_fitting` varchar(255) NOT NULL,
  `car_enterance` int(11) NOT NULL,
  `landing_enterance` int(11) NOT NULL,
  `car_flatform` varchar(255) NOT NULL,
  `shafts_width` varchar(255) NOT NULL,
  `shafts_depth` varchar(255) NOT NULL,
  `req_machine_room` varchar(255) NOT NULL,
  `machine_make` varchar(255) NOT NULL,
  `machine_capacity` varchar(255) NOT NULL,
  `req_drive` varchar(255) NOT NULL,
  `req_drive_capacity` varchar(255) NOT NULL,
  `main_supply_system` varchar(255) NOT NULL,
  `auxl_supply_system` varchar(255) NOT NULL,
  `control_panel` varchar(255) NOT NULL,
  `control_panel_type` varchar(255) NOT NULL,
  `signals` varchar(255) NOT NULL,
  `dbg_calculation` varchar(255) NOT NULL,
  `car_internal_width` varchar(255) NOT NULL,
  `car_internal_depth` varchar(255) NOT NULL,
  `car_internal_height` varchar(255) NOT NULL,
  `standerd_feaures` varchar(255) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `lift_qnty` varchar(255) NOT NULL,
  `ard_device` decimal(10,2) NOT NULL,
  `pwd_amt` decimal(10,2) NOT NULL,
  `power_backup` varchar(255) NOT NULL,
  `overload_device` decimal(10,2) NOT NULL,
  `fabricated_structure` decimal(10,2) NOT NULL,
  `pit_depth` varchar(255) NOT NULL,
  `bamboo_scaf_amt` varchar(255) NOT NULL,
  `electrical_work_amt` varchar(255) DEFAULT NULL,
  `final_amount` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `gst_show` varchar(255) NOT NULL,
  `is_final` tinyint(4) DEFAULT NULL,
  `quot_final_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_selected_quotation_material`
--

CREATE TABLE `tbl_selected_quotation_material` (
  `id` int(100) NOT NULL,
  `quotation_material_name` varchar(255) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `prize` varchar(255) NOT NULL,
  `lead_id` int(100) NOT NULL,
  `quatation_id` int(100) NOT NULL,
  `material_id` int(100) NOT NULL,
  `operator_type` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_selected_quotation_material`
--

INSERT INTO `tbl_selected_quotation_material` (`id`, `quotation_material_name`, `quantity`, `prize`, `lead_id`, `quatation_id`, `material_id`, `operator_type`) VALUES
(1, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '28 Set', '4000', 4, 1, 3, 1),
(2, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '4 Set', '20000', 4, 1, 4, 1),
(3, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '4 Set', '1500', 4, 1, 5, 1),
(4, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '4 Set', '752', 4, 1, 6, 1),
(5, 'CARGET T ONLY FOR MANUAL LIFT', '4', '1000', 4, 1, 7, 1),
(6, 'DOOR OPEN BELL FOR MANUAL LIFT', '4 Set', '1500', 4, 1, 8, 1),
(7, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '40', '215000', 4, 1, 9, 1),
(8, 'FINAL LIMIT CAMP 10FT', '4 Set', '5000', 4, 1, 10, 1),
(9, 'CABLE HENGER YELLOW', '12 Set', '2256', 4, 1, 11, 1),
(10, 'JUNCTION BOX & CARTOP JUNCTION AND MAINTENANCE BOX', '4 Set', '15000', 4, 1, 12, 1),
(11, 'MAGNET SQR SET', '84 Set', '2604', 4, 1, 13, 1),
(12, 'PENCIL READ', '16 Set', '4000', 4, 1, 14, 1),
(13, 'PIT SWITCH BOX', '8 Set', '1504', 4, 1, 15, 1),
(14, 'TARMINAL PATA WITH G. CLIP BIG AND HARDWARE', '24 Set', '4512', 4, 1, 16, 1),
(15, 'TARMINAL SWITCH O/S TYPE', '24 Set', '9000', 4, 1, 17, 1),
(16, 'WIRE TIE', '4 Set', '500', 4, 1, 18, 1),
(17, 'POWER WIRE FOR MOTOR 2.5 SQMM 4 CORE (6 MTR)', '4 Set', '3500', 4, 1, 19, 1),
(18, 'GEAR OIL 90 NO', '4 litre', '3752', 4, 1, 20, 1),
(19, 'GREACE', '4 Packet', '500', 4, 1, 21, 1),
(20, 'COTTON WEASTE 1 KG', '4 Kg', '500', 4, 1, 22, 1),
(21, 'CWT GUIDE CLIP SMALL WITH HARDWARE', '4 Set', '0', 4, 1, 23, 1),
(22, 'EARTH - WIRE.BIG 3 KG GALVENISE', '4 Set', '500', 4, 1, 24, 1),
(23, 'EARTH - WIRE SMALL Â 0.5 MM', '4 Set', '1624', 4, 1, 25, 1),
(24, 'EARTHING BRACKET', '4 Set', '500', 4, 1, 26, 1),
(25, 'HARDWARE WITH FASTNER For G+6', '4 Set', '46000', 4, 1, 27, 1),
(26, 'FLEXIBLE PIPE 3/4\"', '4 Set', '1376', 4, 1, 28, 1),
(27, 'MACHINE RUBBER', '4 Set', '1400', 4, 1, 29, 1),
(28, 'SADDLE BOX 3/4\"', '4 Set', '500', 4, 1, 30, 1),
(29, 'Chequered Plate', 'NULL', '2500', 4, 1, 31, 1),
(30, 'Standard False Ceiling', 'NULL', '0', 4, 1, 32, 1),
(31, 'CABIN S.S HAIRLINE FINSIH 4 PASSANGER', '4Unit', '225000', 4, 1, 33, 1),
(32, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 4, 1, 34, 1),
(33, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 700 CLEAR OPENING', '28Unit', '122500', 4, 1, 35, 1),
(34, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 4, 1, 36, 1),
(35, '', '0Unit', '0', 4, 1, 37, 1),
(36, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', '4', '300000', 4, 1, 38, 1),
(37, 'GEARED MACHINE UNIT 4 PASSENGER', '4', '277500', 4, 1, 39, 1),
(38, 'WIRING PLUGABLE HARNES FOR G+6', '4', '87500', 4, 1, 40, 1),
(39, 'Two Phase ARD', '4', '48000', 4, 1, 41, 1),
(40, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+6', '4 Set', '45000', 4, 1, 42, 1),
(41, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 4 PASANGER', '4 Set', '120000', 4, 1, 43, 1),
(42, 'IMPERFORATE MANUAL CABIN DOOR', 'NULL', 'NULL', 4, 1, 44, 1),
(43, 'IMPERFORATE MANUAL CABIN DOOR 700 CLEAR OPENING', '4Unit', '29000', 4, 1, 45, 1),
(44, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '4Unit', '42500', 4, 1, 46, 1),
(45, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+6', '52 mts', '16900', 4, 1, 47, 1),
(46, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+6', '28 Set', '612500', 4, 1, 48, 1),
(47, 'TRUFFING PLASTICG+6', '19', '4275', 4, 1, 49, 1),
(48, 'FAN', '4', '2125', 4, 1, 54, 1),
(49, 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+6', '85.5 mtr', '11200.5', 4, 1, 50, 1),
(50, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '28 Set', '4000', 4, 2, 3, 1),
(51, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '4 Set', '20000', 4, 2, 4, 1),
(52, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '4 Set', '1500', 4, 2, 5, 1),
(53, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '4 Set', '752', 4, 2, 6, 1),
(54, 'CARGET T ONLY FOR MANUAL LIFT', '4', '1000', 4, 2, 7, 1),
(55, 'DOOR OPEN BELL FOR MANUAL LIFT', '4 Set', '1500', 4, 2, 8, 1),
(56, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '40', '215000', 4, 2, 9, 1),
(57, 'FINAL LIMIT CAMP 10FT', '4 Set', '5000', 4, 2, 10, 1),
(58, 'CABLE HENGER YELLOW', '12 Set', '2256', 4, 2, 11, 1),
(59, 'JUNCTION BOX & CARTOP JUNCTION AND MAINTENANCE BOX', '4 Set', '15000', 4, 2, 12, 1),
(60, 'MAGNET SQR SET', '84 Set', '2604', 4, 2, 13, 1),
(61, 'PENCIL READ', '16 Set', '4000', 4, 2, 14, 1),
(62, 'PIT SWITCH BOX', '8 Set', '1504', 4, 2, 15, 1),
(63, 'TARMINAL PATA WITH G. CLIP BIG AND HARDWARE', '24 Set', '4512', 4, 2, 16, 1),
(64, 'TARMINAL SWITCH O/S TYPE', '24 Set', '9000', 4, 2, 17, 1),
(65, 'WIRE TIE', '4 Set', '500', 4, 2, 18, 1),
(66, 'POWER WIRE FOR MOTOR 2.5 SQMM 4 CORE (6 MTR)', '4 Set', '3500', 4, 2, 19, 1),
(67, 'GEAR OIL 90 NO', '4 litre', '3752', 4, 2, 20, 1),
(68, 'GREACE', '4 Packet', '500', 4, 2, 21, 1),
(69, 'COTTON WEASTE 1 KG', '4 Kg', '500', 4, 2, 22, 1),
(70, 'CWT GUIDE CLIP SMALL WITH HARDWARE', '4 Set', '0', 4, 2, 23, 1),
(71, 'EARTH - WIRE.BIG 3 KG GALVENISE', '4 Set', '500', 4, 2, 24, 1),
(72, 'EARTH - WIRE SMALL Â 0.5 MM', '4 Set', '1624', 4, 2, 25, 1),
(73, 'EARTHING BRACKET', '4 Set', '500', 4, 2, 26, 1),
(74, 'HARDWARE WITH FASTNER For G+6', '4 Set', '46000', 4, 2, 27, 1),
(75, 'FLEXIBLE PIPE 3/4\"', '4 Set', '1376', 4, 2, 28, 1),
(76, 'MACHINE RUBBER', '4 Set', '1400', 4, 2, 29, 1),
(77, 'SADDLE BOX 3/4\"', '4 Set', '500', 4, 2, 30, 1),
(78, 'Chequered Plate', 'NULL', '2500', 4, 2, 31, 1),
(79, 'Standard False Ceiling', 'NULL', '0', 4, 2, 32, 1),
(80, 'CABIN S.S HAIRLINE FINSIH 4 PASSANGER', '4Unit', '225000', 4, 2, 33, 1),
(81, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 4, 2, 34, 1),
(82, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 700 CLEAR OPENING', '28Unit', '122500', 4, 2, 35, 1),
(83, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 4, 2, 36, 1),
(84, '', '0Unit', '0', 4, 2, 37, 1),
(85, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 4 PASSENGER 5 HP', '4', '300000', 4, 2, 38, 1),
(86, 'GEARED MACHINE UNIT 4 PASSENGER', '4', '277500', 4, 2, 39, 1),
(87, 'WIRING PLUGABLE HARNES FOR G+6', '4', '87500', 4, 2, 40, 1),
(88, 'Two Phase ARD', '4', '48000', 4, 2, 41, 1),
(89, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+6', '4 Set', '45000', 4, 2, 42, 1),
(90, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 4 PASANGER', '4 Set', '120000', 4, 2, 43, 1),
(91, 'IMPERFORATE MANUAL CABIN DOOR', 'NULL', 'NULL', 4, 2, 44, 1),
(92, 'IMPERFORATE MANUAL CABIN DOOR 700 CLEAR OPENING', '4Unit', '29000', 4, 2, 45, 1),
(93, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '4Unit', '42500', 4, 2, 46, 1),
(94, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+6', '52 mts', '16900', 4, 2, 47, 1),
(95, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+6', '28 Set', '612500', 4, 2, 48, 1),
(96, 'TRUFFING PLASTICG+6', '19', '4275', 4, 2, 49, 1),
(97, 'FAN', '4', '2125', 4, 2, 54, 1),
(98, 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+6', '85.5 mtr', '11200.5', 4, 2, 50, 1),
(99, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '4 Set', '1000', 5, 3, 3, 1),
(100, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '1 Set', '5000', 5, 3, 4, 1),
(101, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '1 Set', '375', 5, 3, 5, 1),
(102, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '1 Set', '188', 5, 3, 6, 1),
(103, 'CARGET T ONLY FOR MANUAL LIFT', '1', '250', 5, 3, 7, 1),
(104, 'DOOR OPEN BELL FOR MANUAL LIFT', '1 Set', '375', 5, 3, 8, 1),
(105, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '30 Set', '6000', 10, 4, 3, 1),
(106, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '6 Set', '30000', 10, 4, 4, 1),
(107, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '6 Set', '2250', 10, 4, 5, 1),
(108, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '6 Set', '1128', 10, 4, 6, 1),
(109, 'CARGET T ONLY FOR MANUAL LIFT', '6', '1500', 10, 4, 7, 1),
(110, 'DOOR OPEN BELL FOR MANUAL LIFT', '6 Set', '2250', 10, 4, 8, 1),
(111, 'DOOR SAFETUY SENSOR  ONLY FOR AUTOMATIC LIFT', '7', '52500', 9, 5, 1, 2),
(112, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '204 Set', '12000', 9, 6, 3, 1),
(113, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '12 Set', '60000', 9, 6, 4, 1),
(114, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '12 Set', '4500', 9, 6, 5, 1),
(115, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '12 Set', '2256', 9, 6, 6, 1),
(116, 'CARGET T ONLY FOR MANUAL LIFT', '12', '3000', 9, 6, 7, 1),
(117, 'DOOR OPEN BELL FOR MANUAL LIFT', '12 Set', '4500', 9, 6, 8, 1),
(118, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '204 Set', '12000', 9, 7, 3, 1),
(119, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '12 Set', '60000', 9, 7, 4, 1),
(120, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '12 Set', '4500', 9, 7, 5, 1),
(121, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '12 Set', '2256', 9, 7, 6, 1),
(122, 'CARGET T ONLY FOR MANUAL LIFT', '12', '3000', 9, 7, 7, 1),
(123, 'DOOR OPEN BELL FOR MANUAL LIFT', '12 Set', '4500', 9, 7, 8, 1),
(124, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '204 Set', '12000', 9, 8, 3, 1),
(125, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '12 Set', '60000', 9, 8, 4, 1),
(126, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '12 Set', '4500', 9, 8, 5, 1),
(127, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '12 Set', '2256', 9, 8, 6, 1),
(128, 'CARGET T ONLY FOR MANUAL LIFT', '12', '3000', 9, 8, 7, 1),
(129, 'DOOR OPEN BELL FOR MANUAL LIFT', '12 Set', '4500', 9, 8, 8, 1),
(130, 'DOOR SAFETUY SENSOR  ONLY FOR AUTOMATIC LIFT', '14', '105000', 11, 9, 1, 2),
(131, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '238 Set', '17000', 8, 10, 3, 1),
(132, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '17 Set', '85000', 8, 10, 4, 1),
(133, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '17 Set', '6375', 8, 10, 5, 1),
(134, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '17 Set', '3196', 8, 10, 6, 1),
(135, 'CARGET T ONLY FOR MANUAL LIFT', '17', '4250', 8, 10, 7, 1),
(136, 'DOOR OPEN BELL FOR MANUAL LIFT', '17 Set', '6375', 8, 10, 8, 1),
(137, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '30 Set', '3000', 28, 11, 3, 1),
(138, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '3 Set', '15000', 28, 11, 4, 1),
(139, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '3 Set', '1125', 28, 11, 5, 1),
(140, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '3 Set', '564', 28, 11, 6, 1),
(141, 'CARGET T ONLY FOR MANUAL LIFT', '3', '750', 28, 11, 7, 1),
(142, 'DOOR OPEN BELL FOR MANUAL LIFT', '3 Set', '1125', 28, 11, 8, 1),
(143, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '2 Set', '1000', 10, 12, 3, 1),
(144, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '1 Set', '5000', 10, 12, 4, 1),
(145, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '1 Set', '375', 10, 12, 5, 1),
(146, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '1 Set', '188', 10, 12, 6, 1),
(147, 'CARGET T ONLY FOR MANUAL LIFT', '1', '250', 10, 12, 7, 1),
(148, 'DOOR OPEN BELL FOR MANUAL LIFT', '1 Set', '375', 10, 12, 8, 1),
(149, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 6 MM & 10 MM', '4', '21500', 10, 12, 9, 1),
(150, 'FINAL LIMIT CAMP 10FT', '1 Set', '1250', 10, 12, 10, 1),
(151, 'CABLE HENGER YELLOW', '3 Set', '564', 10, 12, 11, 1),
(152, 'JUNCTION BOX & CARTOP JUNCTION AND MAINTENANCE BOX', '1 Set', '3750', 10, 12, 12, 1),
(153, 'MAGNET SQR SET', '6 Set', '186', 10, 12, 13, 1),
(154, 'PENCIL READ', '4 Set', '1000', 10, 12, 14, 1),
(155, 'PIT SWITCH BOX', '2 Set', '376', 10, 12, 15, 1),
(156, 'TARMINAL PATA WITH G. CLIP BIG AND HARDWARE', '6 Set', '1128', 10, 12, 16, 1),
(157, 'TARMINAL SWITCH O/S TYPE', '6 Set', '2250', 10, 12, 17, 1),
(158, 'WIRE TIE', '1 Set', '125', 10, 12, 18, 1),
(159, 'POWER WIRE FOR MOTOR 2.5 SQMM 4 CORE (6 MTR)', '1 Set', '875', 10, 12, 19, 1),
(160, 'GEAR OIL 90 NO', '1 litre', '938', 10, 12, 20, 1),
(161, 'GREACE', '1 Packet', '125', 10, 12, 21, 1),
(162, 'COTTON WEASTE 1 KG', '1 Kg', '125', 10, 12, 22, 1),
(163, 'CWT GUIDE CLIP SMALL WITH HARDWARE', '1 Set', '0', 10, 12, 23, 1),
(164, 'EARTH - WIRE.BIG 3 KG GALVENISE', '1 Set', '125', 10, 12, 24, 1),
(165, 'EARTH - WIRE SMALL Â 0.5 MM', '1 Set', '406', 10, 12, 25, 1),
(166, 'EARTHING BRACKET', '1 Set', '125', 10, 12, 26, 1),
(167, 'HARDWARE WITH FASTNER For G+1', '1 Set', '4000', 10, 12, 27, 1),
(168, 'FLEXIBLE PIPE 3/4\"', '1 Set', '344', 10, 12, 28, 1),
(169, 'MACHINE RUBBER', '1 Set', '350', 10, 12, 29, 1),
(170, 'SADDLE BOX 3/4\"', '1 Set', '125', 10, 12, 30, 1),
(171, 'Chequered Plate', 'NULL', '2500', 10, 12, 31, 1),
(172, 'Designer False Ceiling', 'NULL', '0', 10, 12, 32, 1),
(173, '', '1Unit', '0', 10, 12, 33, 1),
(174, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION', 'NULL', 'NULL', 10, 12, 34, 1),
(175, 'M.S.TELESCOPIC MANUAL LANDING DOOR WITH SMALL VISION & DOOR FRAME IN 600 CLEAR OPENING', '2Unit', '27676', 10, 12, 35, 1),
(176, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 10, 12, 36, 1),
(177, '', '2Unit', '0', 10, 12, 37, 1),
(178, '', '1', '0', 10, 12, 38, 1),
(179, '', '1', '0', 10, 12, 39, 1),
(180, 'WIRING PLUGABLE HARNES FOR G+1', '1', '13750', 10, 12, 40, 1),
(181, '', '1', '0', 10, 12, 41, 1),
(182, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+1', '1 Set', '5000', 10, 12, 42, 1),
(183, '', '1 Set', '0', 10, 12, 43, 1),
(184, 'S,S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION ', 'NULL', 'NULL', 10, 12, 44, 1),
(185, 'S,S.TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION DOOR 600 CLEAR OPENING', '1Unit', '26888', 10, 12, 45, 1),
(186, 'C.O.P WITH  INDIAN SWITCH WITH SURFACE MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1Unit', '10625', 10, 12, 46, 1),
(187, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+1', '20 mts', '1625', 10, 12, 47, 1),
(188, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+1', '2 Set', '12500', 10, 12, 48, 1),
(189, 'TRUFFING PLASTICG+1', '9', '2025', 10, 12, 49, 1),
(190, 'BLOWER', '1', '', 10, 12, 54, 1),
(191, 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+1', '33 mtr', '4323', 10, 12, 50, 1),
(192, 'LANDING LOCK SET WITH HARDWARE ONLY FOR MANUAL LIFT', '10 Set', '1000', 32, 13, 3, 1),
(193, 'RCR CAMP SET OLYMPUS TYPE ONLY FOR MANUAL LIFT', '1 Set', '5000', 32, 13, 4, 1),
(194, 'CARGET ANGLE ONLY FOR MANUAL LIFT', '1 Set', '375', 32, 13, 5, 1),
(195, 'CAR GEAT SAFETY SWITCH ONLY FOR MANUAL LIFT', '1 Set', '188', 32, 13, 6, 1),
(196, 'CARGET T ONLY FOR MANUAL LIFT', '1', '250', 32, 13, 7, 1),
(197, 'DOOR OPEN BELL FOR MANUAL LIFT', '1 Set', '375', 32, 13, 8, 1),
(198, 'CAR & COUNTER WEIGHT GUIDE RAIL Â WITH HARDWARE 16 MM & 10 MM', '13.5', '114750', 32, 13, 9, 1),
(199, 'FINAL LIMIT CAMP 10FT', '1 Set', '1250', 32, 13, 10, 1),
(200, 'CABLE HENGER YELLOW', '3 Set', '564', 32, 13, 11, 1),
(201, 'JUNCTION BOX & CARTOP JUNCTION AND MAINTENANCE BOX', '1 Set', '3750', 32, 13, 12, 1),
(202, 'MAGNET SQR SET', '30 Set', '930', 32, 13, 13, 1),
(203, 'PENCIL READ', '4 Set', '1000', 32, 13, 14, 1),
(204, 'PIT SWITCH BOX', '2 Set', '376', 32, 13, 15, 1),
(205, 'TARMINAL PATA WITH G. CLIP BIG AND HARDWARE', '6 Set', '1128', 32, 13, 16, 1),
(206, 'TARMINAL SWITCH O/S TYPE', '6 Set', '2250', 32, 13, 17, 1),
(207, 'WIRE TIE', '1 Set', '125', 32, 13, 18, 1),
(208, 'POWER WIRE FOR MOTOR 2.5 SQMM 4 CORE (6 MTR)', '1 Set', '875', 32, 13, 19, 1),
(209, 'GEAR OIL 90 NO', '1 litre', '938', 32, 13, 20, 1),
(210, 'GREACE', '1 Packet', '125', 32, 13, 21, 1),
(211, 'COTTON WEASTE 1 KG', '1 Kg', '125', 32, 13, 22, 1),
(212, 'CWT GUIDE CLIP SMALL WITH HARDWARE', '1 Set', '0', 32, 13, 23, 1),
(213, 'EARTH - WIRE.BIG 3 KG GALVENISE', '1 Set', '125', 32, 13, 24, 1),
(214, 'EARTH - WIRE SMALL Â 0.5 MM', '1 Set', '406', 32, 13, 25, 1),
(215, 'EARTHING BRACKET', '1 Set', '125', 32, 13, 26, 1),
(216, '', '1 Set', '0', 32, 13, 27, 1),
(217, 'FLEXIBLE PIPE 3/4\"', '1 Set', '344', 32, 13, 28, 1),
(218, 'MACHINE RUBBER', '1 Set', '350', 32, 13, 29, 1),
(219, 'SADDLE BOX 3/4\"', '1 Set', '125', 32, 13, 30, 1),
(220, 'Chequered Plate', 'NULL', '2500', 32, 13, 31, 1),
(221, 'Standard False Ceiling', 'NULL', '0', 32, 13, 32, 1),
(222, 'CABIN M.S POWDER COATED REGULAR 8 PASSANGER', '1Unit', '34375', 32, 13, 33, 1),
(223, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 32, 13, 34, 1),
(224, 'COLLAPSIBLE MANUAL LANDING DOOR WITH DOOR FRAME 600 CLEAR OPENING', '10Unit', '62500', 32, 13, 35, 1),
(225, 'M S COLLAPSIBLE MANUAL LANDING DOOR', 'NULL', 'NULL', 32, 13, 36, 1),
(226, '', '0Unit', '0', 32, 13, 37, 1),
(227, 'CONTROL PANEL FOR GEARED MANUAL LIFT WITH V3F DRIVE FOR 8 PASSENGER 7.5 HP', '1', '65875', 32, 13, 38, 1),
(228, 'GEARED MACHINE UNIT 8 PASSENGER', '1', '89375', 32, 13, 39, 1),
(229, 'WIRING PLUGABLE HARNES FOR G+8', '1', '26875', 32, 13, 40, 1),
(230, 'Two Phase ARD', '1', '38000', 32, 13, 41, 1),
(231, 'CAR BRACKET & COUNTER WEIGHT BRACKET PAIR(GP BRACKET) G+8', '1 Set', '13500', 32, 13, 42, 1),
(232, 'CAR & COUNTER WEIGHT FRAME SET GEARED 1ST 1 STANDARD ROPING 8 PASANGER', '1 Set', '31875', 32, 13, 43, 1),
(233, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION', 'NULL', 'NULL', 32, 13, 44, 1),
(234, 'M.S TELESCOPIC MANUAL CABIN DOOR WITH SMALL VISION & 600 CLEAR OPENING', '1Unit', '13225', 32, 13, 45, 1),
(235, 'C.O.P WITH  INDIAN SWITCH WITH FLUSH MOUNTED S.S.HAIRLINE FOR MANUAL LIFT', '1Unit', '10000', 32, 13, 46, 1),
(236, 'OVERSPEED GOVERNER SAFETY ROPE 8 MM G+8', '64 mts', '5200', 32, 13, 47, 1),
(237, 'L.O.P WITH B.S.T SWITCH WITH SURFACE MOUNTED LINEN FINISH FOR G+8', '10 Set', '281250', 32, 13, 48, 1),
(238, 'TRUFFING PLASTICG+8', '23', '5175', 32, 13, 49, 1),
(239, 'FAN', '1', '2125', 32, 13, 54, 1),
(240, 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+8', '142 mtr', '18602', 32, 13, 50, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_site`
--

CREATE TABLE `tbl_site` (
  `site_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `site_name` varchar(255) NOT NULL,
  `site_address` varchar(255) NOT NULL,
  `status` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_site`
--

INSERT INTO `tbl_site` (`site_id`, `customer_id`, `site_name`, `site_address`, `status`) VALUES
(1, 1, 'SILVER NEST', 'Dhayari', NULL),
(2, 2, 'BLUEMARK SERVICES', 'Palm Square, Andheri East, Mumbai, Maharashtra – 400069', NULL),
(3, 3, 'BLUEMARK SERVICES', 'Palm Square, Andheri East, Mumbai, Maharashtra – 400069', NULL),
(4, 4, 'SILVER NEST', 'Dhayari', NULL),
(5, 5, 'INFOTONIX NETWORKS', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL),
(6, 6, 'SILVER NEST', 'Dhayari', NULL),
(7, 7, 'NEXA2', 'Nexa3', NULL),
(8, 8, 'TEST', 'test', NULL),
(9, 9, 'SKYONIX SOLUTIONS', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', NULL),
(10, 10, 'NOVASOFT LABS', '18 MG Road, Pune, Maharashtra', NULL),
(11, 11, 'NOVASOFT LABS', '18 MG Road, Pune, Maharashtra', NULL),
(12, 12, 'NOVASOFT LABS', '18 MG Road, Pune, Maharashtra', NULL),
(13, 13, 'NOVASOFT LABS', '18 MG Road, Pune, Maharashtra', NULL),
(14, 14, 'PIXELWAVE SYSTEMS', '45 Ring Road, thane', NULL),
(15, 15, 'NOVASOFT LABS', '18 MG Road, Pune, Maharashtra', NULL),
(16, 16, 'NEXORA TECHNOLOGIES PVT. LTD.', '22 Park Street, Mumbai, Maharashtra', NULL),
(17, 17, 'SKYONIX SOLUTIONS', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', NULL),
(18, 18, 'SILVER NEST', 'Dhayari', NULL),
(19, 19, 'INFOTONIX NETWORKS', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL),
(20, 20, 'NEXA3', 'Dhayari 411041', NULL),
(21, 21, 'NEXA3', 'Dhayari 411041', NULL),
(22, 22, 'PIXELWAVE SYSTEMS', '45 Ring Road, thane', NULL),
(23, 23, 'NEXA1', 'Dhayari1', NULL),
(24, 24, 'NEXA2', 'Dhayari123', NULL),
(25, 25, 'SKYONIX SOLUTIONS', 'Plot 12, IT Park, Gayatri Nagar, Nagpur, Maharashtra – 440022', NULL),
(26, 26, 'INFOTONIX NETWORKS', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL),
(27, 27, 'INFOTONIX NETWORKS', 'Sector 2, New Panvel East, Navi Mumbai, Maharashtra – 41020', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_site_expenses`
--

CREATE TABLE `tbl_site_expenses` (
  `site_expense_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `site_id` int(11) NOT NULL,
  `expense_amt` decimal(10,2) NOT NULL,
  `payment_mod` varchar(255) NOT NULL,
  `expense_habdover_id` int(11) NOT NULL,
  `narration` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_site_expenses`
--

INSERT INTO `tbl_site_expenses` (`site_expense_id`, `date`, `site_id`, `expense_amt`, `payment_mod`, `expense_habdover_id`, `narration`) VALUES
(1, '2025-11-21', 2, 2300.00, 'Cash', 1, 'cash'),
(2, '2025-11-21', 9, 34677.00, 'Cash', 4, 'cash'),
(3, '2025-11-10', 12, 768888.00, 'Cash', 4, 'cahs'),
(4, '2025-11-12', 16, 120000.00, 'Cash', 5, 'cash'),
(5, '2025-11-12', 22, 32000.00, 'Cash', 2, 'cash'),
(6, '2025-11-10', 25, 54000.00, 'Cash', 4, 'full payment');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ss_telescopic`
--

CREATE TABLE `tbl_ss_telescopic` (
  `Id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `prize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_status`
--

CREATE TABLE `tbl_status` (
  `status_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_stock`
--

CREATE TABLE `tbl_stock` (
  `stock_id` int(11) NOT NULL,
  `generated_key` varchar(255) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `recieved_date` date NOT NULL,
  `material_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tax_add_to_quat`
--

CREATE TABLE `tbl_tax_add_to_quat` (
  `quat_tax_id` int(11) NOT NULL,
  `quatation_id` int(11) NOT NULL,
  `tax_id` int(11) NOT NULL,
  `tax_amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tax_detail`
--

CREATE TABLE `tbl_tax_detail` (
  `tax_id` int(11) NOT NULL,
  `tax_name` varchar(255) NOT NULL,
  `tax_percentage` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_tax_detail`
--

INSERT INTO `tbl_tax_detail` (`tax_id`, `tax_name`, `tax_percentage`) VALUES
(1, 'GST', '18'),
(2, 'VAT', '10');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tax_to_revised_quat`
--

CREATE TABLE `tbl_tax_to_revised_quat` (
  `revised_quat_tax_id` int(11) NOT NULL,
  `revised_quatation_id` int(11) NOT NULL,
  `tax_id` int(11) NOT NULL,
  `tax_amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_todo`
--

CREATE TABLE `tbl_todo` (
  `todo_id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `user` int(11) NOT NULL,
  `purpose` varchar(255) NOT NULL,
  `todo_date` date NOT NULL,
  `time` varchar(255) NOT NULL,
  `venue` varchar(255) NOT NULL,
  `activity_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_todo`
--

INSERT INTO `tbl_todo` (`todo_id`, `lead_id`, `user`, `purpose`, `todo_date`, `time`, `venue`, `activity_id`) VALUES
(1, 1, 1, 'Follow up call 1', '2025-07-22', '12:00:00', 'Office', NULL),
(2, 1, 1, 'Follow up call 2', '2025-07-29', '12:00:00', 'Office', NULL),
(3, 1, 1, 'Follow up call 3', '2025-08-05', '12:00:00', 'Office', NULL),
(4, 1, 1, 'Follow up call 4', '2025-08-12', '12:00:00', 'Office', 0),
(5, 2, 1, 'Follow up call 1', '2025-08-21', '12:00:00', 'Office', NULL),
(6, 2, 1, 'Follow up call 2', '2025-08-28', '12:00:00', 'Office', NULL),
(7, 2, 1, 'Follow up call 3', '2025-09-04', '12:00:00', 'Office', NULL),
(8, 2, 1, 'Follow up call 4', '2025-09-11', '12:00:00', 'Office', NULL),
(9, 3, 1, 'Follow up call 1', '2025-08-21', '12:00:00', 'Office', NULL),
(10, 3, 1, 'Follow up call 2', '2025-08-28', '12:00:00', 'Office', NULL),
(11, 3, 1, 'Follow up call 3', '2025-09-04', '12:00:00', 'Office', NULL),
(12, 3, 1, 'Follow up call 4', '2025-09-11', '12:00:00', 'Office', NULL),
(13, 4, 1, 'Follow up call 1', '2025-11-04', '12:00:00', 'Office', NULL),
(14, 4, 1, 'Follow up call 2', '2025-11-11', '12:00:00', 'Office', NULL),
(15, 4, 1, 'Follow up call 3', '2025-11-18', '12:00:00', 'Office', NULL),
(16, 4, 1, 'Follow up call 4', '2025-11-25', '12:00:00', 'Office', 0),
(17, 0, 0, '', '0000-00-00', '08:07:00', '', NULL),
(18, 1, 0, '', '0000-00-00', '::00', '', NULL),
(19, 1, 0, '', '0000-00-00', '::00', '', NULL),
(20, 5, 1, 'Follow up call 1', '2025-11-06', '12:00:00', 'Office', NULL),
(21, 5, 1, 'Follow up call 2', '2025-11-13', '12:00:00', 'Office', NULL),
(22, 5, 1, 'Follow up call 3', '2025-11-20', '12:00:00', 'Office', NULL),
(23, 5, 1, 'Follow up call 4', '2025-11-27', '12:00:00', 'Office', NULL),
(24, 2, 2, 'testing', '2025-11-13', '09:05:00', 'Pune', NULL),
(25, 2, 1, 'call', '2025-11-12', '02:03:00', 'virtual', NULL),
(26, 2, 0, '', '0000-00-00', '::00', '', NULL),
(27, 2, 0, '', '0000-00-00', '::00', '', NULL),
(28, 6, 1, 'Follow up call 1', '2025-11-06', '12:00:00', 'Office', NULL),
(29, 6, 1, 'Follow up call 2', '2025-11-13', '12:00:00', 'Office', NULL),
(30, 6, 1, 'Follow up call 3', '2025-11-20', '12:00:00', 'Office', NULL),
(31, 6, 1, 'Follow up call 4', '2025-11-27', '03:00:00', 'Office', NULL),
(32, 7, 1, 'Follow up call 1', '2025-11-14', '12:00:00', 'Office', NULL),
(33, 7, 1, 'Follow up call 2', '2025-11-21', '12:00:00', 'Office', NULL),
(34, 7, 1, 'Follow up call 3', '2025-11-28', '12:00:00', 'Office', NULL),
(35, 7, 1, 'Follow up call 4', '2025-12-05', '12:00:00', 'Office', NULL),
(36, 7, 2, 'test', '2025-11-15', '17:17:00', 'pune', NULL),
(37, 8, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(38, 8, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(39, 8, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(40, 8, 1, 'Follow up call 4', '2025-11-18', '07:06:00', 'Office', 0),
(41, 9, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(42, 9, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(43, 9, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(44, 9, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(45, 10, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(46, 10, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(47, 10, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(48, 10, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(49, 11, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(50, 11, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(51, 11, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(52, 11, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(53, 12, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(54, 12, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(55, 12, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(56, 12, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(57, 13, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(58, 13, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(59, 13, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(60, 13, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(61, 14, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(62, 14, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(63, 14, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(64, 14, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(65, 15, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(66, 15, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(67, 15, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(68, 15, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(69, 16, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(70, 16, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(71, 16, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(72, 16, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(73, 17, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(74, 17, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(75, 17, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(76, 17, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(77, 18, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(78, 18, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(79, 18, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(80, 18, 1, 'Follow up call 4', '2025-12-10', '04:03:00', 'Office', NULL),
(81, 19, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(82, 19, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(83, 19, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(84, 19, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(85, 20, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(86, 20, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(87, 20, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(88, 20, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(89, 21, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(90, 21, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(91, 21, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(92, 21, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(93, 22, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(94, 22, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(95, 22, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(96, 22, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(97, 23, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(98, 23, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(99, 23, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(100, 23, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(101, 24, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(102, 24, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(103, 24, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(104, 24, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(105, 25, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(106, 25, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(107, 25, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(108, 25, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(109, 26, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(110, 26, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(111, 26, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(112, 26, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(113, 27, 1, 'Follow up call 1', '2025-11-19', '12:00:00', 'Office', NULL),
(114, 27, 1, 'Follow up call 2', '2025-11-26', '12:00:00', 'Office', NULL),
(115, 27, 1, 'Follow up call 3', '2025-12-03', '12:00:00', 'Office', NULL),
(116, 27, 1, 'Follow up call 4', '2025-12-10', '12:00:00', 'Office', NULL),
(117, 28, 1, 'Follow up call 1', '2025-11-20', '12:00:00', 'Office', NULL),
(118, 28, 1, 'Follow up call 2', '2025-11-27', '12:00:00', 'Office', NULL),
(119, 28, 1, 'Follow up call 3', '2025-12-04', '12:00:00', 'Office', NULL),
(120, 28, 1, 'Follow up call 4', '2025-12-11', '12:00:00', 'Office', NULL),
(121, 29, 1, 'Follow up call 1', '2025-11-21', '12:00:00', 'Office', NULL),
(122, 29, 1, 'Follow up call 2', '2025-11-28', '12:00:00', 'Office', NULL),
(123, 29, 1, 'Follow up call 3', '2025-12-05', '12:00:00', 'Office', NULL),
(124, 29, 1, 'Follow up call 4', '2025-12-12', '12:00:00', 'Office', NULL),
(125, 30, 1, 'Follow up call 1', '2025-11-21', '12:00:00', 'Office', NULL),
(126, 30, 1, 'Follow up call 2', '2025-11-28', '12:00:00', 'Office', NULL),
(127, 30, 1, 'Follow up call 3', '2025-12-05', '12:00:00', 'Office', NULL),
(128, 30, 1, 'Follow up call 4', '2025-12-12', '12:00:00', 'Office', NULL),
(129, 31, 1, 'Follow up call 1', '2025-11-22', '12:00:00', 'Office', NULL),
(130, 31, 1, 'Follow up call 2', '2025-11-29', '12:00:00', 'Office', NULL),
(131, 31, 1, 'Follow up call 3', '2025-12-06', '12:00:00', 'Office', NULL),
(132, 31, 1, 'Follow up call 4', '2025-12-13', '12:00:00', 'Office', NULL),
(133, 20, 4, 'call 7', '2025-07-17', '06:03:00', 'virtual', NULL),
(134, 26, 4, 'v', '2025-11-22', '04:04:00', 'vi', NULL),
(135, 32, 1, 'Follow up call 1', '2025-11-22', '12:00:00', 'Office', NULL),
(136, 32, 1, 'Follow up call 2', '2025-11-29', '12:00:00', 'Office', NULL),
(137, 32, 1, 'Follow up call 3', '2025-12-06', '12:00:00', 'Office', NULL),
(138, 32, 1, 'Follow up call 4', '2025-12-13', '12:00:00', 'Office', NULL),
(139, 33, 1, 'Follow up call 1', '2025-11-23', '12:00:00', 'Office', NULL),
(140, 33, 1, 'Follow up call 2', '2025-11-30', '12:00:00', 'Office', NULL),
(141, 33, 1, 'Follow up call 3', '2025-12-07', '12:00:00', 'Office', NULL),
(142, 33, 1, 'Follow up call 4', '2025-12-14', '12:00:00', 'Office', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_type_of_lift`
--

CREATE TABLE `tbl_type_of_lift` (
  `lift_type_id` int(11) NOT NULL,
  `type_of_lift` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_type_of_lift`
--

INSERT INTO `tbl_type_of_lift` (`lift_type_id`, `type_of_lift`) VALUES
(1, 'GEARED'),
(2, 'GEARLESS'),
(3, 'HYDRALIC');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user_attendance`
--

CREATE TABLE `tbl_user_attendance` (
  `attendance_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `in_time` varchar(255) NOT NULL,
  `out_time` varchar(255) NOT NULL,
  `date_created` date NOT NULL,
  `assign_work` text NOT NULL,
  `summery` text NOT NULL,
  `is_leave` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_user_attendance`
--

INSERT INTO `tbl_user_attendance` (`attendance_id`, `employee_id`, `in_time`, `out_time`, `date_created`, `assign_work`, `summery`, `is_leave`) VALUES
(1, 2, '10:06', '', '2025-11-06', 'work in progress', '', 0),
(2, 1, '08:11', '', '2025-11-10', 'In time', '', 0),
(3, 1, '02:05', '', '2025-11-01', '', '', 0),
(4, 2, '02:02', '', '2025-11-03', '', '', 0),
(5, 3, '03:07', '05:05', '2025-11-03', '', 'Work Done', 0),
(6, 4, '02:05', '10:06', '2025-11-03', '', 'Work Done', 0),
(7, 5, '05:02', '04:10', '2025-11-03', '', 'Work Done', 0),
(8, 2, '03:05', '08:04', '2025-11-04', '', 'Work Done', 0),
(9, 4, '04:03', '06:05', '2025-11-04', '', 'Work Done', 0),
(10, 5, '01:00', '05:06', '2025-11-04', '', 'Work Done', 0),
(11, 2, '07:05', '17:11', '2025-11-05', '', 'work done', 0),
(12, 3, '05:04', '16:12', '2025-11-05', '', 'work donee', 0),
(13, 4, '03:04', '', '2025-11-05', '', '', 0),
(14, 5, '05:06', '21:06', '2025-11-05', '', 'Work Done', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user_leave`
--

CREATE TABLE `tbl_user_leave` (
  `leave_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `leave_type` varchar(255) NOT NULL,
  `half_day_type` varchar(255) NOT NULL,
  `leave_date` date NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `total_leave_days` varchar(255) NOT NULL,
  `leave_reason` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_user_leave`
--

INSERT INTO `tbl_user_leave` (`leave_id`, `employee_id`, `role_id`, `leave_type`, `half_day_type`, `leave_date`, `from_date`, `to_date`, `total_leave_days`, `leave_reason`) VALUES
(1, 2, 9, 'Full day', '', '0000-00-00', '2025-11-19', '2025-11-20', '2', 'personal'),
(2, 3, 6, 'Full day', '', '0000-00-00', '2025-11-03', '2025-11-04', '2', 'personal'),
(3, 2, 9, 'Full day', '', '0000-00-00', '2025-11-12', '2025-11-13', '2', 'personal'),
(4, 1, 1, 'Full day', '', '0000-00-00', '2025-11-14', '2025-11-21', '8', 'health'),
(5, 3, 6, 'Half day', 'First half', '2025-11-13', '0000-00-00', '0000-00-00', '', 'health'),
(6, 4, 14, 'Full day', '', '0000-00-00', '2025-11-04', '2025-11-06', '3', 'health'),
(7, 5, 5, 'Full day', '', '0000-00-00', '2025-11-01', '2025-11-10', '10', 'health'),
(8, 3, 6, 'Half day', 'After lunch', '2025-11-20', '0000-00-00', '0000-00-00', '', 'health'),
(9, 5, 5, 'Half day', 'First half', '2025-11-18', '0000-00-00', '0000-00-00', '', 'health');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user_role`
--

CREATE TABLE `tbl_user_role` (
  `role_id` int(11) NOT NULL,
  `role` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_user_role`
--

INSERT INTO `tbl_user_role` (`role_id`, `role`) VALUES
(1, 'Admin'),
(2, 'Account'),
(3, 'Manager'),
(4, 'hcghgch');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_vendor_detail`
--

CREATE TABLE `tbl_vendor_detail` (
  `vendor_id` int(11) NOT NULL,
  `vendor_firm_name` varchar(255) NOT NULL,
  `contact_name` varchar(255) NOT NULL,
  `contact_number` varchar(255) NOT NULL,
  `email_id` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_vendor_detail`
--

INSERT INTO `tbl_vendor_detail` (`vendor_id`, `vendor_firm_name`, `contact_name`, `contact_number`, `email_id`, `address`, `status`) VALUES
(1, 'Apex Elevators & Services', 'Rajesh Kulkarni', '8989898989', 'rajesh.k@apexelevators.com', 'Office No. 12, Sky Plaza, FC Road, Pune – 411004', 'Active'),
(2, 'Prime Tech Components', 'Meena Shah', '5849575846', 'meena.shah@primetech.co.in', '3rd Floor, Orion Complex, SG Highway, Ahmedabad – 380054', 'Active'),
(3, 'Metro Lift Solutions', 'Sandeep Patil', '7845985685', 's.patil@metrolifts.in', 'Plot No. 45, Industrial Area, MIDC Hingna, Nagpur – 440016', 'Active'),
(4, 'Vertex Engineering Works', 'Anjali Verma', '7845895864', 'anjali.v@vertexengg.com', 'B-202, Crystal Tower, Bandra East, Mumbai – 400051', 'Active'),
(5, 'Skyline Electricals', 'Rohit Deshmukh', '7845986524', 'rohit.d@skylineelec.in', '27/1, Model Colony, Near Lakshmi Road, Pune – 411016', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_vendor_mail`
--

CREATE TABLE `tbl_vendor_mail` (
  `vendor_mail_id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `mail_date` date NOT NULL,
  `mail_subject` varchar(255) NOT NULL,
  `mail_body` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_vendor_payment`
--

CREATE TABLE `tbl_vendor_payment` (
  `vendor_payment_id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_type` varchar(255) NOT NULL,
  `cheque_no` varchar(255) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `amount_paid` varchar(255) NOT NULL,
  `payment_cleared` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_vendor_payment`
--

INSERT INTO `tbl_vendor_payment` (`vendor_payment_id`, `vendor_id`, `payment_date`, `payment_type`, `cheque_no`, `bank_name`, `branch_name`, `amount_paid`, `payment_cleared`) VALUES
(1, 1, '2025-11-05', 'Cash', '', '', '', '54000', ''),
(2, 2, '2025-11-04', 'Cash', '', '', '', '78544', ''),
(3, 3, '2025-11-18', 'Cash', '', '', '', '8900000', ''),
(4, 4, '2025-10-06', 'Cash', '', '', '', '895410', ''),
(5, 5, '2025-11-12', 'Cash', '', '', '', '4511111', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_wire_rope`
--

CREATE TABLE `tbl_wire_rope` (
  `id` int(100) NOT NULL,
  `floors` varchar(255) NOT NULL,
  `wire_rop_name` varchar(255) NOT NULL,
  `wire_rop_type` varchar(255) NOT NULL,
  `operator_type` varchar(255) NOT NULL,
  `wire_rope_qty` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_wire_rope`
--

INSERT INTO `tbl_wire_rope` (`id`, `floors`, `wire_rop_name`, `wire_rop_type`, `operator_type`, `wire_rope_qty`, `prize`) VALUES
(1, 'G+1', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+1', '1', '1', '33 mtr', 131),
(2, 'G+2', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+2', '1', '1', '43.5 mtr', 131),
(3, 'G+3', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+3', '1', '1', '54 mtr', 131),
(4, 'G+4', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+4', '1', '1', '64.5 mtr', 131),
(5, 'G+5', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+5', '1', '1', '75 mtr', 131),
(6, 'G+6', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+6', '1', '1', '85.5 mtr', 131),
(7, 'G+7', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+7', '1', '1', '96 mtr', 131),
(8, 'G+8', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+8', '1', '1', '142 mtr', 131),
(9, 'G+9', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+9', '1', '1', '156 mtr', 131),
(10, 'G+10', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+10', '1', '1', '170 mtr', 131),
(11, 'G+11', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+11', '1', '1', '184 mtr', 131),
(12, 'G+12', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+12', '1', '1', '198 mtr', 131),
(13, 'G+13', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+13', '1', '1', '212 mtr', 131),
(14, 'G+14', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+14', '1', '1', '226 mtr', 131),
(15, 'G+15', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+15', '1', '1', '240 mtr', 131),
(16, 'G+16', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+16', '1', '1', '254 mtr', 131),
(17, 'G+17', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+17', '1', '1', '268 mtr', 131),
(18, 'G+18', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+18', '1', '1', '282 mtr', 131),
(19, 'G+19', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+19', '1', '1', '296 mtr', 131),
(20, 'G+20', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+20', '1', '1', '310 mtr', 131),
(21, 'G+21', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+21', '1', '1', '324 mtr', 131),
(22, 'G+22', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+22', '1', '1', '338 mtr', 131),
(23, 'G+23', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+23', '1', '1', '352 mtr', 131),
(24, 'G+24', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+24', '1', '1', '366 mtr', 131),
(25, 'G+25', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+25', '1', '1', '380 mtr', 131),
(26, 'G+1', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+1', '2', '1', '72 mtr', 131),
(27, 'G+2', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+2', '2', '1', '100 mtr', 131),
(28, 'G+3', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+3', '2', '1', '128 mtr', 131),
(29, 'G+4', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+4', '2', '1', '156 mtr', 131),
(30, 'G+5', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+5', '2', '1', '184 mtr', 131),
(31, 'G+6', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+6', '2', '1', '212 mtr', 131),
(32, 'G+7', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+7', '2', '1', '240 mtr', 131),
(33, 'G+8', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+8', '2', '1', '268 mtr', 131),
(34, 'G+9', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+9', '2', '1', '292 mtr', 131),
(35, 'G+10', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+10', '2', '1', '320 mtr', 131),
(36, 'G+11', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+11', '2', '1', '348 mtr', 131),
(37, 'G+12', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+12', '2', '1', '376 mtr', 131),
(38, 'G+13', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+13', '2', '1', '404 mtr', 131),
(39, 'G+14', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+14', '2', '1', '432 mtr', 131),
(40, 'G+15', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+15', '2', '1', '460 mtr', 131),
(41, 'G+16', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+16', '2', '1', '488 mtr', 131),
(42, 'G+17', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+17', '2', '1', '516 mtr', 131),
(43, 'G+18', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+18', '2', '1', '544 mtr', 131),
(44, 'G+19', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+19', '2', '1', '572 mtr', 131),
(45, 'G+20', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+20', '2', '1', '600 mtr', 131),
(46, 'G+21', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+21', '2', '1', '628 mtr', 131),
(47, 'G+22', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+22', '2', '1', '656 mtr', 131),
(48, 'G+23', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+23', '2', '1', '684 mtr', 131),
(49, 'G+24', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+24', '2', '1', '712 mtr', 131),
(50, 'G+25', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+25', '2', '1', '740 mtr', 131),
(51, 'G+1', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+1', '2', '2', '72 mtr', 81),
(52, 'G+2', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+2', '2', '2', '100 mtr', 81),
(53, 'G+3', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+3', '2', '2', '128 mtr', 81),
(54, 'G+4', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+4', '2', '2', '156 mtr', 81),
(55, 'G+5', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+5', '2', '2', '184 mtr', 81),
(56, 'G+6', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+6', '2', '2', '212 mtr', 81),
(57, 'G+7', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+7', '2', '2', '240 mtr', 81),
(58, 'G+8', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+8', '2', '2', '268 mtr', 81),
(59, 'G+9', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+9', '2', '2', '296 mtr', 81),
(60, 'G+10', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+10', '2', '2', '324 mtr', 81),
(61, 'G+11', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+11', '2', '2', '352 mtr', 81),
(62, 'G+12', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+12', '2', '2', '380 mtr', 81),
(63, 'G+13', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+13', '2', '2', '408 mtr', 81),
(64, 'G+14', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+14', '2', '2', '436 mtr', 81),
(65, 'G+15', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+15', '2', '2', '464 mtr', 81),
(66, 'G+16', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+16', '2', '2', '492 mtr', 81),
(67, 'G+17', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+17', '2', '2', '520 mtr', 81),
(68, 'G+18', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+18', '2', '2', '548 mtr', 81),
(69, 'G+19', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+19', '2', '2', '576 mtr', 81),
(70, 'G+20', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+20', '2', '2', '604 mtr', 81),
(71, 'G+21', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+21', '2', '2', '632 mtr', 81),
(72, 'G+22', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+22', '2', '2', '660 mtr', 81),
(73, 'G+23', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+23', '2', '2', '688 mtr', 81),
(74, 'G+24', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+24', '2', '2', '716 mtr', 81),
(75, 'G+25', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+25', '2', '2', '744 mtr', 81),
(76, 'G+1', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+1', '2', '3', '54 mtr', 131),
(77, 'G+2', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+2', '2', '3', '75 mtr', 131),
(78, 'G+3', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+3', '2', '3', '96 mtr', 131),
(79, 'G+4', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+4', '2', '3', '117 mtr', 131),
(80, 'G+5', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+5', '2', '3', '138 mtr', 131),
(81, 'G+6', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+6', '2', '3', '159 mtr', 131),
(82, 'G+7', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+7', '2', '3', '180 mtr', 131),
(83, 'G+8', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+8', '2', '3', '201 mtr', 131),
(84, 'G+9', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+9', '2', '3', '222 mtr', 131),
(85, 'G+10', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+10', '2', '3', '243 mtr', 131),
(86, 'G+11', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+11', '2', '3', '264 mtr', 131),
(87, 'G+12', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+12', '2', '3', '285 mtr', 131),
(88, 'G+13', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+13', '2', '3', '306 mtr', 131),
(89, 'G+14', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+14', '2', '3', '327 mtr', 131),
(90, 'G+15', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+15', '2', '3', '348 mtr', 131),
(91, 'G+16', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+16', '2', '3', '369 mtr', 131),
(92, 'G+17', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+17', '2', '3', '390 mtr', 131),
(93, 'G+18', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+18', '2', '3', '411 mtr', 131),
(94, 'G+19', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+19', '2', '3', '432 mtr', 131),
(95, 'G+20', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+20', '2', '3', '453 mtr', 131),
(96, 'G+21', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+21', '2', '3', '474 mtr', 131),
(97, 'G+22', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+22', '2', '3', '495 mtr', 131),
(98, 'G+23', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+23', '2', '3', '516 mtr', 131),
(99, 'G+24', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+24', '2', '3', '537 mtr', 131),
(100, 'G+25', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+25', '2', '3', '558 mtr', 131),
(101, 'G+26', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+26', '1', '1', '394 mtr', 131),
(102, 'G+27', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+27', '1', '1', '408 mtr', 131),
(103, 'G+28', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+28', '1', '1', '422 mtr', 131),
(104, 'G+29', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+29', '1', '1', '436 mtr', 131),
(105, 'G+30', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING G+30', '1', '1', '450 mtr', 131),
(106, 'G+26', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+26', '2', '1', '768 mtr', 131),
(107, 'G+27', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+27', '2', '1', '796 mtr', 131),
(108, 'G+28', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+28', '2', '1', '820 mtr', 131),
(109, 'G+29', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+29', '2', '1', '824 mtr', 131),
(110, 'G+30', 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING G+30', '2', '1', '824 mtr', 131),
(111, 'G+26', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+26', '2', '2', '772 mtr', 81),
(112, 'G+27', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+27', '2', '2', '780 mtr', 81),
(113, 'G+28', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+28', '2', '2', '828 mtr', 81),
(114, 'G+29', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+29', '2', '2', '856 mtr', 81),
(115, 'G+30', 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING G+30', '2', '2', '884 mtr', 81),
(116, 'G+26', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+26', '2', '3', '579 mtr', 131),
(117, 'G+27', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+27', '2', '3', '600 mtr', 131),
(118, 'G+28', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+28', '2', '3', '621 mtr', 131),
(119, 'G+29', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+29', '2', '3', '642 mtr', 131),
(120, 'G+30', 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING G+30', '2', '3', '663 mtr', 131);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_wire_rope_main`
--

CREATE TABLE `tbl_wire_rope_main` (
  `id` int(100) NOT NULL,
  `wire_rope_type` varchar(255) NOT NULL,
  `lift_type` varchar(255) NOT NULL,
  `prize` int(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_wire_rope_main`
--

INSERT INTO `tbl_wire_rope_main` (`id`, `wire_rope_type`, `lift_type`, `prize`) VALUES
(1, 'WIRE ROPE 13 MM  FOR GEARED MACHINE 1 ST 1 ROPING', '1', 131),
(2, 'WIRE ROPE 13 MM  FOR GEARED MACHINE 2 ST 1 ROPING', '1', 131),
(3, 'WIRE ROPE 8 MM  FOR GEARLESS MACHINE 2 ST 1 ROPING', '2', 81),
(4, 'WIRE ROPE 13 MM  FOR HYDRALIC MACHINE 2 ST 1 ROPING', '3', 131),
(5, 'WIRE ROPE 13 MM FOR GEARED MACHINE 1 ST 1 ROPING', '1', 131);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `guarantee_material`
--
ALTER TABLE `guarantee_material`
  ADD PRIMARY KEY (`guarantee_material_id`);

--
-- Indexes for table `handover_data_detail`
--
ALTER TABLE `handover_data_detail`
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `lop_type`
--
ALTER TABLE `lop_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_accessories`
--
ALTER TABLE `tbl_accessories`
  ADD PRIMARY KEY (`accessories_id`);

--
-- Indexes for table `tbl_activity`
--
ALTER TABLE `tbl_activity`
  ADD PRIMARY KEY (`activity_id`);

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_air_system`
--
ALTER TABLE `tbl_air_system`
  ADD PRIMARY KEY (`air_system_id`);

--
-- Indexes for table `tbl_amc_invoice`
--
ALTER TABLE `tbl_amc_invoice`
  ADD PRIMARY KEY (`invoice_id`);

--
-- Indexes for table `tbl_amc_job`
--
ALTER TABLE `tbl_amc_job`
  ADD PRIMARY KEY (`job_id`);

--
-- Indexes for table `tbl_amc_job_activity`
--
ALTER TABLE `tbl_amc_job_activity`
  ADD PRIMARY KEY (`job_activity_id`);

--
-- Indexes for table `tbl_amc_job_payment`
--
ALTER TABLE `tbl_amc_job_payment`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `tbl_amc_quatation`
--
ALTER TABLE `tbl_amc_quatation`
  ADD PRIMARY KEY (`amc_quatation_id`);

--
-- Indexes for table `tbl_amc_renewal_quatation`
--
ALTER TABLE `tbl_amc_renewal_quatation`
  ADD PRIMARY KEY (`renewl_qua_id`);

--
-- Indexes for table `tbl_amc_renewl_job`
--
ALTER TABLE `tbl_amc_renewl_job`
  ADD PRIMARY KEY (`job_renewl_id`);

--
-- Indexes for table `tbl_amc_renewl_job_activity`
--
ALTER TABLE `tbl_amc_renewl_job_activity`
  ADD PRIMARY KEY (`job_activity_id`);

--
-- Indexes for table `tbl_ard`
--
ALTER TABLE `tbl_ard`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_assigned_rights`
--
ALTER TABLE `tbl_assigned_rights`
  ADD PRIMARY KEY (`assign_right_id`);

--
-- Indexes for table `tbl_attached_job_document`
--
ALTER TABLE `tbl_attached_job_document`
  ADD PRIMARY KEY (`job_doc_id`);

--
-- Indexes for table `tbl_bracket`
--
ALTER TABLE `tbl_bracket`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_breakdown_todo`
--
ALTER TABLE `tbl_breakdown_todo`
  ADD PRIMARY KEY (`cust_todo_id`);

--
-- Indexes for table `tbl_cabin_ceiling`
--
ALTER TABLE `tbl_cabin_ceiling`
  ADD PRIMARY KEY (`ceiling_id`);

--
-- Indexes for table `tbl_cabin_flooring`
--
ALTER TABLE `tbl_cabin_flooring`
  ADD PRIMARY KEY (`flooring_id`);

--
-- Indexes for table `tbl_cabin_subtype`
--
ALTER TABLE `tbl_cabin_subtype`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_cabin_type`
--
ALTER TABLE `tbl_cabin_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_car_door_open_type`
--
ALTER TABLE `tbl_car_door_open_type`
  ADD PRIMARY KEY (`car_open_side_id`);

--
-- Indexes for table `tbl_car_door_subtype`
--
ALTER TABLE `tbl_car_door_subtype`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_car_door_type`
--
ALTER TABLE `tbl_car_door_type`
  ADD PRIMARY KEY (`car_door_id`);

--
-- Indexes for table `tbl_collapsible`
--
ALTER TABLE `tbl_collapsible`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_combination_bracket`
--
ALTER TABLE `tbl_combination_bracket`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_control_panel_make`
--
ALTER TABLE `tbl_control_panel_make`
  ADD PRIMARY KEY (`tbl_control_panel_make_id`);

--
-- Indexes for table `tbl_control_panel_type`
--
ALTER TABLE `tbl_control_panel_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_cop`
--
ALTER TABLE `tbl_cop`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_counter_frame`
--
ALTER TABLE `tbl_counter_frame`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_counter_weight`
--
ALTER TABLE `tbl_counter_weight`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_counter_weight_hydraulic`
--
ALTER TABLE `tbl_counter_weight_hydraulic`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_customer`
--
ALTER TABLE `tbl_customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `tbl_customer_activity`
--
ALTER TABLE `tbl_customer_activity`
  ADD PRIMARY KEY (`activity_id`);

--
-- Indexes for table `tbl_customer_mail`
--
ALTER TABLE `tbl_customer_mail`
  ADD PRIMARY KEY (`customer_mail_id`);

--
-- Indexes for table `tbl_customer_todo`
--
ALTER TABLE `tbl_customer_todo`
  ADD PRIMARY KEY (`cust_todo_id`);

--
-- Indexes for table `tbl_dbg_calculation`
--
ALTER TABLE `tbl_dbg_calculation`
  ADD PRIMARY KEY (`dbg_id`);

--
-- Indexes for table `tbl_document_master`
--
ALTER TABLE `tbl_document_master`
  ADD PRIMARY KEY (`document_id`);

--
-- Indexes for table `tbl_drive_capacity`
--
ALTER TABLE `tbl_drive_capacity`
  ADD PRIMARY KEY (`drive_capacity_id`);

--
-- Indexes for table `tbl_drive_make`
--
ALTER TABLE `tbl_drive_make`
  ADD PRIMARY KEY (`drive_make_id`);

--
-- Indexes for table `tbl_employee`
--
ALTER TABLE `tbl_employee`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `tbl_enquiry`
--
ALTER TABLE `tbl_enquiry`
  ADD PRIMARY KEY (`enquiry_id`);

--
-- Indexes for table `tbl_fastener`
--
ALTER TABLE `tbl_fastener`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_generated_boq`
--
ALTER TABLE `tbl_generated_boq`
  ADD PRIMARY KEY (`generate_boq_id`);

--
-- Indexes for table `tbl_governor_rope`
--
ALTER TABLE `tbl_governor_rope`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_guide_rail`
--
ALTER TABLE `tbl_guide_rail`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_harnes`
--
ALTER TABLE `tbl_harnes`
  ADD PRIMARY KEY (`harnes_id`);

--
-- Indexes for table `tbl_imperforate`
--
ALTER TABLE `tbl_imperforate`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_invoice`
--
ALTER TABLE `tbl_invoice`
  ADD PRIMARY KEY (`invoice_id`);

--
-- Indexes for table `tbl_job`
--
ALTER TABLE `tbl_job`
  ADD PRIMARY KEY (`job_id`);

--
-- Indexes for table `tbl_job_activity`
--
ALTER TABLE `tbl_job_activity`
  ADD PRIMARY KEY (`job_activity_id`);

--
-- Indexes for table `tbl_job_activity_type`
--
ALTER TABLE `tbl_job_activity_type`
  ADD PRIMARY KEY (`job_activity_type_id`);

--
-- Indexes for table `tbl_job_payment`
--
ALTER TABLE `tbl_job_payment`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `tbl_landing_door_open_side`
--
ALTER TABLE `tbl_landing_door_open_side`
  ADD PRIMARY KEY (`door_open_id`);

--
-- Indexes for table `tbl_landing_door_subtype`
--
ALTER TABLE `tbl_landing_door_subtype`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_landing_door_type`
--
ALTER TABLE `tbl_landing_door_type`
  ADD PRIMARY KEY (`door_type_id`);

--
-- Indexes for table `tbl_leads`
--
ALTER TABLE `tbl_leads`
  ADD PRIMARY KEY (`lead_id`);

--
-- Indexes for table `tbl_lead_mail`
--
ALTER TABLE `tbl_lead_mail`
  ADD PRIMARY KEY (`lead_mail_id`);

--
-- Indexes for table `tbl_lead_management`
--
ALTER TABLE `tbl_lead_management`
  ADD PRIMARY KEY (`lead_id`);

--
-- Indexes for table `tbl_lead_stage`
--
ALTER TABLE `tbl_lead_stage`
  ADD PRIMARY KEY (`stage_id`);

--
-- Indexes for table `tbl_lead_status`
--
ALTER TABLE `tbl_lead_status`
  ADD PRIMARY KEY (`lead_status_id`);

--
-- Indexes for table `tbl_lift_capacity`
--
ALTER TABLE `tbl_lift_capacity`
  ADD PRIMARY KEY (`capacity_id`);

--
-- Indexes for table `tbl_lift_type`
--
ALTER TABLE `tbl_lift_type`
  ADD PRIMARY KEY (`lift_type_id`);

--
-- Indexes for table `tbl_lop`
--
ALTER TABLE `tbl_lop`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_lop_main`
--
ALTER TABLE `tbl_lop_main`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_machine_capacity`
--
ALTER TABLE `tbl_machine_capacity`
  ADD PRIMARY KEY (`machine_capacity_id`);

--
-- Indexes for table `tbl_machine_room`
--
ALTER TABLE `tbl_machine_room`
  ADD PRIMARY KEY (`machine_room_id`);

--
-- Indexes for table `tbl_machine_type`
--
ALTER TABLE `tbl_machine_type`
  ADD PRIMARY KEY (`machine_type_id`);

--
-- Indexes for table `tbl_main_rope`
--
ALTER TABLE `tbl_main_rope`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_material_detail`
--
ALTER TABLE `tbl_material_detail`
  ADD PRIMARY KEY (`material_id`);

--
-- Indexes for table `tbl_material_mode`
--
ALTER TABLE `tbl_material_mode`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_model`
--
ALTER TABLE `tbl_model`
  ADD PRIMARY KEY (`model_id`);

--
-- Indexes for table `tbl_modern_quot`
--
ALTER TABLE `tbl_modern_quot`
  ADD PRIMARY KEY (`modern_quot_id`);

--
-- Indexes for table `tbl_modern_quot_detail`
--
ALTER TABLE `tbl_modern_quot_detail`
  ADD PRIMARY KEY (`mod_quot_detail_id`);

--
-- Indexes for table `tbl_mod_job`
--
ALTER TABLE `tbl_mod_job`
  ADD PRIMARY KEY (`job_id`);

--
-- Indexes for table `tbl_mod_job_activity`
--
ALTER TABLE `tbl_mod_job_activity`
  ADD PRIMARY KEY (`job_activity_id`);

--
-- Indexes for table `tbl_mod_quot`
--
ALTER TABLE `tbl_mod_quot`
  ADD PRIMARY KEY (`mod_quot_id`);

--
-- Indexes for table `tbl_mod_quot_detail`
--
ALTER TABLE `tbl_mod_quot_detail`
  ADD PRIMARY KEY (`mod_quot_detail_id`);

--
-- Indexes for table `tbl_motor_type`
--
ALTER TABLE `tbl_motor_type`
  ADD PRIMARY KEY (`motor_type_id`);

--
-- Indexes for table `tbl_ms_swing`
--
ALTER TABLE `tbl_ms_swing`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_ms_telephonic`
--
ALTER TABLE `tbl_ms_telephonic`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_new_counter_weight`
--
ALTER TABLE `tbl_new_counter_weight`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_new_leads`
--
ALTER TABLE `tbl_new_leads`
  ADD PRIMARY KEY (`lead_id`);

--
-- Indexes for table `tbl_ni_job`
--
ALTER TABLE `tbl_ni_job`
  ADD PRIMARY KEY (`job_id`);

--
-- Indexes for table `tbl_office_activity`
--
ALTER TABLE `tbl_office_activity`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_oncall_invoice`
--
ALTER TABLE `tbl_oncall_invoice`
  ADD PRIMARY KEY (`oc_invoice_id`);

--
-- Indexes for table `tbl_oncall_payment`
--
ALTER TABLE `tbl_oncall_payment`
  ADD PRIMARY KEY (`oncall_payment_id`);

--
-- Indexes for table `tbl_oncall_quot`
--
ALTER TABLE `tbl_oncall_quot`
  ADD PRIMARY KEY (`oncall_quot_id`);

--
-- Indexes for table `tbl_oncall_quot_detail`
--
ALTER TABLE `tbl_oncall_quot_detail`
  ADD PRIMARY KEY (`oncall_quot_detail_id`);

--
-- Indexes for table `tbl_operator_elevator`
--
ALTER TABLE `tbl_operator_elevator`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_other_material`
--
ALTER TABLE `tbl_other_material`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_overspeed`
--
ALTER TABLE `tbl_overspeed`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_overspeed_governor`
--
ALTER TABLE `tbl_overspeed_governor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_purchase_order`
--
ALTER TABLE `tbl_purchase_order`
  ADD PRIMARY KEY (`po_id`);

--
-- Indexes for table `tbl_pwd_doc`
--
ALTER TABLE `tbl_pwd_doc`
  ADD PRIMARY KEY (`pwd_doc_id`);

--
-- Indexes for table `tbl_quatation`
--
ALTER TABLE `tbl_quatation`
  ADD PRIMARY KEY (`quatation_id`);

--
-- Indexes for table `tbl_raw_material`
--
ALTER TABLE `tbl_raw_material`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_revised_amc_quatation`
--
ALTER TABLE `tbl_revised_amc_quatation`
  ADD PRIMARY KEY (`revised_quatation_id`);

--
-- Indexes for table `tbl_revised_quatation`
--
ALTER TABLE `tbl_revised_quatation`
  ADD PRIMARY KEY (`revised_quatation_id`);

--
-- Indexes for table `tbl_revised_quotation_material`
--
ALTER TABLE `tbl_revised_quotation_material`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_revised_renewal_amc_quatation`
--
ALTER TABLE `tbl_revised_renewal_amc_quatation`
  ADD PRIMARY KEY (`revised_renewl_id`);

--
-- Indexes for table `tbl_rights_master`
--
ALTER TABLE `tbl_rights_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_role`
--
ALTER TABLE `tbl_role`
  ADD PRIMARY KEY (`role_id`);

--
-- Indexes for table `tbl_same_quatation_forsamelead`
--
ALTER TABLE `tbl_same_quatation_forsamelead`
  ADD PRIMARY KEY (`same_quatation_forsamelead_id`);

--
-- Indexes for table `tbl_selected_quotation_material`
--
ALTER TABLE `tbl_selected_quotation_material`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_site`
--
ALTER TABLE `tbl_site`
  ADD PRIMARY KEY (`site_id`);

--
-- Indexes for table `tbl_site_expenses`
--
ALTER TABLE `tbl_site_expenses`
  ADD PRIMARY KEY (`site_expense_id`);

--
-- Indexes for table `tbl_ss_telescopic`
--
ALTER TABLE `tbl_ss_telescopic`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tbl_status`
--
ALTER TABLE `tbl_status`
  ADD PRIMARY KEY (`status_id`);

--
-- Indexes for table `tbl_stock`
--
ALTER TABLE `tbl_stock`
  ADD PRIMARY KEY (`stock_id`);

--
-- Indexes for table `tbl_tax_add_to_quat`
--
ALTER TABLE `tbl_tax_add_to_quat`
  ADD PRIMARY KEY (`quat_tax_id`);

--
-- Indexes for table `tbl_tax_detail`
--
ALTER TABLE `tbl_tax_detail`
  ADD PRIMARY KEY (`tax_id`);

--
-- Indexes for table `tbl_tax_to_revised_quat`
--
ALTER TABLE `tbl_tax_to_revised_quat`
  ADD PRIMARY KEY (`revised_quat_tax_id`);

--
-- Indexes for table `tbl_todo`
--
ALTER TABLE `tbl_todo`
  ADD PRIMARY KEY (`todo_id`);

--
-- Indexes for table `tbl_type_of_lift`
--
ALTER TABLE `tbl_type_of_lift`
  ADD PRIMARY KEY (`lift_type_id`);

--
-- Indexes for table `tbl_user_attendance`
--
ALTER TABLE `tbl_user_attendance`
  ADD PRIMARY KEY (`attendance_id`);

--
-- Indexes for table `tbl_user_leave`
--
ALTER TABLE `tbl_user_leave`
  ADD PRIMARY KEY (`leave_id`);

--
-- Indexes for table `tbl_user_role`
--
ALTER TABLE `tbl_user_role`
  ADD PRIMARY KEY (`role_id`);

--
-- Indexes for table `tbl_vendor_detail`
--
ALTER TABLE `tbl_vendor_detail`
  ADD PRIMARY KEY (`vendor_id`);

--
-- Indexes for table `tbl_vendor_mail`
--
ALTER TABLE `tbl_vendor_mail`
  ADD PRIMARY KEY (`vendor_mail_id`);

--
-- Indexes for table `tbl_vendor_payment`
--
ALTER TABLE `tbl_vendor_payment`
  ADD PRIMARY KEY (`vendor_payment_id`);

--
-- Indexes for table `tbl_wire_rope`
--
ALTER TABLE `tbl_wire_rope`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_wire_rope_main`
--
ALTER TABLE `tbl_wire_rope_main`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `guarantee_material`
--
ALTER TABLE `guarantee_material`
  MODIFY `guarantee_material_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `handover_data_detail`
--
ALTER TABLE `handover_data_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `lop_type`
--
ALTER TABLE `lop_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_accessories`
--
ALTER TABLE `tbl_accessories`
  MODIFY `accessories_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_activity`
--
ALTER TABLE `tbl_activity`
  MODIFY `activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_air_system`
--
ALTER TABLE `tbl_air_system`
  MODIFY `air_system_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tbl_amc_invoice`
--
ALTER TABLE `tbl_amc_invoice`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbl_amc_job`
--
ALTER TABLE `tbl_amc_job`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_amc_job_activity`
--
ALTER TABLE `tbl_amc_job_activity`
  MODIFY `job_activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_amc_job_payment`
--
ALTER TABLE `tbl_amc_job_payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_amc_quatation`
--
ALTER TABLE `tbl_amc_quatation`
  MODIFY `amc_quatation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_amc_renewal_quatation`
--
ALTER TABLE `tbl_amc_renewal_quatation`
  MODIFY `renewl_qua_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_amc_renewl_job`
--
ALTER TABLE `tbl_amc_renewl_job`
  MODIFY `job_renewl_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_amc_renewl_job_activity`
--
ALTER TABLE `tbl_amc_renewl_job_activity`
  MODIFY `job_activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_ard`
--
ALTER TABLE `tbl_ard`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_assigned_rights`
--
ALTER TABLE `tbl_assigned_rights`
  MODIFY `assign_right_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8437;

--
-- AUTO_INCREMENT for table `tbl_attached_job_document`
--
ALTER TABLE `tbl_attached_job_document`
  MODIFY `job_doc_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_bracket`
--
ALTER TABLE `tbl_bracket`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `tbl_breakdown_todo`
--
ALTER TABLE `tbl_breakdown_todo`
  MODIFY `cust_todo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_cabin_ceiling`
--
ALTER TABLE `tbl_cabin_ceiling`
  MODIFY `ceiling_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_cabin_flooring`
--
ALTER TABLE `tbl_cabin_flooring`
  MODIFY `flooring_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_cabin_subtype`
--
ALTER TABLE `tbl_cabin_subtype`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT for table `tbl_cabin_type`
--
ALTER TABLE `tbl_cabin_type`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_car_door_open_type`
--
ALTER TABLE `tbl_car_door_open_type`
  MODIFY `car_open_side_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_car_door_subtype`
--
ALTER TABLE `tbl_car_door_subtype`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `tbl_car_door_type`
--
ALTER TABLE `tbl_car_door_type`
  MODIFY `car_door_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_collapsible`
--
ALTER TABLE `tbl_collapsible`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_combination_bracket`
--
ALTER TABLE `tbl_combination_bracket`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_control_panel_make`
--
ALTER TABLE `tbl_control_panel_make`
  MODIFY `tbl_control_panel_make_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_control_panel_type`
--
ALTER TABLE `tbl_control_panel_type`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `tbl_cop`
--
ALTER TABLE `tbl_cop`
  MODIFY `id` int(100) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `tbl_counter_frame`
--
ALTER TABLE `tbl_counter_frame`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `tbl_counter_weight`
--
ALTER TABLE `tbl_counter_weight`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `tbl_counter_weight_hydraulic`
--
ALTER TABLE `tbl_counter_weight_hydraulic`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `tbl_customer`
--
ALTER TABLE `tbl_customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tbl_customer_activity`
--
ALTER TABLE `tbl_customer_activity`
  MODIFY `activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_customer_mail`
--
ALTER TABLE `tbl_customer_mail`
  MODIFY `customer_mail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_customer_todo`
--
ALTER TABLE `tbl_customer_todo`
  MODIFY `cust_todo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_dbg_calculation`
--
ALTER TABLE `tbl_dbg_calculation`
  MODIFY `dbg_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_document_master`
--
ALTER TABLE `tbl_document_master`
  MODIFY `document_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_drive_capacity`
--
ALTER TABLE `tbl_drive_capacity`
  MODIFY `drive_capacity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_drive_make`
--
ALTER TABLE `tbl_drive_make`
  MODIFY `drive_make_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_employee`
--
ALTER TABLE `tbl_employee`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_enquiry`
--
ALTER TABLE `tbl_enquiry`
  MODIFY `enquiry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `tbl_fastener`
--
ALTER TABLE `tbl_fastener`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `tbl_generated_boq`
--
ALTER TABLE `tbl_generated_boq`
  MODIFY `generate_boq_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_governor_rope`
--
ALTER TABLE `tbl_governor_rope`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `tbl_guide_rail`
--
ALTER TABLE `tbl_guide_rail`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_harnes`
--
ALTER TABLE `tbl_harnes`
  MODIFY `harnes_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `tbl_imperforate`
--
ALTER TABLE `tbl_imperforate`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_invoice`
--
ALTER TABLE `tbl_invoice`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_job`
--
ALTER TABLE `tbl_job`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_job_activity`
--
ALTER TABLE `tbl_job_activity`
  MODIFY `job_activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tbl_job_activity_type`
--
ALTER TABLE `tbl_job_activity_type`
  MODIFY `job_activity_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_job_payment`
--
ALTER TABLE `tbl_job_payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_landing_door_open_side`
--
ALTER TABLE `tbl_landing_door_open_side`
  MODIFY `door_open_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_landing_door_subtype`
--
ALTER TABLE `tbl_landing_door_subtype`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `tbl_landing_door_type`
--
ALTER TABLE `tbl_landing_door_type`
  MODIFY `door_type_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tbl_leads`
--
ALTER TABLE `tbl_leads`
  MODIFY `lead_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_lead_mail`
--
ALTER TABLE `tbl_lead_mail`
  MODIFY `lead_mail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_lead_management`
--
ALTER TABLE `tbl_lead_management`
  MODIFY `lead_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_lead_stage`
--
ALTER TABLE `tbl_lead_stage`
  MODIFY `stage_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_lead_status`
--
ALTER TABLE `tbl_lead_status`
  MODIFY `lead_status_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_lift_capacity`
--
ALTER TABLE `tbl_lift_capacity`
  MODIFY `capacity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_lift_type`
--
ALTER TABLE `tbl_lift_type`
  MODIFY `lift_type_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_lop`
--
ALTER TABLE `tbl_lop`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `tbl_lop_main`
--
ALTER TABLE `tbl_lop_main`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_machine_capacity`
--
ALTER TABLE `tbl_machine_capacity`
  MODIFY `machine_capacity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_machine_room`
--
ALTER TABLE `tbl_machine_room`
  MODIFY `machine_room_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_machine_type`
--
ALTER TABLE `tbl_machine_type`
  MODIFY `machine_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_main_rope`
--
ALTER TABLE `tbl_main_rope`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_material_detail`
--
ALTER TABLE `tbl_material_detail`
  MODIFY `material_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `tbl_material_mode`
--
ALTER TABLE `tbl_material_mode`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_model`
--
ALTER TABLE `tbl_model`
  MODIFY `model_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_modern_quot`
--
ALTER TABLE `tbl_modern_quot`
  MODIFY `modern_quot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_modern_quot_detail`
--
ALTER TABLE `tbl_modern_quot_detail`
  MODIFY `mod_quot_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_mod_job`
--
ALTER TABLE `tbl_mod_job`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_mod_job_activity`
--
ALTER TABLE `tbl_mod_job_activity`
  MODIFY `job_activity_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_mod_quot`
--
ALTER TABLE `tbl_mod_quot`
  MODIFY `mod_quot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_mod_quot_detail`
--
ALTER TABLE `tbl_mod_quot_detail`
  MODIFY `mod_quot_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_motor_type`
--
ALTER TABLE `tbl_motor_type`
  MODIFY `motor_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_ms_swing`
--
ALTER TABLE `tbl_ms_swing`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_ms_telephonic`
--
ALTER TABLE `tbl_ms_telephonic`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_new_counter_weight`
--
ALTER TABLE `tbl_new_counter_weight`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tbl_new_leads`
--
ALTER TABLE `tbl_new_leads`
  MODIFY `lead_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `tbl_ni_job`
--
ALTER TABLE `tbl_ni_job`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_office_activity`
--
ALTER TABLE `tbl_office_activity`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_oncall_invoice`
--
ALTER TABLE `tbl_oncall_invoice`
  MODIFY `oc_invoice_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_oncall_payment`
--
ALTER TABLE `tbl_oncall_payment`
  MODIFY `oncall_payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_oncall_quot`
--
ALTER TABLE `tbl_oncall_quot`
  MODIFY `oncall_quot_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_oncall_quot_detail`
--
ALTER TABLE `tbl_oncall_quot_detail`
  MODIFY `oncall_quot_detail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_operator_elevator`
--
ALTER TABLE `tbl_operator_elevator`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_other_material`
--
ALTER TABLE `tbl_other_material`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `tbl_overspeed`
--
ALTER TABLE `tbl_overspeed`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_overspeed_governor`
--
ALTER TABLE `tbl_overspeed_governor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_purchase_order`
--
ALTER TABLE `tbl_purchase_order`
  MODIFY `po_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_pwd_doc`
--
ALTER TABLE `tbl_pwd_doc`
  MODIFY `pwd_doc_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_quatation`
--
ALTER TABLE `tbl_quatation`
  MODIFY `quatation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_raw_material`
--
ALTER TABLE `tbl_raw_material`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_revised_amc_quatation`
--
ALTER TABLE `tbl_revised_amc_quatation`
  MODIFY `revised_quatation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_revised_quatation`
--
ALTER TABLE `tbl_revised_quatation`
  MODIFY `revised_quatation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_revised_quotation_material`
--
ALTER TABLE `tbl_revised_quotation_material`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `tbl_revised_renewal_amc_quatation`
--
ALTER TABLE `tbl_revised_renewal_amc_quatation`
  MODIFY `revised_renewl_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_rights_master`
--
ALTER TABLE `tbl_rights_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `tbl_role`
--
ALTER TABLE `tbl_role`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_same_quatation_forsamelead`
--
ALTER TABLE `tbl_same_quatation_forsamelead`
  MODIFY `same_quatation_forsamelead_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_selected_quotation_material`
--
ALTER TABLE `tbl_selected_quotation_material`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=241;

--
-- AUTO_INCREMENT for table `tbl_site`
--
ALTER TABLE `tbl_site`
  MODIFY `site_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tbl_site_expenses`
--
ALTER TABLE `tbl_site_expenses`
  MODIFY `site_expense_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_ss_telescopic`
--
ALTER TABLE `tbl_ss_telescopic`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_status`
--
ALTER TABLE `tbl_status`
  MODIFY `status_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_stock`
--
ALTER TABLE `tbl_stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_tax_add_to_quat`
--
ALTER TABLE `tbl_tax_add_to_quat`
  MODIFY `quat_tax_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_tax_detail`
--
ALTER TABLE `tbl_tax_detail`
  MODIFY `tax_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_tax_to_revised_quat`
--
ALTER TABLE `tbl_tax_to_revised_quat`
  MODIFY `revised_quat_tax_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_todo`
--
ALTER TABLE `tbl_todo`
  MODIFY `todo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `tbl_type_of_lift`
--
ALTER TABLE `tbl_type_of_lift`
  MODIFY `lift_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_user_attendance`
--
ALTER TABLE `tbl_user_attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_user_leave`
--
ALTER TABLE `tbl_user_leave`
  MODIFY `leave_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbl_user_role`
--
ALTER TABLE `tbl_user_role`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_vendor_detail`
--
ALTER TABLE `tbl_vendor_detail`
  MODIFY `vendor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_vendor_mail`
--
ALTER TABLE `tbl_vendor_mail`
  MODIFY `vendor_mail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_vendor_payment`
--
ALTER TABLE `tbl_vendor_payment`
  MODIFY `vendor_payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_wire_rope`
--
ALTER TABLE `tbl_wire_rope`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `tbl_wire_rope_main`
--
ALTER TABLE `tbl_wire_rope_main`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
