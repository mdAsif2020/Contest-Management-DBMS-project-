-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2025 at 01:03 PM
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
-- Database: `contest_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `slug`, `description`, `parent_id`, `created_at`, `updated_at`) VALUES
(2, 'Photography', 'photography', 'Photography contests', NULL, '2025-11-26 08:42:22', '2025-11-26 08:42:22'),
(3, 'Writing', 'writing', 'Writing contests', NULL, '2025-11-26 08:42:22', '2025-11-26 08:42:22'),
(4, 'Design', 'design', 'Design and graphics contests', NULL, '2025-11-26 08:42:22', '2025-11-26 08:42:22'),
(5, 'Video', 'video', 'Video production contests', NULL, '2025-11-26 08:42:22', '2025-11-26 08:42:22'),
(6, 'Music', 'music', 'Music and audio contests', NULL, '2025-11-26 08:42:22', '2025-11-26 08:42:22');

-- --------------------------------------------------------

--
-- Table structure for table `contests`
--

CREATE TABLE `contests` (
  `contest_id` int(11) NOT NULL,
  `contest_type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` text DEFAULT NULL,
  `body` longtext DEFAULT NULL,
  `status` enum('draft','scheduled','published','archived') NOT NULL DEFAULT 'draft',
  `author_id` int(11) NOT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contests`
--

INSERT INTO `contests` (`contest_id`, `contest_type`, `title`, `slug`, `excerpt`, `body`, `status`, `author_id`, `published_at`, `created_at`, `updated_at`) VALUES
(8, 'photo', 'picture', 'picture', '', '', 'draft', 1, NULL, '2025-11-11 05:05:05', '2025-11-11 05:05:05'),
(9, 'Video', 'Videography', 'videography', 'video, shorts', 'Its a contest on videography', 'draft', 1, NULL, '2025-11-13 02:17:50', '2025-11-13 02:17:50'),
(11, 'Video', 'abcdef', 'abcd', '', '', 'draft', 1, NULL, '2025-11-13 03:22:56', '2025-11-13 03:23:56'),
(14, 'game', 'Video games', 'video-games', 'Its a gamming competition', 'gaming at it best\r\n', 'published', 1, NULL, '2025-11-26 08:45:51', '2025-11-26 08:47:27');

-- --------------------------------------------------------

--
-- Table structure for table `contest_categories`
--

