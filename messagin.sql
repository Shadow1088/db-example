-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Počítač: 127.0.0.1
-- Vytvořeno: Čtv 27. lis 2025, 08:38
-- Verze serveru: 10.4.32-MariaDB
-- Verze PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databáze: `messagin`
--

-- --------------------------------------------------------

--
-- Struktura tabulky `groups`
--

CREATE TABLE `groups` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `groups`
--

INSERT INTO `groups` (`id`, `title`, `created_at`, `updated_at`) VALUES
(1, 'Developers', '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(2, 'Gamers', '2025-11-27 07:20:17', '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `group_kicks`
--

CREATE TABLE `group_kicks` (
  `id` int(10) UNSIGNED NOT NULL,
  `group_id` int(10) UNSIGNED NOT NULL,
  `user_kick_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `group_kicks`
--

INSERT INTO `group_kicks` (`id`, `group_id`, `user_kick_id`, `created_at`, `updated_at`) VALUES
(1, 1, 3, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(2, 2, 4, '2025-11-27 07:20:17', '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `group_kick_votes`
--

CREATE TABLE `group_kick_votes` (
  `id` int(10) UNSIGNED NOT NULL,
  `group_kick_id` int(10) UNSIGNED NOT NULL,
  `voter_id` int(10) UNSIGNED NOT NULL,
  `vote` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `group_kick_votes`
--

INSERT INTO `group_kick_votes` (`id`, `group_kick_id`, `voter_id`, `vote`, `created_at`) VALUES
(1, 1, 1, 1, '2025-11-27 07:20:17'),
(2, 1, 2, 0, '2025-11-27 07:20:17'),
(3, 2, 2, 1, '2025-11-27 07:20:17'),
(4, 2, 4, 0, '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `group_members`
--

CREATE TABLE `group_members` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `group_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `group_members`
--

INSERT INTO `group_members` (`user_id`, `group_id`, `created_at`) VALUES
(1, 1, '2025-11-27 07:20:17'),
(2, 1, '2025-11-27 07:20:17'),
(2, 2, '2025-11-27 07:20:17'),
(3, 1, '2025-11-27 07:20:17'),
(4, 2, '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `invitations`
--

CREATE TABLE `invitations` (
  `id` int(10) UNSIGNED NOT NULL,
  `state` tinyint(1) NOT NULL DEFAULT 0,
  `sender_id` int(10) UNSIGNED NOT NULL,
  `receiver_id` int(10) UNSIGNED NOT NULL,
  `group_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `active` tinyint(1) GENERATED ALWAYS AS (`state` = 0) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `invitations`
--

INSERT INTO `invitations` (`id`, `state`, `sender_id`, `receiver_id`, `group_id`, `created_at`, `updated_at`) VALUES
(1, 0, 1, 4, 1, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(2, 1, 2, 3, 2, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(3, 2, 1, 3, 1, '2025-11-27 07:20:17', '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `messages`
--

CREATE TABLE `messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `sender_id` int(10) UNSIGNED NOT NULL,
  `body` text NOT NULL,
  `receiver_id` int(10) UNSIGNED DEFAULT NULL,
  `group_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Vypisuji data pro tabulku `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `body`, `receiver_id`, `group_id`, `created_at`) VALUES
(1, 1, 'Hello Bob!', 2, NULL, '2025-11-27 07:20:17'),
(2, 2, 'Hi Alice!', 1, NULL, '2025-11-27 07:20:17'),
(3, 1, 'Welcome to Developers group', NULL, 1, '2025-11-27 07:20:17'),
(4, 2, 'Let\'s play tonight!', NULL, 2, '2025-11-27 07:20:17'),
(5, 4, 'Sure, I\'m joining', NULL, 2, '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `plans`
--

CREATE TABLE `plans` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `cost` decimal(6,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `plans`
--

INSERT INTO `plans` (`id`, `title`, `cost`, `created_at`, `updated_at`) VALUES
(1, 'Free', 0.00, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(2, 'Pro', 9.99, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(3, 'Enterprise', 49.99, '2025-11-27 07:20:17', '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `state` tinyint(1) NOT NULL DEFAULT 0,
  `plan_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `active` tinyint(1) GENERATED ALWAYS AS (`state` = 1) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `user_id`, `state`, `plan_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(2, 2, 0, 1, '2025-11-27 07:20:17', '2025-11-27 07:20:17'),
(3, 4, 1, 3, '2025-11-27 07:20:17', '2025-11-27 07:20:17');

-- --------------------------------------------------------

--
-- Struktura tabulky `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `state` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `users`
--

INSERT INTO `users` (`id`, `username`, `state`, `created_at`, `updated_at`) VALUES
(1, 'alice', 1, '2025-11-27 07:20:16', '2025-11-27 07:20:16'),
(2, 'bob', 1, '2025-11-27 07:20:16', '2025-11-27 07:20:16'),
(3, 'charlie', 0, '2025-11-27 07:20:16', '2025-11-27 07:20:16'),
(4, 'david', 1, '2025-11-27 07:20:16', '2025-11-27 07:20:16');

--
-- Indexy pro exportované tabulky
--

--
-- Indexy pro tabulku `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_group_title` (`title`),
  ADD KEY `idx_groups_created_at` (`created_at`);

--
-- Indexy pro tabulku `group_kicks`
--
ALTER TABLE `group_kicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kicks_group_id` (`group_id`),
  ADD KEY `idx_kicks_user_kick_id` (`user_kick_id`),
  ADD KEY `idx_kicks_created_at` (`created_at`);

--
-- Indexy pro tabulku `group_kick_votes`
--
ALTER TABLE `group_kick_votes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_vote_once` (`group_kick_id`,`voter_id`),
  ADD KEY `idx_votes_kick_id` (`group_kick_id`),
  ADD KEY `idx_votes_voter_id` (`voter_id`),
  ADD KEY `idx_votes_vote` (`vote`),
  ADD KEY `idx_votes_created_at` (`created_at`);

--
-- Indexy pro tabulku `group_members`
--
ALTER TABLE `group_members`
  ADD PRIMARY KEY (`user_id`,`group_id`),
  ADD KEY `idx_group_members_group_id` (`group_id`),
  ADD KEY `idx_group_members_created_at` (`created_at`);

--
-- Indexy pro tabulku `invitations`
--
ALTER TABLE `invitations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_active_inv` (`sender_id`,`receiver_id`,`group_id`,`active`),
  ADD KEY `idx_inv_sender` (`sender_id`),
  ADD KEY `idx_inv_receiver` (`receiver_id`),
  ADD KEY `idx_inv_group` (`group_id`),
  ADD KEY `idx_inv_state` (`state`),
  ADD KEY `idx_inv_created_at` (`created_at`);

--
-- Indexy pro tabulku `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_msg_receiver_created` (`receiver_id`,`created_at`),
  ADD KEY `idx_msg_group_created` (`group_id`,`created_at`),
  ADD KEY `idx_msg_sender` (`sender_id`);

--
-- Indexy pro tabulku `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_plan_title` (`title`);

--
-- Indexy pro tabulku `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_active_subscription` (`user_id`,`active`),
  ADD KEY `idx_sub_user` (`user_id`),
  ADD KEY `idx_sub_plan` (`plan_id`),
  ADD KEY `idx_sub_state` (`state`),
  ADD KEY `idx_sub_created_at` (`created_at`);

--
-- Indexy pro tabulku `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_username` (`username`),
  ADD KEY `idx_user_state` (`state`);

--
-- AUTO_INCREMENT pro tabulky
--

--
-- AUTO_INCREMENT pro tabulku `groups`
--
ALTER TABLE `groups`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pro tabulku `group_kicks`
--
ALTER TABLE `group_kicks`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pro tabulku `group_kick_votes`
--
ALTER TABLE `group_kick_votes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pro tabulku `invitations`
--
ALTER TABLE `invitations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pro tabulku `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pro tabulku `plans`
--
ALTER TABLE `plans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pro tabulku `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pro tabulku `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Omezení pro exportované tabulky
--

--
-- Omezení pro tabulku `group_kicks`
--
ALTER TABLE `group_kicks`
  ADD CONSTRAINT `fk_kicks_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_kicks_user` FOREIGN KEY (`user_kick_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Omezení pro tabulku `group_kick_votes`
--
ALTER TABLE `group_kick_votes`
  ADD CONSTRAINT `fk_votes_kick` FOREIGN KEY (`group_kick_id`) REFERENCES `group_kicks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_votes_voter` FOREIGN KEY (`voter_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Omezení pro tabulku `group_members`
--
ALTER TABLE `group_members`
  ADD CONSTRAINT `fk_group_members_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_group_members_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Omezení pro tabulku `invitations`
--
ALTER TABLE `invitations`
  ADD CONSTRAINT `fk_inv_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_inv_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_inv_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Omezení pro tabulku `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `fk_msg_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_msg_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_msg_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Omezení pro tabulku `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `fk_sub_plan` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sub_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
