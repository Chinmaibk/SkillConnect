-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2026 at 01:26 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skillconnect`
--

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `message` varchar(2000) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `skill_match_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `max_members` int(11) NOT NULL DEFAULT 4,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `college` varchar(200) DEFAULT NULL,
  `end_time` time(6) DEFAULT NULL,
  `organizer_id` int(11) NOT NULL,
  `registration_deadline` date DEFAULT NULL,
  `registration_link` varchar(500) DEFAULT NULL,
  `start_time` time(6) DEFAULT NULL,
  `type` varchar(50) NOT NULL,
  `venue` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `description`, `event_date`, `location`, `max_members`, `created_by`, `created_at`, `college`, `end_time`, `organizer_id`, `registration_deadline`, `registration_link`, `start_time`, `type`, `venue`) VALUES
(1, 'Avishkar national level hackathon', 'National level  24hrs hackathon . with prize pool of 1L.', '2026-11-30', NULL, 4, NULL, '2026-11-28 12:14:19', 'JNNCE, SHIVAMOGGA', '05:30:00.000000', 1, '2026-11-29', 'https://avishkaar.jnnce.ac.in', '10:00:00.000000', 'Hackathon', 'cse seminar hall,JNNCE');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL,
  `skill_type` enum('TEACH','LEARN') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `skill_exchanges`
--

CREATE TABLE `skill_exchanges` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `learn_skills` varchar(1000) NOT NULL,
  `teach_skills` varchar(1000) NOT NULL,
  `title` varchar(150) NOT NULL,
  `owner_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill_exchanges`
--

INSERT INTO `skill_exchanges` (`id`, `created_at`, `description`, `learn_skills`, `teach_skills`, `title`, `owner_id`) VALUES
(1, '2026-11-28 15:57:31.000000', 'I want to learn python from basics', 'Python', 'Java', 'Java for Python', 1);

-- --------------------------------------------------------

--
-- Table structure for table `skill_exchange_applications`
--

CREATE TABLE `skill_exchange_applications` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `message` varchar(1500) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `applicant_id` int(11) NOT NULL,
  `post_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill_exchange_applications`
--

