-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 02, 2026 at 06:48 PM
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
-- Database: `event`
--

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_category`
--

CREATE TABLE `adminapp_tbl_category` (
  `category_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `status` varchar(20) NOT NULL,
  `image` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adminapp_tbl_category`
--

INSERT INTO `adminapp_tbl_category` (`category_id`, `name`, `description`, `status`, `image`) VALUES
(1, 'Wedding', 'A celebratory ceremony marking the union of two people, usually involving an exchange of vows, rings, and formal attire.', 'active', 'category_images/wedd.jpg'),
(2, 'Baptism', 'A foundational Christian sacrament or ordinance involving the ritual use of water—by immersion, pouring, or sprinkling—to symbolize purification, repentance, and initiation into the church community', 'active', 'category_images/bapt.jpg'),
(3, 'Birthday', 'A birthday is the annual anniversary of a person\'s birth, commonly celebrated with parties, gifts, cakes, and heartfelt wishes to honor the individual. It marks a significant personal milestone often shared with friends and family, reflecting on the past year and celebrating the recipient\'s life.', 'active', 'category_images/birth.avif');

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_package`
--

CREATE TABLE `adminapp_tbl_package` (
  `package_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adminapp_tbl_package`
--

INSERT INTO `adminapp_tbl_package` (`package_id`, `name`, `description`, `image`, `price`, `status`) VALUES
(1, 'Silver', ' It offers essential planning, basic décor, and on-day coordination designed for budget-conscious or intimate events.', 'packages/silver.jpg', 200000.00, 'active'),
(2, 'test', 'hh', 'packages/download_o9gnqxV.jpg', 300000.00, 'active'),
(3, 'test', 'hh', 'packages/download_CvWt4xX.jpg', 300000.00, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_package_service`
--

CREATE TABLE `adminapp_tbl_package_service` (
  `pkg_service_id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `service_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adminapp_tbl_package_service`
--

INSERT INTO `adminapp_tbl_package_service` (`pkg_service_id`, `package_id`, `service_id`) VALUES
(4, 1, 1),
(5, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `adminapp_tbl_service`
--

CREATE TABLE `adminapp_tbl_service` (
  `id` bigint(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adminapp_tbl_service`
--

INSERT INTO `adminapp_tbl_service` (`id`, `name`, `description`, `price`, `image`, `status`) VALUES
(1, 'Catering', 'It provides comprehensive food preparation, delivery, and service for events, including menu customization, experienced service staff, and equipment setup (linens, cutlery, chafers)', 220.00, 'services/catering.jpg', 'active'),
(2, 'Stage decoration', 'Transforms event spaces using a combination of backdrops, specialized lighting, props, fabrics, and floral arrangements to match specific themes (traditional, modern, or rustic)', 30000.00, 'services/stagw.jpg', 'active'),
(3, 'Photography', 'A specialized genre focused on documenting a couple\'s wedding day, blending candid, portrait, and documentary styles to narrate the event\'s story', 30000.00, 'services/photo.jpg', 'active'),
(4, 'Anchoring', 'Orchestrates the event, managing the timeline, engaging guests, and creating smooth transitions between rituals, speeches, and performances to ensure high energy', 10004.00, 'services/anchor.jpg', 'active'),
(5, 'Dj', 'A professional who selects, curates, and mixes recorded music for a live audience in clubs, radio, or private events like weddings', 20000.00, 'services/dj_vhj3uFE.jpg', 'active'),
(6, 'Live Band', 'Provides high-energy, customized musical entertainment, ranging from soulful acoustic sets to dance-floor-filling, high-impact performances.', 25000.00, 'services/band.jpg', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add tbl_login', 7, 'add_tbl_login'),
(26, 'Can change tbl_login', 7, 'change_tbl_login'),
(27, 'Can delete tbl_login', 7, 'delete_tbl_login'),
(28, 'Can view tbl_login', 7, 'view_tbl_login'),
(29, 'Can add tbl_user', 8, 'add_tbl_user'),
(30, 'Can change tbl_user', 8, 'change_tbl_user'),
(31, 'Can delete tbl_user', 8, 'delete_tbl_user'),
(32, 'Can view tbl_user', 8, 'view_tbl_user'),
(33, 'Can add tbl_booking', 9, 'add_tbl_booking'),
(34, 'Can change tbl_booking', 9, 'change_tbl_booking'),
(35, 'Can delete tbl_booking', 9, 'delete_tbl_booking'),
(36, 'Can view tbl_booking', 9, 'view_tbl_booking'),
(37, 'Can add tbl_booking_selected_coustomization', 10, 'add_tbl_booking_selected_coustomization'),
(38, 'Can change tbl_booking_selected_coustomization', 10, 'change_tbl_booking_selected_coustomization'),
(39, 'Can delete tbl_booking_selected_coustomization', 10, 'delete_tbl_booking_selected_coustomization'),
(40, 'Can view tbl_booking_selected_coustomization', 10, 'view_tbl_booking_selected_coustomization'),
(41, 'Can add tbl_category', 11, 'add_tbl_category'),
(42, 'Can change tbl_category', 11, 'change_tbl_category'),
(43, 'Can delete tbl_category', 11, 'delete_tbl_category'),
(44, 'Can view tbl_category', 11, 'view_tbl_category'),
(45, 'Can add tbl_package', 12, 'add_tbl_package'),
(46, 'Can change tbl_package', 12, 'change_tbl_package'),
(47, 'Can delete tbl_package', 12, 'delete_tbl_package'),
(48, 'Can view tbl_package', 12, 'view_tbl_package'),
(49, 'Can add tbl_service', 13, 'add_tbl_service'),
(50, 'Can change tbl_service', 13, 'change_tbl_service'),
(51, 'Can delete tbl_service', 13, 'delete_tbl_service'),
(52, 'Can view tbl_service', 13, 'view_tbl_service'),
(53, 'Can add tbl_package_service', 14, 'add_tbl_package_service'),
(54, 'Can change tbl_package_service', 14, 'change_tbl_package_service'),
(55, 'Can delete tbl_package_service', 14, 'delete_tbl_package_service'),
(56, 'Can view tbl_package_service', 14, 'view_tbl_package_service'),
(57, 'Can add tbl_feedback', 15, 'add_tbl_feedback'),
(58, 'Can change tbl_feedback', 15, 'change_tbl_feedback'),
(59, 'Can delete tbl_feedback', 15, 'delete_tbl_feedback'),
(60, 'Can view tbl_feedback', 15, 'view_tbl_feedback'),
(61, 'Can add tbl_chat', 16, 'add_tbl_chat'),
(62, 'Can change tbl_chat', 16, 'change_tbl_chat'),
(63, 'Can delete tbl_chat', 16, 'delete_tbl_chat'),
(64, 'Can view tbl_chat', 16, 'view_tbl_chat'),
(65, 'Can add tbl_payment', 17, 'add_tbl_payment'),
(66, 'Can change tbl_payment', 17, 'change_tbl_payment'),
(67, 'Can delete tbl_payment', 17, 'delete_tbl_payment'),
(68, 'Can view tbl_payment', 17, 'view_tbl_payment'),
(69, 'Can add tbl_message', 18, 'add_tbl_message'),
(70, 'Can change tbl_message', 18, 'change_tbl_message'),
(71, 'Can delete tbl_message', 18, 'delete_tbl_message'),
(72, 'Can view tbl_message', 18, 'view_tbl_message');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clientapp_tbl_booking`
--

CREATE TABLE `clientapp_tbl_booking` (
  `id` bigint(20) NOT NULL,
  `booking_date` datetime(6) NOT NULL,
  `event_date` date NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `advance_amount` decimal(10,2) DEFAULT NULL,
  `payment_status` varchar(20) NOT NULL,
  `payment_id` bigint(20) DEFAULT NULL,
  `is_custom_plan` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clientapp_tbl_booking`
--

INSERT INTO `clientapp_tbl_booking` (`id`, `booking_date`, `event_date`, `total_amount`, `status`, `user_id`, `category_id`, `package_id`, `advance_amount`, `payment_status`, `payment_id`, `is_custom_plan`) VALUES
(18, '2026-03-02 07:24:21.688242', '2026-03-12', 200000.00, 'approved', 3, 2, 1, 20000.00, 'verified', NULL, 0),
(19, '2026-03-02 10:44:49.133965', '2026-03-11', 200000.00, 'pending', 3, 3, 1, NULL, 'pending', NULL, 0),
(20, '2026-03-02 10:53:39.328616', '2026-04-04', 200000.00, 'approved', 3, 2, 1, 20000.00, 'pending', NULL, 0),
(21, '2026-03-02 14:08:49.529539', '2026-03-11', 270220.00, 'approved', 3, 2, 1, 27022.00, 'pending', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `clientapp_tbl_booking_selected_coustomization`
--

CREATE TABLE `clientapp_tbl_booking_selected_coustomization` (
  `id` bigint(20) NOT NULL,
  `service_price` decimal(10,2) NOT NULL,
  `booking_id` bigint(20) NOT NULL,
  `service_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clientapp_tbl_booking_selected_coustomization`
--

INSERT INTO `clientapp_tbl_booking_selected_coustomization` (`id`, `service_price`, `booking_id`, `service_id`) VALUES
(50, 30000.00, 21, 3),
(51, 220.00, 21, 1),
(52, 30000.00, 21, 2),
(53, 10000.00, 21, 4);

-- --------------------------------------------------------

--
-- Table structure for table `clientapp_tbl_chat`
--

CREATE TABLE `clientapp_tbl_chat` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `booking_id` bigint(20) NOT NULL,
  `customer_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clientapp_tbl_chat`
--

INSERT INTO `clientapp_tbl_chat` (`id`, `created_at`, `is_active`, `admin_id`, `booking_id`, `customer_id`) VALUES
(3, '2026-03-02 07:25:51.768769', 1, 4, 18, 3);

-- --------------------------------------------------------

--
-- Table structure for table `clientapp_tbl_feedback`
--

CREATE TABLE `clientapp_tbl_feedback` (
  `id` bigint(20) NOT NULL,
  `rating` int(11) DEFAULT NULL,
  `review` longtext NOT NULL,
  `type` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `booking_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clientapp_tbl_feedback`
--

INSERT INTO `clientapp_tbl_feedback` (`id`, `rating`, `review`, `type`, `created_at`, `booking_id`, `user_id`) VALUES
(3, 3, 'hh', 'feedback', '2026-02-28 06:00:18.597925', NULL, 2),
(4, 2, 'ssx', 'feedback', '2026-02-28 06:01:54.151380', NULL, 2),
(6, 3, 'hhj', 'feedback', '2026-03-02 11:11:51.218454', 19, 3);

-- --------------------------------------------------------

--
-- Table structure for table `clientapp_tbl_message`
--

CREATE TABLE `clientapp_tbl_message` (
  `id` bigint(20) NOT NULL,
  `content` longtext NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `is_read` tinyint(1) NOT NULL,
  `chat_id` bigint(20) NOT NULL,
  `sender_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clientapp_tbl_message`
--

INSERT INTO `clientapp_tbl_message` (`id`, `content`, `timestamp`, `is_read`, `chat_id`, `sender_id`) VALUES
(13, 'hh', '2026-03-02 07:16:58.152483', 0, 2, 4),
(14, 'hhhh', '2026-03-02 07:21:18.567646', 0, 2, 4),
(15, 'iam client', '2026-03-02 07:26:23.186320', 0, 3, 4),
(16, 'iam client', '2026-03-02 07:26:23.204617', 0, 3, 4),
(17, 'iam admin', '2026-03-02 07:26:46.022526', 0, 3, 4),
(18, 'ok', '2026-03-02 08:32:03.182567', 0, 3, 4),
(19, 'ok iam admn', '2026-03-02 08:32:15.038910', 0, 3, 4),
(20, 'ngh', '2026-03-02 08:37:29.444837', 0, 3, 4),
(21, 'iam admin', '2026-03-02 09:12:10.520950', 0, 3, 4),
(22, 'hiii', '2026-03-02 09:15:15.305981', 0, 3, 4),
(23, 'iam admin', '2026-03-02 09:16:14.625186', 0, 3, 4),
(24, 'hiii', '2026-03-02 09:18:22.933450', 0, 3, 4),
(25, 'iam  admin bitch', '2026-03-02 09:24:18.139342', 1, 3, 1),
(26, 'Hey There!!!', '2026-03-02 09:26:57.155421', 0, 3, 4),
(27, 'hii', '2026-03-02 10:28:23.701157', 0, 3, 4),
(28, 'hii', '2026-03-02 10:32:53.046260', 0, 3, 4),
(29, 'hii', '2026-03-02 15:00:54.333995', 0, 3, 4),
(30, 'hi', '2026-03-02 15:01:38.548160', 1, 3, 1),
(31, 'ii', '2026-03-02 16:55:40.346712', 1, 3, 1),
(32, 'hii', '2026-03-02 17:43:29.402974', 0, 3, 4);

-- --------------------------------------------------------

--
-- Table structure for table `clientapp_tbl_payment`
--

CREATE TABLE `clientapp_tbl_payment` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `date` datetime(6) NOT NULL,
  `mode_of_payment` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL,
  `booking_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clientapp_tbl_payment`
--

INSERT INTO `clientapp_tbl_payment` (`id`, `amount`, `date`, `mode_of_payment`, `status`, `booking_id`) VALUES
(5, 20000.00, '2026-03-02 07:25:32.564504', 'Online', 'pending', 18);

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(11, 'adminapp', 'tbl_category'),
(12, 'adminapp', 'tbl_package'),
(14, 'adminapp', 'tbl_package_service'),
(13, 'adminapp', 'tbl_service'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(9, 'clientapp', 'tbl_booking'),
(10, 'clientapp', 'tbl_booking_selected_coustomization'),
(16, 'clientapp', 'tbl_chat'),
(15, 'clientapp', 'tbl_feedback'),
(18, 'clientapp', 'tbl_message'),
(17, 'clientapp', 'tbl_payment'),
(5, 'contenttypes', 'contenttype'),
(7, 'homeapp', 'tbl_login'),
(8, 'homeapp', 'tbl_user'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-02-20 07:25:50.090799'),
(2, 'auth', '0001_initial', '2026-02-20 07:25:50.562060'),
(3, 'admin', '0001_initial', '2026-02-20 07:25:50.671604'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-02-20 07:25:50.692823'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-02-20 07:25:50.694828'),
(6, 'adminapp', '0001_initial', '2026-02-20 07:25:50.834337'),
(7, 'contenttypes', '0002_remove_content_type_name', '2026-02-20 07:25:50.884875'),
(8, 'auth', '0002_alter_permission_name_max_length', '2026-02-20 07:25:50.933086'),
(9, 'auth', '0003_alter_user_email_max_length', '2026-02-20 07:25:50.958480'),
(10, 'auth', '0004_alter_user_username_opts', '2026-02-20 07:25:50.965429'),
(11, 'auth', '0005_alter_user_last_login_null', '2026-02-20 07:25:51.006938'),
(12, 'auth', '0006_require_contenttypes_0002', '2026-02-20 07:25:51.015627'),
(13, 'auth', '0007_alter_validators_add_error_messages', '2026-02-20 07:25:51.027755'),
(14, 'auth', '0008_alter_user_username_max_length', '2026-02-20 07:25:51.043757'),
(15, 'auth', '0009_alter_user_last_name_max_length', '2026-02-20 07:25:51.057362'),
(16, 'auth', '0010_alter_group_name_max_length', '2026-02-20 07:25:51.070123'),
(17, 'auth', '0011_update_proxy_permissions', '2026-02-20 07:25:51.081869'),
(18, 'auth', '0012_alter_user_first_name_max_length', '2026-02-20 07:25:51.098450'),
(19, 'homeapp', '0001_initial', '2026-02-20 07:25:51.160639'),
(20, 'clientapp', '0001_initial', '2026-02-20 07:25:51.222767'),
(21, 'clientapp', '0002_tbl_booking_selected_coustomization', '2026-02-20 07:25:51.349251'),
(22, 'sessions', '0001_initial', '2026-02-20 07:25:51.389573'),
(23, 'clientapp', '0003_remove_tbl_booking_advance_amount_and_more', '2026-02-20 09:45:31.380112'),
(24, 'clientapp', '0004_tbl_feedback', '2026-02-28 05:33:49.206368'),
(25, 'clientapp', '0005_tbl_booking_category_tbl_booking_package', '2026-02-28 09:36:40.248685'),
(26, 'clientapp', '0006_tbl_booking_is_custom_plan', '2026-03-01 14:29:42.148928'),
(27, 'clientapp', '0007_tbl_booking_advance_amount', '2026-03-01 14:53:48.164621'),
(28, 'clientapp', '0008_tbl_chat_remove_tbl_booking_is_custom_plan_and_more', '2026-03-01 16:22:23.714209'),
(29, 'clientapp', '0009_alter_tbl_message_sender', '2026-03-01 16:46:12.515079'),
(30, 'clientapp', '0010_tbl_booking_is_custom_plan', '2026-03-02 05:37:26.741187');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('7nsfu6539a1ay5uz9wk2x379on5v6kbr', '.eJyrVsrJT8_Mi89MUbIy1FFKzU3MzFGyUkpMyc3Mc0gH8fSS83OVdJSK8nNSgRKOIAkgN7m0uCQ_N7UIrNFYRyktLzEXJF9anFoEAkAlOUhCSrUAM7Qi3Q:1vx7J6:ZtvtU5aPMtPasZMqRX7KJs1euZ3et_eF65r4Np6M5qw', '2026-03-16 17:43:48.565361');

-- --------------------------------------------------------

--
-- Table structure for table `homeapp_tbl_login`
--

CREATE TABLE `homeapp_tbl_login` (
  `id` bigint(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `homeapp_tbl_login`
--

INSERT INTO `homeapp_tbl_login` (`id`, `email`, `password`, `role`) VALUES
(1, 'admin@gmail.com', '123', 'Admin'),
(2, 'abin2@gmail.com', 'abin123456', 'Blocked'),
(3, 'jithin1@gmail.com', 'jithin03', 'Blocked'),
(4, 'user@gmail.com', 'user@12345', 'Client');

-- --------------------------------------------------------

--
-- Table structure for table `homeapp_tbl_user`
--

CREATE TABLE `homeapp_tbl_user` (
  `id` bigint(20) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `phno` varchar(15) NOT NULL,
  `login_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `homeapp_tbl_user`
--

INSERT INTO `homeapp_tbl_user` (`id`, `fname`, `lname`, `phno`, `login_id`) VALUES
(1, 'abin', 'abin', '9878095648', 2),
(2, 'jithin', 'jose', '6324863567', 3),
(3, 'userrrrr', 'user', '1234567899', 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `adminapp_tbl_category`
--
ALTER TABLE `adminapp_tbl_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `adminapp_tbl_package`
--
ALTER TABLE `adminapp_tbl_package`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `adminapp_tbl_package_service`
--
ALTER TABLE `adminapp_tbl_package_service`
  ADD PRIMARY KEY (`pkg_service_id`),
  ADD KEY `adminapp_tbl_package_package_id_96d4b558_fk_adminapp_` (`package_id`),
  ADD KEY `adminapp_tbl_package_service_id_26dca2a1_fk_adminapp_` (`service_id`);

--
-- Indexes for table `adminapp_tbl_service`
--
ALTER TABLE `adminapp_tbl_service`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `clientapp_tbl_booking`
--
ALTER TABLE `clientapp_tbl_booking`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_id` (`payment_id`),
  ADD KEY `clientapp_tbl_booking_user_id_9c1f1d1c_fk_homeapp_tbl_user_id` (`user_id`),
  ADD KEY `clientapp_tbl_bookin_category_id_46ade795_fk_adminapp_` (`category_id`),
  ADD KEY `clientapp_tbl_bookin_package_id_bc8aea89_fk_adminapp_` (`package_id`);

--
-- Indexes for table `clientapp_tbl_booking_selected_coustomization`
--
ALTER TABLE `clientapp_tbl_booking_selected_coustomization`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clientapp_tbl_bookin_booking_id_268883f7_fk_clientapp` (`booking_id`),
  ADD KEY `clientapp_tbl_bookin_service_id_f2005ca9_fk_adminapp_` (`service_id`);

--
-- Indexes for table `clientapp_tbl_chat`
--
ALTER TABLE `clientapp_tbl_chat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clientapp_tbl_chat_booking_id_abf4b171_fk_clientapp` (`booking_id`),
  ADD KEY `clientapp_tbl_chat_customer_id_e0b92633_fk_homeapp_tbl_user_id` (`customer_id`),
  ADD KEY `clientapp_tbl_chat_admin_id_cf6be766_fk_homeapp_tbl_login_id` (`admin_id`);

--
-- Indexes for table `clientapp_tbl_feedback`
--
ALTER TABLE `clientapp_tbl_feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clientapp_tbl_feedba_booking_id_e8f03f1b_fk_clientapp` (`booking_id`),
  ADD KEY `clientapp_tbl_feedback_user_id_4f131145_fk_homeapp_tbl_user_id` (`user_id`);

--
-- Indexes for table `clientapp_tbl_message`
--
ALTER TABLE `clientapp_tbl_message`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clientapp_tbl_message_chat_id_efda2dd8_fk_clientapp_tbl_chat_id` (`chat_id`),
  ADD KEY `clientapp_tbl_message_sender_id_fd2cfb2d_fk_homeapp_tbl_login_id` (`sender_id`);

--
-- Indexes for table `clientapp_tbl_payment`
--
ALTER TABLE `clientapp_tbl_payment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clientapp_tbl_paymen_booking_id_1428dff3_fk_clientapp` (`booking_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `homeapp_tbl_login`
--
ALTER TABLE `homeapp_tbl_login`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `homeapp_tbl_user`
--
ALTER TABLE `homeapp_tbl_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `homeapp_tbl_user_login_id_a4c0b216_fk_homeapp_tbl_login_id` (`login_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `adminapp_tbl_category`
--
ALTER TABLE `adminapp_tbl_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `adminapp_tbl_package`
--
ALTER TABLE `adminapp_tbl_package`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `adminapp_tbl_package_service`
--
ALTER TABLE `adminapp_tbl_package_service`
  MODIFY `pkg_service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `adminapp_tbl_service`
--
ALTER TABLE `adminapp_tbl_service`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clientapp_tbl_booking`
--
ALTER TABLE `clientapp_tbl_booking`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `clientapp_tbl_booking_selected_coustomization`
--
ALTER TABLE `clientapp_tbl_booking_selected_coustomization`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `clientapp_tbl_chat`
--
ALTER TABLE `clientapp_tbl_chat`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `clientapp_tbl_feedback`
--
ALTER TABLE `clientapp_tbl_feedback`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `clientapp_tbl_message`
--
ALTER TABLE `clientapp_tbl_message`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `clientapp_tbl_payment`
--
ALTER TABLE `clientapp_tbl_payment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `homeapp_tbl_login`
--
ALTER TABLE `homeapp_tbl_login`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `homeapp_tbl_user`
--
ALTER TABLE `homeapp_tbl_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `adminapp_tbl_package_service`
--
ALTER TABLE `adminapp_tbl_package_service`
  ADD CONSTRAINT `adminapp_tbl_package_package_id_96d4b558_fk_adminapp_` FOREIGN KEY (`package_id`) REFERENCES `adminapp_tbl_package` (`package_id`),
  ADD CONSTRAINT `adminapp_tbl_package_service_id_26dca2a1_fk_adminapp_` FOREIGN KEY (`service_id`) REFERENCES `adminapp_tbl_service` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `clientapp_tbl_booking`
--
ALTER TABLE `clientapp_tbl_booking`
  ADD CONSTRAINT `clientapp_tbl_bookin_category_id_46ade795_fk_adminapp_` FOREIGN KEY (`category_id`) REFERENCES `adminapp_tbl_category` (`category_id`),
  ADD CONSTRAINT `clientapp_tbl_bookin_package_id_bc8aea89_fk_adminapp_` FOREIGN KEY (`package_id`) REFERENCES `adminapp_tbl_package` (`package_id`),
  ADD CONSTRAINT `clientapp_tbl_bookin_payment_id_44c2c164_fk_clientapp` FOREIGN KEY (`payment_id`) REFERENCES `clientapp_tbl_payment` (`id`),
  ADD CONSTRAINT `clientapp_tbl_booking_user_id_9c1f1d1c_fk_homeapp_tbl_user_id` FOREIGN KEY (`user_id`) REFERENCES `homeapp_tbl_user` (`id`);

--
-- Constraints for table `clientapp_tbl_booking_selected_coustomization`
--
ALTER TABLE `clientapp_tbl_booking_selected_coustomization`
  ADD CONSTRAINT `clientapp_tbl_bookin_booking_id_268883f7_fk_clientapp` FOREIGN KEY (`booking_id`) REFERENCES `clientapp_tbl_booking` (`id`),
  ADD CONSTRAINT `clientapp_tbl_bookin_service_id_f2005ca9_fk_adminapp_` FOREIGN KEY (`service_id`) REFERENCES `adminapp_tbl_service` (`id`);

--
-- Constraints for table `clientapp_tbl_chat`
--
ALTER TABLE `clientapp_tbl_chat`
  ADD CONSTRAINT `clientapp_tbl_chat_admin_id_cf6be766_fk_homeapp_tbl_login_id` FOREIGN KEY (`admin_id`) REFERENCES `homeapp_tbl_login` (`id`),
  ADD CONSTRAINT `clientapp_tbl_chat_booking_id_abf4b171_fk_clientapp` FOREIGN KEY (`booking_id`) REFERENCES `clientapp_tbl_booking` (`id`),
  ADD CONSTRAINT `clientapp_tbl_chat_customer_id_e0b92633_fk_homeapp_tbl_user_id` FOREIGN KEY (`customer_id`) REFERENCES `homeapp_tbl_user` (`id`);

--
-- Constraints for table `clientapp_tbl_feedback`
--
ALTER TABLE `clientapp_tbl_feedback`
  ADD CONSTRAINT `clientapp_tbl_feedba_booking_id_e8f03f1b_fk_clientapp` FOREIGN KEY (`booking_id`) REFERENCES `clientapp_tbl_booking` (`id`),
  ADD CONSTRAINT `clientapp_tbl_feedback_user_id_4f131145_fk_homeapp_tbl_user_id` FOREIGN KEY (`user_id`) REFERENCES `homeapp_tbl_user` (`id`);

--
-- Constraints for table `clientapp_tbl_message`
--
ALTER TABLE `clientapp_tbl_message`
  ADD CONSTRAINT `clientapp_tbl_message_chat_id_efda2dd8_fk_clientapp_tbl_chat_id` FOREIGN KEY (`chat_id`) REFERENCES `clientapp_tbl_chat` (`id`),
  ADD CONSTRAINT `clientapp_tbl_message_sender_id_fd2cfb2d_fk_homeapp_tbl_login_id` FOREIGN KEY (`sender_id`) REFERENCES `homeapp_tbl_login` (`id`);

--
-- Constraints for table `clientapp_tbl_payment`
--
ALTER TABLE `clientapp_tbl_payment`
  ADD CONSTRAINT `clientapp_tbl_paymen_booking_id_1428dff3_fk_clientapp` FOREIGN KEY (`booking_id`) REFERENCES `clientapp_tbl_booking` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `homeapp_tbl_user`
--
ALTER TABLE `homeapp_tbl_user`
  ADD CONSTRAINT `homeapp_tbl_user_login_id_a4c0b216_fk_homeapp_tbl_login_id` FOREIGN KEY (`login_id`) REFERENCES `homeapp_tbl_login` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