CREATE TABLE `contest_categories` (
  `contest_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contest_categories`
--

INSERT INTO `contest_categories` (`contest_id`, `category_id`) VALUES
(14, 5);

-- --------------------------------------------------------

--
-- Table structure for table `contest_comments`
--

CREATE TABLE `contest_comments` (
  `comment_id` int(11) NOT NULL,
  `contest_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `comment_text` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contest_comments`
--

INSERT INTO `contest_comments` (`comment_id`, `contest_id`, `user_id`, `comment_text`, `created_at`, `updated_at`) VALUES
(2, 14, 3, 'Good', '2025-11-26 14:58:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contest_likes`
--

CREATE TABLE `contest_likes` (
  `id` int(11) NOT NULL,
  `contest_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contest_likes`
--

INSERT INTO `contest_likes` (`id`, `contest_id`, `user_id`, `created_at`) VALUES
(3, 14, 3, '2025-11-26 16:32:33');

-- --------------------------------------------------------

--
-- Table structure for table `contest_participants`
--

CREATE TABLE `contest_participants` (
  `id` int(11) NOT NULL,
  `contest_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contest_participants`
--

INSERT INTO `contest_participants` (`id`, `contest_id`, `user_id`, `created_at`) VALUES
(1, 14, 3, '2025-11-26 14:47:56'),
(2, 14, 6, '2025-11-26 16:35:56');

-- --------------------------------------------------------

--
-- Table structure for table `contest_submissions`
--

CREATE TABLE `contest_submissions` (
  `submission_id` int(11) NOT NULL,
  `contest_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `status` enum('submitted','approved','rejected') NOT NULL DEFAULT 'submitted',
  `score` decimal(6,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contest_submissions`
--

INSERT INTO `contest_submissions` (`submission_id`, `contest_id`, `user_id`, `title`, `body`, `status`, `score`, `feedback`, `created_at`, `reviewed_at`) VALUES
(1, 14, 3, 'Tittle', 'Coding', 'approved', 100.00, 'Very good', '2025-11-26 14:48:21', '2025-11-26 16:31:20'),
(2, 14, 6, 'Efootball Professonal', 'I am a good efootball player', 'approved', 100.00, NULL, '2025-11-26 16:36:28', '2025-11-26 16:37:02');

-- --------------------------------------------------------

--
-- Table structure for table `contest_tags`
--

CREATE TABLE `contest_tags` (
  `contest_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contest_tags`
--

INSERT INTO `contest_tags` (`contest_id`, `tag_id`) VALUES
(14, 1);

-- --------------------------------------------------------

--
-- Table structure for table `judge_scores`
--

CREATE TABLE `judge_scores` (
  `judge_score_id` int(11) NOT NULL,
  `submission_id` int(11) NOT NULL,
  `judge_id` int(11) NOT NULL,
  `score` decimal(6,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `verdict` enum('approved','rejected') DEFAULT 'approved',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `judge_scores`
--

INSERT INTO `judge_scores` (`judge_score_id`, `submission_id`, `judge_id`, `score`, `feedback`, `verdict`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 100.00, 'Efootball Pro player', 'approved', '2025-11-26 16:31:20', '2025-11-26 16:31:20'),
(2, 2, 4, 100.00, 'Excellent asif\r\n', 'approved', '2025-11-26 16:37:02', '2025-11-26 16:37:02');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `permission_id` int(11) NOT NULL,
  `code` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`permission_id`, `code`, `description`, `created_at`) VALUES
(1, 'manage_users', 'Can manage users', '2025-11-08 13:02:27'),
(2, 'manage_contests', 'Can add / edit / delete contests', '2025-11-08 13:02:27'),
(3, 'publish_contests', 'Can publish contests', '2025-11-08 13:02:27'),
(4, 'manage_categories', 'Can manage categories', '2025-11-08 13:02:27'),
(5, 'manage_tags', 'Can manage tags', '2025-11-08 13:02:27');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', '2025-11-08 13:02:27', '2025-11-08 13:02:27'),
(2, 'Editor', '2025-11-08 13:02:27', '2025-11-08 13:02:27'),
(3, 'Participant', '2025-11-08 13:02:27', '2025-11-08 13:02:27');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `tag_id` int(11) NOT NULL,
  `tag_name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`tag_id`, `tag_name`, `slug`) VALUES
(1, 'beginner', 'beginner'),
(2, 'intermediate', 'intermediate'),
(3, 'advanced', 'advanced'),
(4, 'creative', 'creative'),
(5, 'fun', 'fun'),
(6, 'professional', 'professional');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role_id` int(11) DEFAULT 2,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `judge_status` enum('pending','approved','rejected') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password_hash`, `role_id`, `is_active`, `created_at`, `updated_at`, `judge_status`) VALUES
(1, 'admin', 'admin@gmail.com', '$2y$10$u95nA.QLqRH9AcLt5NKQluE0jOZjBxdu1SJVzisxqisDscIKZUu.e', 1, 1, '2025-11-08 13:16:38', '2025-11-08 13:28:30', NULL),
(2, 'Asif', 'asif@gmail.com', '$2y$10$wobj/ZWt7gvrqcjXjBrYoeAzFpUwfMFX5hXQ3KJMHkniGwORaW9bW', 2, 1, '2025-11-23 12:45:25', '2025-11-23 12:45:25', NULL),
(3, 'Modabbir', 'modabbir@gmail.com', '$2y$10$dGU3/2bjw98DsEE1i6maB.wcpns9Gmgq9sE5mbSB410HD8HJbGTnq', 2, 1, '2025-11-23 13:01:08', '2025-11-23 13:01:08', NULL),
(4, 'Mr Judge', 'judge@gmail.com', '$2y$10$bCXmX5JnFXlD/QLaKsL66.Q/wwszqsmhZBaRJk1ERADhLcWMTobbO', 3, 1, '2025-11-26 10:21:35', '2025-11-26 10:24:00', 'approved'),
(6, 'asif_user', 'asif2@gmail.com', '$2y$10$zIISiY00/3f8GWUtcGoYW.zqk4k11DtLXmhnnSQv5tqdF7NPHCVwC', 2, 1, '2025-11-26 10:35:32', '2025-11-26 10:35:32', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `uq_categories_slug` (`slug`),
  ADD UNIQUE KEY `uq_categories_name` (`category_name`),
  ADD KEY `fk_categories_parent` (`parent_id`);

--
-- Indexes for table `contests`
--
ALTER TABLE `contests`
  ADD PRIMARY KEY (`contest_id`),
  ADD UNIQUE KEY `uq_contests_slug` (`slug`),
  ADD KEY `fk_contests_author` (`author_id`);

--
-- Indexes for table `contest_categories`
--
ALTER TABLE `contest_categories`
  ADD PRIMARY KEY (`contest_id`,`category_id`),
  ADD KEY `fk_cc_category` (`category_id`);

--
-- Indexes for table `contest_comments`
--
ALTER TABLE `contest_comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `idx_contest_comments` (`contest_id`),
  ADD KEY `idx_user_comments` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `contest_likes`
--
ALTER TABLE `contest_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_contest_user_like` (`contest_id`,`user_id`),
  ADD KEY `idx_contest_likes` (`contest_id`),
  ADD KEY `idx_user_likes` (`user_id`);

--
-- Indexes for table `contest_participants`
--
ALTER TABLE `contest_participants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_participation` (`contest_id`,`user_id`),
  ADD KEY `idx_contest` (`contest_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `contest_submissions`
--
ALTER TABLE `contest_submissions`
  ADD PRIMARY KEY (`submission_id`),
  ADD KEY `idx_submission_contest` (`contest_id`),
  ADD KEY `idx_submission_user` (`user_id`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `contest_tags`
--
ALTER TABLE `contest_tags`
  ADD PRIMARY KEY (`contest_id`,`tag_id`),
  ADD KEY `fk_ct_tag` (`tag_id`);

--
-- Indexes for table `judge_scores`
--
ALTER TABLE `judge_scores`
  ADD PRIMARY KEY (`judge_score_id`),
  ADD UNIQUE KEY `unique_judge_submission` (`submission_id`,`judge_id`),
  ADD KEY `judge_id` (`judge_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `fk_rp_perm` (`permission_id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`tag_id`),
  ADD UNIQUE KEY `uq_tags_slug` (`slug`),
  ADD UNIQUE KEY `uq_tags_name` (`tag_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_role` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `contests`
--
ALTER TABLE `contests`
  MODIFY `contest_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `contest_comments`
--
ALTER TABLE `contest_comments`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contest_likes`
--
ALTER TABLE `contest_likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contest_participants`
--
ALTER TABLE `contest_participants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contest_submissions`
--
ALTER TABLE `contest_submissions`
  MODIFY `submission_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `judge_scores`
--
ALTER TABLE `judge_scores`
  MODIFY `judge_score_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `permission_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `fk_categories_parent` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `contests`
--
ALTER TABLE `contests`
  ADD CONSTRAINT `fk_contests_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `contest_categories`
--
ALTER TABLE `contest_categories`
  ADD CONSTRAINT `fk_cc_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cc_contest` FOREIGN KEY (`contest_id`) REFERENCES `contests` (`contest_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contest_participants`
--
ALTER TABLE `contest_participants`
  ADD CONSTRAINT `fk_participants_contest` FOREIGN KEY (`contest_id`) REFERENCES `contests` (`contest_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_participants_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contest_submissions`
--
ALTER TABLE `contest_submissions`
  ADD CONSTRAINT `fk_submissions_contest` FOREIGN KEY (`contest_id`) REFERENCES `contests` (`contest_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_submissions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contest_tags`
--
ALTER TABLE `contest_tags`
  ADD CONSTRAINT `fk_ct_contest` FOREIGN KEY (`contest_id`) REFERENCES `contests` (`contest_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ct_tag` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`tag_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `judge_scores`
--
ALTER TABLE `judge_scores`
  ADD CONSTRAINT `judge_scores_ibfk_1` FOREIGN KEY (`submission_id`) REFERENCES `contest_submissions` (`submission_id`),
  ADD CONSTRAINT `judge_scores_ibfk_2` FOREIGN KEY (`judge_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `fk_rp_perm` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rp_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