INSERT INTO `skill_exchange_applications` (`id`, `created_at`, `message`, `status`, `applicant_id`, `post_id`) VALUES
(1, '2026-11-28 16:03:59.000000', 'i am good at python and i want to learn java', 'ACCEPTED', 2, 1),
(2, '2026-11-28 16:58:49.000000', 'i want to learn java', 'ACCEPTED', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `skill_matches`
--

CREATE TABLE `skill_matches` (
  `id` bigint(20) NOT NULL,
  `applicant_id` int(11) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `skill_exchange_id` bigint(20) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill_matches`
--

INSERT INTO `skill_matches` (`id`, `applicant_id`, `created_at`, `owner_id`, `skill_exchange_id`, `status`) VALUES
(1, 3, '2026-11-28 16:59:44.000000', 1, 1, 'ACTIVE');

-- --------------------------------------------------------

--
-- Table structure for table `skill_requests`
--

CREATE TABLE `skill_requests` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('PENDING','ACCEPTED','REJECTED') DEFAULT 'PENDING'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `skill_sessions`
--

CREATE TABLE `skill_sessions` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` int(11) NOT NULL,
  `end_time` time(6) NOT NULL,
  `session_date` date NOT NULL,
  `skill_match_id` bigint(20) NOT NULL,
  `start_time` time(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `topic` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `department` varchar(255) DEFAULT NULL,
  `year_of_study` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `email`, `password`, `department`, `year_of_study`, `created_at`) VALUES
(1, 'Chinmai.B.K', 'chinmaibk19@gmail.com', '$2a$10$lQBeuLXk2J.tIi3KmB3guecfRZD59Ai11bqqplys7S0ilRFe8BpIu', 'Computer Science and Engineering', 2, '2026-11-28 09:58:53'),
(2, 'std1', 'std1@gmail.com', '$2a$10$LF0EUJ5mIoFM05kFJ/Bqz.P7dLATKCVnZhen0bawAczNUY.YtwdF2', 'CSE', 1, '2026-11-28 10:29:38'),
(3, 'std2', 'std2@gmail.com', '$2a$10$nTk/uSjJQAGnmacGOURID..QAnYS75mw42nKoukZJaFtZ5nViq7um', 'CSE', 3, '2026-11-28 11:27:10');

-- --------------------------------------------------------

--
-- Table structure for table `team_applications`
--

CREATE TABLE `team_applications` (
  `id` bigint(20) NOT NULL,
  `event_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `status` varchar(20) NOT NULL,
  `applied_at` timestamp NULL DEFAULT current_timestamp(),
  `created_at` datetime(6) NOT NULL,
  `message` varchar(1500) DEFAULT NULL,
  `applicant_id` int(11) NOT NULL,
  `team_post_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `team_posts`
--

CREATE TABLE `team_posts` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `max_members` int(11) NOT NULL,
  `skills_required` varchar(1000) NOT NULL,
  `title` varchar(150) NOT NULL,
  `owner_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team_posts`
--

INSERT INTO `team_posts` (`id`, `created_at`, `description`, `max_members`, `skills_required`, `title`, `owner_id`) VALUES
(1, '2026-11-28 16:02:52.000000', 'its a ai  based hackathon . who are interested in participating with our team plz apply', 3, 'html,css,java', 'codex', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `skill_exchanges`
--
ALTER TABLE `skill_exchanges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKgxnnbb64dloghtw8ks6wmfo54` (`owner_id`);

--
-- Indexes for table `skill_exchange_applications`
--
ALTER TABLE `skill_exchange_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKo8an7ulejk01iap1b7533iu4l` (`applicant_id`),
  ADD KEY `FK98gshb177kikbit7oa1x6ey8s` (`post_id`);

--
-- Indexes for table `skill_matches`
--
ALTER TABLE `skill_matches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_skill_match` (`skill_exchange_id`,`applicant_id`);

--
-- Indexes for table `skill_requests`
--
ALTER TABLE `skill_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Indexes for table `skill_sessions`
--
ALTER TABLE `skill_sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `email_2` (`email`),
  ADD UNIQUE KEY `uk_student_email` (`email`);

--
-- Indexes for table `team_applications`
--
ALTER TABLE `team_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_id` (`event_id`,`student_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `FKj83v42jsqnbce2o3sg7bn203x` (`applicant_id`),
  ADD KEY `fk_team_applications_team_post` (`team_post_id`);

--
-- Indexes for table `team_posts`
--
ALTER TABLE `team_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKqkyvsy49ty1404p8p3yf1iibx` (`owner_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `skill_exchanges`
--
ALTER TABLE `skill_exchanges`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `skill_exchange_applications`
--
ALTER TABLE `skill_exchange_applications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `skill_matches`
--
ALTER TABLE `skill_matches`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `skill_requests`
--
ALTER TABLE `skill_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `skill_sessions`
--
ALTER TABLE `skill_sessions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `team_applications`
--
ALTER TABLE `team_applications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `team_posts`
--
ALTER TABLE `team_posts`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `students` (`id`);

--
-- Constraints for table `skills`
--
ALTER TABLE `skills`
  ADD CONSTRAINT `skills_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `skill_exchanges`
--
ALTER TABLE `skill_exchanges`
  ADD CONSTRAINT `FKgxnnbb64dloghtw8ks6wmfo54` FOREIGN KEY (`owner_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `skill_exchange_applications`
--
ALTER TABLE `skill_exchange_applications`
  ADD CONSTRAINT `FK98gshb177kikbit7oa1x6ey8s` FOREIGN KEY (`post_id`) REFERENCES `skill_exchanges` (`id`),
  ADD CONSTRAINT `FKo8an7ulejk01iap1b7533iu4l` FOREIGN KEY (`applicant_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `skill_requests`
--
ALTER TABLE `skill_requests`
  ADD CONSTRAINT `skill_requests_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `students` (`id`),
  ADD CONSTRAINT `skill_requests_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `team_applications`
--
ALTER TABLE `team_applications`
  ADD CONSTRAINT `FKj83v42jsqnbce2o3sg7bn203x` FOREIGN KEY (`applicant_id`) REFERENCES `students` (`id`),
  ADD CONSTRAINT `FKs6ymo688y7kgt3ldlow99jf0h` FOREIGN KEY (`team_post_id`) REFERENCES `team_posts` (`id`),
  ADD CONSTRAINT `fk_team_applications_team_post` FOREIGN KEY (`team_post_id`) REFERENCES `team_posts` (`id`),
  ADD CONSTRAINT `team_applications_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `team_posts`
--
ALTER TABLE `team_posts`
  ADD CONSTRAINT `FKqkyvsy49ty1404p8p3yf1iibx` FOREIGN KEY (`owner_id`) REFERENCES `students` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
