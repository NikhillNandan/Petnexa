-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 07:02 PM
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
-- Database: `petnexa_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `ai_breed_detection`
--

CREATE TABLE `ai_breed_detection` (
  `detection_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `uploaded_image` varchar(255) NOT NULL,
  `predicted_breed` varchar(100) DEFAULT NULL,
  `confidence_score` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buyer_profiles`
--

CREATE TABLE `buyer_profiles` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `preferences` text DEFAULT NULL,
  `upi_id` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buyer_profiles`
--

INSERT INTO `buyer_profiles` (`profile_id`, `user_id`, `preferences`, `upi_id`) VALUES
(1, 1, '', '8985545407@ybl'),
(2, 2, NULL, 'buyer@upi');

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

CREATE TABLE `certificates` (
  `certificate_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `issued_by` int(11) DEFAULT NULL,
  `certificate_type` enum('VACCINATION','HEALTH','LICENSE') NOT NULL,
  `certificate_file` varchar(255) NOT NULL,
  `issued_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `certificates`
--

INSERT INTO `certificates` (`certificate_id`, `pet_id`, `issued_by`, `certificate_type`, `certificate_file`, `issued_date`, `expiry_date`, `notes`, `created_at`) VALUES
(1, 1, NULL, 'VACCINATION', 'uploads/certificates/vaccination_cert_1_1771495551.pdf', '2026-02-19', NULL, NULL, '2026-02-19 10:05:51'),
(2, 1, NULL, 'HEALTH', 'uploads/certificates/health_cert_1_1771495551.pdf', '2026-02-19', NULL, NULL, '2026-02-19 10:05:51'),
(3, 1, NULL, 'LICENSE', 'uploads/certificates/license_cert_1_1771495551.pdf', '2026-02-19', NULL, NULL, '2026-02-19 10:05:51'),
(4, 2, NULL, 'VACCINATION', 'uploads/certificates/vacc_cert_2_1771496371.pdf', '2026-02-19', NULL, NULL, '2026-02-19 10:19:31'),
(5, 2, NULL, 'HEALTH', 'uploads/certificates/health_cert_2_1771496371.pdf', '2026-02-19', NULL, NULL, '2026-02-19 10:19:31'),
(6, 2, NULL, 'LICENSE', 'uploads/certificates/license_cert_2_1771496371.pdf', '2026-02-19', NULL, NULL, '2026-02-19 10:19:31');

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `message_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message_text` text DEFAULT NULL,
  `message_type` enum('text','image','file') DEFAULT 'text',
  `media_url` varchar(500) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_delivered` tinyint(1) DEFAULT 1,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_messages`
--

INSERT INTO `chat_messages` (`message_id`, `sender_id`, `receiver_id`, `message_text`, `message_type`, `media_url`, `file_name`, `is_read`, `is_delivered`, `sent_at`, `timestamp`) VALUES
(1, 2, 4, 'Hi! Is Max still available?', 'text', NULL, NULL, 1, 1, '2026-02-15 05:37:19', '2026-02-15 10:00:00'),
(2, 4, 2, 'Yes, Max is available! Would you like to schedule a visit?', 'text', NULL, NULL, 1, 1, '2026-02-15 05:37:19', '2026-02-15 10:05:00'),
(3, 2, 4, 'That would be great! Can I see more photos?', 'text', NULL, NULL, 1, 1, '2026-02-15 05:37:19', '2026-02-15 10:10:00'),
(4, 4, 2, 'Sure! Here are some recent photos.', 'text', NULL, NULL, 0, 1, '2026-02-15 05:37:19', '2026-02-15 10:15:00'),
(5, 2, 3, 'I have a grooming appointment tomorrow at 2 PM', 'text', NULL, NULL, 1, 1, '2026-02-15 05:37:19', '2026-02-14 14:00:00'),
(6, 3, 2, 'Yes! We are ready for your appointment. Any special requests?', 'text', NULL, NULL, 1, 1, '2026-02-15 05:37:19', '2026-02-14 14:15:00'),
(7, 2, 3, 'Just a basic bath and nail trim please', 'text', NULL, NULL, 0, 1, '2026-02-15 05:37:19', '2026-02-14 14:20:00'),
(8, 3, 1, 'Hi', 'text', NULL, NULL, 1, 1, '2026-02-18 08:33:50', '2026-02-18 14:03:50'),
(9, 1, 4, 'Hi', 'text', NULL, NULL, 0, 1, '2026-02-19 10:58:01', '2026-02-19 16:28:01'),
(10, 1, 3, 'Hi', 'text', NULL, NULL, 0, 1, '2026-02-19 17:52:26', '2026-02-19 23:22:26'),
(11, 1, 3, 'SIMATS - Associate Trainers - Face Prep.pdf', 'file', 'uploads/chat/1/SIMATS_-_Associate_Trainers_-_Face_Prep_1771523559.pdf', 'SIMATS - Associate Trainers - Face Prep.pdf', 0, 1, '2026-02-19 17:52:39', '2026-02-19 23:22:39');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_appointments`
--

CREATE TABLE `doctor_appointments` (
  `appointment_id` int(11) NOT NULL,
  `pet_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `appointment_date` datetime NOT NULL,
  `booking_time` varchar(20) DEFAULT NULL,
  `service_name` varchar(255) DEFAULT NULL,
  `visit_type` varchar(20) DEFAULT 'clinic',
  `consultation_status` enum('BOOKED','COMPLETED','CANCELLED') DEFAULT 'BOOKED',
  `treatment_notes` text DEFAULT NULL,
  `treatment_charge` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_appointments`
--

INSERT INTO `doctor_appointments` (`appointment_id`, `pet_id`, `doctor_id`, `buyer_id`, `appointment_date`, `booking_time`, `service_name`, `visit_type`, `consultation_status`, `treatment_notes`, `treatment_charge`, `created_at`) VALUES
(1, NULL, 5, 1, '2026-02-16 09:00:00', '09:00 AM', 'General Checkup', 'clinic', 'BOOKED', NULL, 500.00, '2026-02-15 18:41:16'),
(5, 1, 9, 1, '2026-02-16 10:00:00', '10:00 AM', 'Dental Cleaning', 'clinic', 'COMPLETED', '', 2000.00, '2026-02-15 19:26:40'),
(6, 1, 9, 2, '2026-02-16 14:00:00', '02:00 PM', 'Tooth Extraction', 'clinic', 'COMPLETED', '', 3500.00, '2026-02-15 19:26:40'),
(7, NULL, 9, 1, '2026-02-17 11:00:00', '11:00 AM', 'Preventive Health Package', 'home_visit', 'COMPLETED', '', 250.00, '2026-02-15 19:26:40'),
(8, NULL, 5, 1, '2026-02-20 09:30:00', '09:30 AM', 'General Checkup, Vaccination', 'clinic', 'BOOKED', NULL, 800.00, '2026-02-19 17:27:24');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_profiles`
--

CREATE TABLE `doctor_profiles` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `qualification` varchar(255) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `experience` int(11) DEFAULT NULL,
  `hospital` varchar(255) DEFAULT NULL,
  `languages` varchar(255) DEFAULT NULL,
  `upi_id` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_profiles`
--

INSERT INTO `doctor_profiles` (`profile_id`, `user_id`, `qualification`, `specialization`, `experience`, `hospital`, `languages`, `upi_id`) VALUES
(1, 5, 'BVSc, MVSc (Surgery)', 'Pet Surgery & Orthopedics', 12, 'Paws & Care Veterinary Hospital, Anna Nagar', 'English, Tamil, Hindi', 'ananya.vet@ybl'),
(2, 6, 'BVSc, MVSc (Dermatology)', 'Skin & Allergy Specialist', 8, 'Happy Tails Pet Clinic, Jubilee Hills', 'English, Telugu, Hindi', 'rajesh.vet@ybl'),
(3, 7, 'BVSc, PhD (Internal Medicine)', 'Internal Medicine & Cardiology', 15, 'Pet Wellness Center, MG Road', 'English, Kannada, Malayalam', 'priya.vet@ybl'),
(4, 8, 'BVSc, MVSc (Ophthalmology)', 'Eye Specialist & General Care', 6, 'Pawfect Health Veterinary, Sector 22', 'English, Hindi, Punjabi', 'vikram.vet@ybl'),
(5, 9, 'BVSc, MVSc (Dentistry)', 'Dental Care & Preventive Medicine', 10, 'Southern Pet Hospital, Besant Nagar', 'English, Tamil, Malayalam', 'meera.vet@ybl');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_services`
--

CREATE TABLE `doctor_services` (
  `service_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_services`
--

INSERT INTO `doctor_services` (`service_id`, `doctor_id`, `service_name`, `description`, `price`, `duration`, `created_at`) VALUES
(1, 5, 'General Checkup', 'Complete physical examination including vitals, weight, coat, dental check', 500.00, '30 min', '2026-02-15 18:32:25'),
(2, 5, 'Orthopedic Surgery', 'Fracture repair, ligament surgery, joint procedures', 8000.00, '2-3 hrs', '2026-02-15 18:32:25'),
(3, 5, 'Post-Surgery Follow-up', 'Wound check, suture removal, recovery assessment', 300.00, '20 min', '2026-02-15 18:32:25'),
(4, 6, 'Skin Consultation', 'Diagnosis of skin infections, allergies, hot spots, mange', 600.00, '30 min', '2026-02-15 18:32:25'),
(5, 6, 'Allergy Testing', 'Comprehensive allergy panel with blood work and skin scraping', 1500.00, '45 min', '2026-02-15 18:32:25'),
(6, 6, 'Medicated Bath Therapy', 'Therapeutic bath for fungal/bacterial skin infections', 800.00, '1 hr', '2026-02-15 18:32:25'),
(7, 7, 'General Consultation', 'Thorough internal exam, blood pressure, heart auscultation', 700.00, '30 min', '2026-02-15 18:32:25'),
(8, 7, 'Cardiac Screening', 'ECG, echocardiography, and heart health evaluation', 3000.00, '1 hr', '2026-02-15 18:32:25'),
(9, 7, 'Vaccination', 'Core & non-core vaccinations (Rabies, DHPP, Bordetella)', 400.00, '15 min', '2026-02-15 18:32:25'),
(10, 8, 'Eye Examination', 'Slit lamp exam, tonometry, fundoscopy for eye diseases', 800.00, '30 min', '2026-02-15 18:32:25'),
(11, 8, 'Cataract Assessment', 'Detailed cataract evaluation and surgery planning', 1200.00, '45 min', '2026-02-15 18:32:25'),
(12, 8, 'General Checkup', 'Routine wellness exam including dental & ear check', 500.00, '30 min', '2026-02-15 18:32:25'),
(13, 9, 'Dental Cleaning', 'Ultrasonic scaling, polishing, and oral health assessment', 2000.00, '1 hr', '2026-02-15 18:32:25'),
(14, 9, 'Tooth Extraction', 'Extraction of damaged or infected teeth under sedation', 3500.00, '1-2 hrs', '2026-02-15 18:32:25'),
(15, 9, 'Preventive Health Package', 'Complete checkup with blood work, dental exam, and vaccination', 1500.00, '1 hr', '2026-02-15 18:32:25');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pets`
--

CREATE TABLE `pets` (
  `pet_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `pet_name` varchar(100) DEFAULT NULL,
  `species` varchar(50) DEFAULT NULL,
  `breed` varchar(100) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` enum('MALE','FEMALE') DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `availability_status` enum('AVAILABLE','RESERVED','SOLD') DEFAULT 'AVAILABLE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pets`
--

INSERT INTO `pets` (`pet_id`, `seller_id`, `pet_name`, `species`, `breed`, `age`, `gender`, `color`, `price`, `description`, `availability_status`, `created_at`) VALUES
(1, 4, 'Max', 'dog', 'Golden Retriever', 2, 'MALE', 'Golden', 15000.00, 'Friendly and playful golden retriever', 'AVAILABLE', '2026-02-12 20:41:46'),
(2, 4, 'tharun blackdog', 'dog', 'tharun blackdog', 32, 'MALE', '', 15000.00, 'verg good and gracious', 'SOLD', '2026-02-19 10:19:31');

-- --------------------------------------------------------

--
-- Table structure for table `pet_images`
--

CREATE TABLE `pet_images` (
  `image_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `image_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pet_images`
--

INSERT INTO `pet_images` (`image_id`, `pet_id`, `image_url`) VALUES
(2, 2, 'uploads/pets/pet_2_0_1771496371.jpg'),
(3, 2, 'uploads/pets/pet_2_1_1771496371.jpg'),
(4, 2, 'uploads/pets/pet_2_2_1771496371.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `pet_transactions`
--

CREATE TABLE `pet_transactions` (
  `transaction_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('PENDING','SUCCESS','FAILED','BOOKED','CONFIRMED','REJECTED') DEFAULT 'BOOKED',
  `transaction_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pet_transactions`
--

INSERT INTO `pet_transactions` (`transaction_id`, `pet_id`, `buyer_id`, `seller_id`, `amount`, `payment_method`, `payment_status`, `transaction_date`) VALUES
(2, 2, 1, 4, 15050.00, 'COD', 'CONFIRMED', '2026-02-19 15:15:10');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `reviewer_id` int(11) NOT NULL,
  `target_user_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saved_pets`
--

CREATE TABLE `saved_pets` (
  `saved_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `saved_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_profiles`
--

CREATE TABLE `seller_profiles` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `shop_name` varchar(255) DEFAULT NULL,
  `seller_type` enum('INDIVIDUAL','SHOP') DEFAULT 'INDIVIDUAL',
  `upi_id` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seller_profiles`
--

INSERT INTO `seller_profiles` (`profile_id`, `user_id`, `shop_name`, `seller_type`, `upi_id`) VALUES
(1, 4, 'Happy Pets Store', 'SHOP', 'seller@upi');

-- --------------------------------------------------------

--
-- Table structure for table `spa_bookings`
--

CREATE TABLE `spa_bookings` (
  `booking_id` int(11) NOT NULL,
  `spa_id` int(11) NOT NULL,
  `pet_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `booking_date` datetime NOT NULL,
  `booking_time` time DEFAULT '10:00:00',
  `status` varchar(20) DEFAULT 'pending',
  `total_amount` decimal(10,2) DEFAULT 0.00,
  `pet_name` varchar(100) DEFAULT 'Unknown',
  `pet_type` varchar(50) DEFAULT 'Dog',
  `booking_status` enum('BOOKED','COMPLETED','CANCELLED') DEFAULT 'BOOKED',
  `payment_status` enum('PENDING','SUCCESS','FAILED') DEFAULT 'PENDING',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spa_bookings`
--

INSERT INTO `spa_bookings` (`booking_id`, `spa_id`, `pet_id`, `service_id`, `buyer_id`, `user_id`, `booking_date`, `booking_time`, `status`, `total_amount`, `pet_name`, `pet_type`, `booking_status`, `payment_status`, `created_at`) VALUES
(11, 1, 1, 11, 1, 0, '2026-02-15 10:00:00', '10:00:00', 'accepted', 1500.00, 'Unknown', 'Dog', '', 'SUCCESS', '2026-02-15 16:31:46');

-- --------------------------------------------------------

--
-- Table structure for table `spa_profiles`
--

CREATE TABLE `spa_profiles` (
  `spa_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `spa_name` varchar(255) DEFAULT NULL,
  `services_offered` text DEFAULT NULL,
  `upi_id` varchar(100) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 0.0,
  `total_reviews` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spa_profiles`
--

INSERT INTO `spa_profiles` (`spa_id`, `user_id`, `spa_name`, `services_offered`, `upi_id`, `rating`, `total_reviews`) VALUES
(1, 3, 'Paws & Claws Premium Spa', 'Full Grooming, Bathing, Nail Trimming, Teeth Cleaning, Spa Treatment', 'spa@upi', 4.5, 10);

-- --------------------------------------------------------

--
-- Table structure for table `spa_reviews`
--

CREATE TABLE `spa_reviews` (
  `review_id` int(11) NOT NULL,
  `spa_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` int(1) NOT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `review_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spa_reviews`
--

INSERT INTO `spa_reviews` (`review_id`, `spa_id`, `user_id`, `rating`, `review_text`, `created_at`) VALUES
(1, 1, 2, 5, 'Excellent service! My dog loved it and came back looking amazing.', '2026-02-12 20:41:46'),
(2, 1, 2, 4, 'Good grooming, professional staff. A bit pricey but worth it.', '2026-02-12 20:41:46');

-- --------------------------------------------------------

--
-- Table structure for table `spa_services`
--

CREATE TABLE `spa_services` (
  `service_id` int(11) NOT NULL,
  `spa_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT 60,
  `duration` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spa_services`
--

INSERT INTO `spa_services` (`service_id`, `spa_id`, `service_name`, `description`, `duration_minutes`, `duration`, `price`, `created_at`) VALUES
(1, 1, 'Full Grooming Package', 'Complete grooming with bath, haircut, and nail trim', 90, NULL, 1500.00, '2026-02-12 20:41:46'),
(2, 1, 'Basic Bath', 'Gentle bath with premium shampoo', 30, NULL, 500.00, '2026-02-12 20:41:46'),
(3, 1, 'Nail Trimming', 'Professional nail cutting and filing', 15, NULL, 200.00, '2026-02-12 20:41:46'),
(4, 1, 'Teeth Cleaning', 'Dental hygiene service', 45, NULL, 800.00, '2026-02-12 20:41:46'),
(10, 3, 'Full Grooming Package', 'Complete grooming with bath, haircut, and nail trim', 60, '60', 1500.00, '2026-02-15 15:22:58'),
(11, 3, 'Basic Bath', 'Gentle bath with premium shampoo', 60, '30', 500.00, '2026-02-15 15:22:58'),
(12, 3, 'Nail Trimming', 'Professional nail cutting and filing', 60, '15', 200.00, '2026-02-15 15:22:58'),
(14, 3, 'De-shedding Treatment', 'Deep coat treatment to reduce shedding', 60, '45', 1200.00, '2026-02-15 15:22:58');

-- --------------------------------------------------------

--
-- Table structure for table `typing_status`
--

CREATE TABLE `typing_status` (
  `user_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `is_typing` tinyint(1) DEFAULT 0,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `typing_status`
--

INSERT INTO `typing_status` (`user_id`, `recipient_id`, `is_typing`, `updated_at`) VALUES
(1, 3, 0, '2026-02-19 23:22:26'),
(1, 4, 0, '2026-02-19 16:28:01'),
(3, 1, 0, '2026-02-18 14:03:50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('BUYER','SELLER','DOCTOR','SPA_OWNER','ADMIN') NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `pincode` varchar(20) DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `is_online` tinyint(1) DEFAULT 0,
  `last_seen` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `phone`, `password_hash`, `role`, `profile_image`, `address`, `city`, `state`, `pincode`, `is_verified`, `is_online`, `last_seen`, `created_at`) VALUES
(1, 'Timmareddy Prem Kumar Reddy', 'premkumart1087.sse@saveetha.com', '8985545407', 'welcome', 'BUYER', 'uploads/profiles/buyers/profile_buyer.jpg', 'pedda jonnavaram', NULL, NULL, NULL, 0, 0, NULL, '2026-02-12 07:14:44'),
(2, 'Test Buyer', 'buyer@test.com', '1111111111', 'password123', 'BUYER', 'uploads/profiles/buyers/profile_buyer.jpg', '123 Buyer St, Hyderabad', NULL, NULL, NULL, 0, 0, NULL, '2026-02-12 20:41:46'),
(3, 'Paws & Claws Spa Owner', 'spa@test.com', '2222222222', 'password123', 'SPA_OWNER', 'uploads/profiles/spa_owners/profile_spa_owner.jpg', '456 Spa Avenue, Hyderabad, India', NULL, NULL, NULL, 0, 0, NULL, '2026-02-12 20:41:46'),
(4, 'Pet Seller', 'seller@test.com', '3333333333', 'password123', 'SELLER', 'uploads/profiles/sellers/profile_seller.jpg', '789 Seller Road, Hyderabad', NULL, NULL, NULL, 0, 0, NULL, '2026-02-12 20:41:46'),
(5, 'Dr. Ananya Sharma', 'ananya.vet@petnexa.com', '9876543210', 'password123', 'DOCTOR', 'uploads/profiles/doctors/profile_doctor.jpg', 'No. 14, Anna Nagar East, Chennai', 'Chennai', 'Tamil Nadu', '600102', 1, 1, '2026-02-16 00:02:25', '2026-02-15 18:32:25'),
(6, 'Dr. Rajesh Kumar', 'rajesh.vet@petnexa.com', '9876543211', 'password123', 'DOCTOR', 'uploads/profiles/doctors/profile_doctor.jpg', 'Plot 23, Jubilee Hills, Hyderabad', 'Hyderabad', 'Telangana', '500033', 1, 0, '2026-02-16 00:02:25', '2026-02-15 18:32:25'),
(7, 'Dr. Priya Menon', 'priya.vet@petnexa.com', '9876543212', 'password123', 'DOCTOR', 'uploads/profiles/doctors/profile_doctor.jpg', '45, MG Road, Bangalore', 'Bangalore', 'Karnataka', '560001', 1, 1, '2026-02-16 00:02:25', '2026-02-15 18:32:25'),
(8, 'Dr. Vikram Singh', 'vikram.vet@petnexa.com', '9876543213', 'password123', 'DOCTOR', 'uploads/profiles/doctors/profile_doctor.jpg', '78, Sector 22, Chandigarh', 'Chandigarh', 'Punjab', '160022', 1, 0, '2026-02-16 00:02:25', '2026-02-15 18:32:25'),
(9, 'Dr. Meera Nair', 'meera.vet@petnexa.com', '9876543214', 'password123', 'DOCTOR', 'uploads/profiles/doctors/profile_doctor.jpg', '12, Besant Nagar, Chennai', 'Chennai', 'Tamil Nadu', '600090', 1, 1, '2026-02-16 00:02:25', '2026-02-15 18:32:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ai_breed_detection`
--
ALTER TABLE `ai_breed_detection`
  ADD PRIMARY KEY (`detection_id`),
  ADD KEY `fk_ai_user` (`user_id`);

--
-- Indexes for table `buyer_profiles`
--
ALTER TABLE `buyer_profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `fk_buyer_user` (`user_id`);

--
-- Indexes for table `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`certificate_id`),
  ADD KEY `fk_certificate_pet` (`pet_id`),
  ADD KEY `fk_certificate_doctor` (`issued_by`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `fk_chat_sender` (`sender_id`),
  ADD KEY `fk_chat_receiver` (`receiver_id`),
  ADD KEY `idx_conversation` (`sender_id`,`receiver_id`,`timestamp`),
  ADD KEY `idx_timestamp` (`timestamp`),
  ADD KEY `idx_unread` (`receiver_id`,`is_read`),
  ADD KEY `idx_latest_message` (`sender_id`,`receiver_id`,`timestamp`),
  ADD KEY `idx_unread_count` (`receiver_id`,`is_read`,`timestamp`);

--
-- Indexes for table `doctor_appointments`
--
ALTER TABLE `doctor_appointments`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `fk_appointment_pet` (`pet_id`),
  ADD KEY `fk_appointment_doctor` (`doctor_id`),
  ADD KEY `fk_appointment_buyer` (`buyer_id`);

--
-- Indexes for table `doctor_profiles`
--
ALTER TABLE `doctor_profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `fk_doctor_user` (`user_id`);

--
-- Indexes for table `doctor_services`
--
ALTER TABLE `doctor_services`
  ADD PRIMARY KEY (`service_id`),
  ADD KEY `fk_doctor_service_owner` (`doctor_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `fk_notification_user` (`user_id`);

--
-- Indexes for table `pets`
--
ALTER TABLE `pets`
  ADD PRIMARY KEY (`pet_id`),
  ADD KEY `fk_pet_seller` (`seller_id`),
  ADD KEY `idx_pet_species` (`species`),
  ADD KEY `idx_pet_breed` (`breed`);

--
-- Indexes for table `pet_images`
--
ALTER TABLE `pet_images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `fk_pet_image` (`pet_id`);

--
-- Indexes for table `pet_transactions`
--
ALTER TABLE `pet_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `fk_transaction_pet` (`pet_id`),
  ADD KEY `fk_transaction_buyer` (`buyer_id`),
  ADD KEY `fk_transaction_seller` (`seller_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `fk_review_reviewer` (`reviewer_id`),
  ADD KEY `fk_review_target` (`target_user_id`);

--
-- Indexes for table `saved_pets`
--
ALTER TABLE `saved_pets`
  ADD PRIMARY KEY (`saved_id`),
  ADD UNIQUE KEY `unique_saved_pet` (`buyer_id`,`pet_id`),
  ADD KEY `idx_buyer_saved` (`buyer_id`),
  ADD KEY `idx_pet_saved` (`pet_id`);

--
-- Indexes for table `seller_profiles`
--
ALTER TABLE `seller_profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `fk_seller_user` (`user_id`);

--
-- Indexes for table `spa_bookings`
--
ALTER TABLE `spa_bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `fk_spa_booking_pet` (`pet_id`),
  ADD KEY `fk_spa_booking_service` (`service_id`),
  ADD KEY `fk_spa_booking_buyer` (`buyer_id`),
  ADD KEY `fk_booking_spa` (`spa_id`);

--
-- Indexes for table `spa_profiles`
--
ALTER TABLE `spa_profiles`
  ADD PRIMARY KEY (`spa_id`),
  ADD KEY `fk_spa_user` (`user_id`);

--
-- Indexes for table `spa_reviews`
--
ALTER TABLE `spa_reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `fk_review_spa` (`spa_id`),
  ADD KEY `fk_review_user` (`user_id`);

--
-- Indexes for table `spa_services`
--
ALTER TABLE `spa_services`
  ADD PRIMARY KEY (`service_id`),
  ADD KEY `fk_spa_owner` (`spa_id`);

--
-- Indexes for table `typing_status`
--
ALTER TABLE `typing_status`
  ADD PRIMARY KEY (`user_id`,`recipient_id`),
  ADD KEY `fk_typing_user` (`user_id`),
  ADD KEY `fk_typing_recipient` (`recipient_id`),
  ADD KEY `idx_updated` (`updated_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ai_breed_detection`
--
ALTER TABLE `ai_breed_detection`
  MODIFY `detection_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `buyer_profiles`
--
ALTER TABLE `buyer_profiles`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `certificates`
--
ALTER TABLE `certificates`
  MODIFY `certificate_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `doctor_appointments`
--
ALTER TABLE `doctor_appointments`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `doctor_profiles`
--
ALTER TABLE `doctor_profiles`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `doctor_services`
--
ALTER TABLE `doctor_services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pets`
--
ALTER TABLE `pets`
  MODIFY `pet_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pet_images`
--
ALTER TABLE `pet_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pet_transactions`
--
ALTER TABLE `pet_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saved_pets`
--
ALTER TABLE `saved_pets`
  MODIFY `saved_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_profiles`
--
ALTER TABLE `seller_profiles`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `spa_bookings`
--
ALTER TABLE `spa_bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `spa_profiles`
--
ALTER TABLE `spa_profiles`
  MODIFY `spa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `spa_reviews`
--
ALTER TABLE `spa_reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `spa_services`
--
ALTER TABLE `spa_services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ai_breed_detection`
--
ALTER TABLE `ai_breed_detection`
  ADD CONSTRAINT `fk_ai_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `buyer_profiles`
--
ALTER TABLE `buyer_profiles`
  ADD CONSTRAINT `fk_buyer_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `certificates`
--
ALTER TABLE `certificates`
  ADD CONSTRAINT `fk_certificate_doctor` FOREIGN KEY (`issued_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_certificate_pet` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`pet_id`) ON DELETE CASCADE;

--
-- Constraints for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD CONSTRAINT `fk_chat_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_chat_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_appointments`
--
ALTER TABLE `doctor_appointments`
  ADD CONSTRAINT `fk_appointment_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_appointment_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_appointment_pet` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`pet_id`) ON DELETE SET NULL;

--
-- Constraints for table `doctor_profiles`
--
ALTER TABLE `doctor_profiles`
  ADD CONSTRAINT `fk_doctor_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_services`
--
ALTER TABLE `doctor_services`
  ADD CONSTRAINT `fk_doctor_service_owner` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `pets`
--
ALTER TABLE `pets`
  ADD CONSTRAINT `fk_pet_seller` FOREIGN KEY (`seller_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `pet_images`
--
ALTER TABLE `pet_images`
  ADD CONSTRAINT `fk_pet_image` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`pet_id`) ON DELETE CASCADE;

--
-- Constraints for table `pet_transactions`
--
ALTER TABLE `pet_transactions`
  ADD CONSTRAINT `fk_transaction_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_transaction_pet` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`pet_id`),
  ADD CONSTRAINT `fk_transaction_seller` FOREIGN KEY (`seller_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_review_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_review_target` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `saved_pets`
--
ALTER TABLE `saved_pets`
  ADD CONSTRAINT `fk_saved_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_saved_pet` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`pet_id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_profiles`
--
ALTER TABLE `seller_profiles`
  ADD CONSTRAINT `fk_seller_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `spa_bookings`
--
ALTER TABLE `spa_bookings`
  ADD CONSTRAINT `fk_booking_spa` FOREIGN KEY (`spa_id`) REFERENCES `spa_profiles` (`spa_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spa_booking_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_spa_booking_pet` FOREIGN KEY (`pet_id`) REFERENCES `pets` (`pet_id`),
  ADD CONSTRAINT `fk_spa_booking_service` FOREIGN KEY (`service_id`) REFERENCES `spa_services` (`service_id`);

--
-- Constraints for table `spa_profiles`
--
ALTER TABLE `spa_profiles`
  ADD CONSTRAINT `fk_spa_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `spa_reviews`
--
ALTER TABLE `spa_reviews`
  ADD CONSTRAINT `fk_review_spa` FOREIGN KEY (`spa_id`) REFERENCES `spa_profiles` (`spa_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `spa_services`
--
ALTER TABLE `spa_services`
  ADD CONSTRAINT `fk_spa_owner` FOREIGN KEY (`spa_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `typing_status`
--
ALTER TABLE `typing_status`
  ADD CONSTRAINT `fk_typing_recipient` FOREIGN KEY (`recipient_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_typing_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
