-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sty 25, 2026 at 03:41 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `my_ai_help`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `favourites`
--

CREATE TABLE `favourites` (
  `user_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `modalities`
--

CREATE TABLE `modalities` (
  `id` int(11) NOT NULL,
  `type` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `modalities`
--

INSERT INTO `modalities` (`id`, `type`) VALUES
(1, 'Text'),
(2, 'Image'),
(3, 'Audio'),
(4, 'Video'),
(5, 'File');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `models`
--

CREATE TABLE `models` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `model_name` varchar(50) NOT NULL,
  `url` varchar(100) NOT NULL,
  `description` varchar(2048) NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `models`
--

INSERT INTO `models` (`id`, `user_id`, `model_name`, `url`, `description`, `status_id`, `created_at`, `updated_at`) VALUES
(3, 2, 'GPT-5 nano', 'https://platform.openai.com/docs/models/gpt-5-nano', 'GPT-5 Nano is our fastest, cheapest version of GPT-5. It\'s great for summarization and classification tasks. Learn more in our GPT-5 usage guide.', 1, '2026-01-10 19:27:15', '2026-01-10 19:27:15'),
(5, 2, 'GPT-5.2', 'https://platform.openai.com/docs/models/gpt-5.2', 'GPT-5.2 is our flagship model for coding and agentic tasks across industries. Learn more in our latest model guide.', 1, '2026-01-10 20:21:49', '2026-01-10 20:21:49'),
(6, 2, 'GPT-5 mini', 'https://platform.openai.com/docs/models/gpt-5-mini', 'GPT-5 mini is a faster, more cost-efficient version of GPT-5. It\'s great for well-defined tasks and precise prompts. Learn more in our GPT-5 usage guide.', 1, '2026-01-10 20:22:22', '2026-01-10 20:22:22'),
(7, 1, 'Gemini 3 Flash', 'https://ai.google.dev/gemini-api/docs/models?hl=pl#gemini-3-flash', 'Nasz najbardziej zrównoważony model opracowany z myślą o szybkości, skalowalności i pionierskiej inteligencji.', 1, '2026-01-10 20:23:41', '2026-01-24 12:05:19'),
(8, 2, 'Gemini 3 Pro', 'https://ai.google.dev/gemini-api/docs/models?hl=pl#gemini-3-pro', 'Najlepszy na świecie model do rozpoznawania multimodalnego i nasz najpotężniejszy model agentowy i do vibe codingu. Został zbudowany na bazie najnowocześniejszego rozumowania, dzięki czemu zapewnia bogatsze wizualizacje i głębszą interaktywność. ', 1, '2026-01-10 20:24:26', '2026-01-10 20:24:26'),
(9, 2, 'Gemini 2.5 Flash', 'https://ai.google.dev/gemini-api/docs/models?hl=pl#gemini-2.5-flash', 'Nasz najlepszy model pod względem stosunku ceny do wydajności, oferujący wszechstronne możliwości. 2.5 Flash najlepiej sprawdza się w przypadku przetwarzania na dużą skalę, zadań o krótkim czasie oczekiwania i dużej liczbie, które wymagają myślenia, oraz zastosowań związanych z agentami.', 1, '2026-01-10 20:24:55', '2026-01-10 20:24:55'),
(10, 2, 'Gemini 2.5 Flash-Lite', 'https://ai.google.dev/gemini-api/docs/models?hl=pl#gemini-2.5-flash-lite', 'Nasz najszybszy model flash zoptymalizowany pod kątem niskich kosztów i wysokiej przepustowości.', 1, '2026-01-10 20:25:35', '2026-01-10 20:25:35'),
(11, 2, 'Gemini 2.5 Pro', 'https://ai.google.dev/gemini-api/docs/models?hl=pl#gemini-2.5-pro', 'Nasz najnowocześniejszy model myślenia, który potrafi rozwiązywać złożone problemy związane z kodowaniem, matematyką i naukami ścisłymi, a także analizować duże zbiory danych, bazy kodu i dokumenty przy użyciu długiego kontekstu.', 1, '2026-01-10 20:26:03', '2026-01-10 20:26:03'),
(12, 2, 'Sora 2', 'https://platform.openai.com/docs/models/sora-2', 'Sora 2 is our new powerful media generation model, generating videos with synced audio. It can create richly detailed, dynamic clips from natural language or images.', 1, '2026-01-10 20:27:12', '2026-01-10 20:27:12'),
(13, 2, 'Sora 2 Pro', 'https://platform.openai.com/docs/models/sora-2-pro', 'Sora 2 Pro is our state-of-the-art, most advanced media generation model, generating videos with synced audio. It can create richly detailed, dynamic clips from natural language or images.', 1, '2026-01-10 20:27:35', '2026-01-10 20:27:35');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_input_modalities`
--

CREATE TABLE `model_input_modalities` (
  `model_id` int(11) NOT NULL,
  `modality_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `model_input_modalities`
--

INSERT INTO `model_input_modalities` (`model_id`, `modality_id`) VALUES
(3, 1),
(3, 2),
(5, 1),
(5, 2),
(6, 1),
(6, 2),
(7, 1),
(7, 2),
(7, 3),
(7, 4),
(7, 5),
(8, 1),
(8, 2),
(8, 3),
(8, 4),
(8, 5),
(9, 1),
(9, 2),
(9, 3),
(9, 4),
(10, 1),
(10, 2),
(10, 3),
(10, 4),
(10, 5),
(11, 1),
(11, 2),
(11, 3),
(11, 4),
(11, 5),
(12, 1),
(12, 2),
(13, 1),
(13, 2);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_output_modalities`
--

CREATE TABLE `model_output_modalities` (
  `model_id` int(11) NOT NULL,
  `modality_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `model_output_modalities`
--

INSERT INTO `model_output_modalities` (`model_id`, `modality_id`) VALUES
(3, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 3),
(12, 4),
(13, 3),
(13, 4);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_pricings`
--

CREATE TABLE `model_pricings` (
  `model_id` int(11) NOT NULL,
  `pricing_id` int(11) NOT NULL,
  `price` float NOT NULL,
  `amount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `model_pricings`
--

INSERT INTO `model_pricings` (`model_id`, `pricing_id`, `price`, `amount`) VALUES
(3, 2, 0.09, 1000000),
(5, 2, 3.18, 1000000),
(6, 2, 0.46, 1000000),
(7, 2, 1.82, 1000000),
(8, 2, 7.27, 1000000),
(9, 2, 1.09, 1000000),
(10, 2, 0.36, 1000000),
(11, 2, 4.54, 1000000),
(12, 4, 0.36, NULL),
(13, 4, 1.09, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_reports`
--

CREATE TABLE `model_reports` (
  `id` int(11) NOT NULL,
  `target_id` int(11) NOT NULL,
  `description` varchar(200) NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_statuses`
--

CREATE TABLE `model_statuses` (
  `id` int(11) NOT NULL,
  `status` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `model_statuses`
--

INSERT INTO `model_statuses` (`id`, `status`) VALUES
(1, 'Visible'),
(2, 'Hidden');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pricings`
--

CREATE TABLE `pricings` (
  `id` int(11) NOT NULL,
  `type` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `pricings`
--

INSERT INTO `pricings` (`id`, `type`) VALUES
(1, 'Free'),
(2, 'Tokens'),
(3, 'Subscription'),
(4, 'One-time');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `promotion_requests`
--

CREATE TABLE `promotion_requests` (
  `id` int(11) NOT NULL,
  `creator_id` int(11) NOT NULL,
  `description` varchar(200) NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `promotion_requests`
--

INSERT INTO `promotion_requests` (`id`, `creator_id`, `description`, `status_id`, `created_at`, `updated_at`) VALUES
(1, 3, 'Ja bym chciał moderatora.', 1, '2026-01-24 14:13:45', '2026-01-24 14:13:45');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `ratings`
--

CREATE TABLE `ratings` (
  `user_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `rating` int(3) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`user_id`, `post_id`, `rating`, `created_at`) VALUES
(1, 3, 4, '2026-01-10 19:29:01'),
(1, 3, 4, '2026-01-10 19:29:06'),
(1, 3, 4, '2026-01-10 19:29:11'),
(1, 3, 4, '2026-01-10 19:29:15'),
(1, 3, 4, '2026-01-10 19:29:19'),
(1, 5, 5, '2026-01-10 20:28:07'),
(1, 6, 4, '2026-01-10 20:28:26'),
(1, 7, 5, '2026-01-10 20:28:35'),
(1, 8, 4, '2026-01-10 20:29:58'),
(1, 8, 4, '2026-01-10 20:30:04'),
(1, 9, 3, '2026-01-10 20:30:11'),
(1, 10, 2, '2026-01-10 20:30:16'),
(1, 11, 3, '2026-01-10 20:30:21'),
(1, 12, 4, '2026-01-10 20:30:27'),
(1, 13, 4, '2026-01-10 20:30:32'),
(1, 13, 5, '2026-01-10 20:30:37'),
(3, 3, 4, '2026-01-24 18:32:17');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `ticket_statuses`
--

CREATE TABLE `ticket_statuses` (
  `id` int(11) NOT NULL,
  `status` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `ticket_statuses`
--

INSERT INTO `ticket_statuses` (`id`, `status`) VALUES
(1, 'Pending'),
(2, 'Approved'),
(3, 'Denied');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role_id`, `created_at`) VALUES
(1, 'Slav', 'cosmoslaviori@gmail.com', '89c8703637b7043780af6b5b47be8e40ded69250d1bb84d22309e88da1306eb8', 4, '2025-12-12 22:45:55'),
(2, 'Nikkie', 'nikolazaba123@gmail.com', 'be5dfd6ee20a86564c2aeeb365f7a773e512b89d5e221a3f772433c3787e0630', 2, '2025-12-12 22:48:58'),
(3, 'Dan', 'dfritsch777@gmail.com', 'ec4f2dbb3b140095550c9afbbb69b5d6fd9e814b9da82fad0b34e9fcbe56f1cb', 1, '2026-01-24 10:51:57');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_appeals`
--

CREATE TABLE `user_appeals` (
  `id` int(11) NOT NULL,
  `creator_id` int(11) NOT NULL,
  `description` varchar(200) NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_extended_data`
--

CREATE TABLE `user_extended_data` (
  `id` int(11) NOT NULL,
  `adress` varchar(40) DEFAULT NULL,
  `postcode` varchar(6) DEFAULT NULL,
  `phone_number` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_extended_data`
--

INSERT INTO `user_extended_data` (`id`, `adress`, `postcode`, `phone_number`) VALUES
(2, 'Bytom Jainty Józefa 43', '41-902', 679117613);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_reports`
--

CREATE TABLE `user_reports` (
  `id` int(11) NOT NULL,
  `target_id` int(11) NOT NULL,
  `description` varchar(200) NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_roles`
--

CREATE TABLE `user_roles` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `name`) VALUES
(1, 'Użytkownik'),
(2, 'Dostawca Zawartości'),
(3, 'Moderator'),
(4, 'Administrator');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `favourites`
--
ALTER TABLE `favourites`
  ADD KEY `favourites_ibfk_user_id` (`user_id`),
  ADD KEY `favourites_ibfk_post_id` (`post_id`);

--
-- Indeksy dla tabeli `modalities`
--
ALTER TABLE `modalities`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `models`
--
ALTER TABLE `models`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_ibfk_status_id` (`status_id`),
  ADD KEY `posts_ibfk_user_id` (`user_id`);

--
-- Indeksy dla tabeli `model_input_modalities`
--
ALTER TABLE `model_input_modalities`
  ADD PRIMARY KEY (`model_id`,`modality_id`),
  ADD KEY `mim_ibfk_modality_id` (`modality_id`);

--
-- Indeksy dla tabeli `model_output_modalities`
--
ALTER TABLE `model_output_modalities`
  ADD PRIMARY KEY (`model_id`,`modality_id`),
  ADD KEY `mom_ibfk_modality_id` (`modality_id`);

--
-- Indeksy dla tabeli `model_pricings`
--
ALTER TABLE `model_pricings`
  ADD PRIMARY KEY (`model_id`,`pricing_id`),
  ADD KEY `mp_ibfk_pricing_id` (`pricing_id`);

--
-- Indeksy dla tabeli `model_reports`
--
ALTER TABLE `model_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `model_reports_ibfk_target_id` (`target_id`),
  ADD KEY `model_reports_ibfk_status_id` (`status_id`);

--
-- Indeksy dla tabeli `model_statuses`
--
ALTER TABLE `model_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `pricings`
--
ALTER TABLE `pricings`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `promotion_requests`
--
ALTER TABLE `promotion_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `promotions_ibfk_creator_id` (`creator_id`),
  ADD KEY `promotions_ibfk_status_id` (`status_id`);

--
-- Indeksy dla tabeli `ratings`
--
ALTER TABLE `ratings`
  ADD KEY `user_id` (`user_id`),
  ADD KEY `ratings_ibfk_post_id` (`post_id`);

--
-- Indeksy dla tabeli `ticket_statuses`
--
ALTER TABLE `ticket_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indeksy dla tabeli `user_appeals`
--
ALTER TABLE `user_appeals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_appeals_ibfk_target_id` (`creator_id`),
  ADD KEY `user_appeals_ibfk_status_id` (`status_id`);

--
-- Indeksy dla tabeli `user_extended_data`
--
ALTER TABLE `user_extended_data`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `user_reports`
--
ALTER TABLE `user_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_reports_ibfk_target_id` (`target_id`),
  ADD KEY `user_reports_ibfk_status_id` (`status_id`);

--
-- Indeksy dla tabeli `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `modalities`
--
ALTER TABLE `modalities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `models`
--
ALTER TABLE `models`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `model_reports`
--
ALTER TABLE `model_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `model_statuses`
--
ALTER TABLE `model_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pricings`
--
ALTER TABLE `pricings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `promotion_requests`
--
ALTER TABLE `promotion_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ticket_statuses`
--
ALTER TABLE `ticket_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_appeals`
--
ALTER TABLE `user_appeals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_reports`
--
ALTER TABLE `user_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favourites`
--
ALTER TABLE `favourites`
  ADD CONSTRAINT `favourites_ibfk_post_id` FOREIGN KEY (`post_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `favourites_ibfk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `models`
--
ALTER TABLE `models`
  ADD CONSTRAINT `models_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `model_statuses` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `models_ibfk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `model_input_modalities`
--
ALTER TABLE `model_input_modalities`
  ADD CONSTRAINT `mim_ibfk_modality_id` FOREIGN KEY (`modality_id`) REFERENCES `modalities` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `mim_ibfk_model_id` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `model_output_modalities`
--
ALTER TABLE `model_output_modalities`
  ADD CONSTRAINT `mom_ibfk_modality_id` FOREIGN KEY (`modality_id`) REFERENCES `modalities` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `mom_ibfk_model_id` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `model_pricings`
--
ALTER TABLE `model_pricings`
  ADD CONSTRAINT `mp_ibfk_model_id` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `mp_ibfk_pricing_id` FOREIGN KEY (`pricing_id`) REFERENCES `pricings` (`id`) ON UPDATE NO ACTION;

--
-- Constraints for table `model_reports`
--
ALTER TABLE `model_reports`
  ADD CONSTRAINT `model_reports_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`),
  ADD CONSTRAINT `model_reports_ibfk_target_id` FOREIGN KEY (`target_id`) REFERENCES `models` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `promotion_requests`
--
ALTER TABLE `promotion_requests`
  ADD CONSTRAINT `promotions_ibfk_creator_id` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `promotions_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`);

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_ibfk_post_id` FOREIGN KEY (`post_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `ratings_ibfk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_role_id` FOREIGN KEY (`role_id`) REFERENCES `user_roles` (`id`) ON UPDATE NO ACTION;

--
-- Constraints for table `user_appeals`
--
ALTER TABLE `user_appeals`
  ADD CONSTRAINT `user_appeals_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`),
  ADD CONSTRAINT `user_appeals_ibfk_target_id` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_reports`
--
ALTER TABLE `user_reports`
  ADD CONSTRAINT `user_reports_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `user_reports_ibfk_target_id` FOREIGN KEY (`target_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
