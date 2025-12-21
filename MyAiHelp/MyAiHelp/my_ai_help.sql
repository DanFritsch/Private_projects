-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Czas generowania: 19 Gru 2025, 18:52
-- Wersja serwera: 10.4.25-MariaDB
-- Wersja PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `my_ai_help`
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
  `type` varchar(30) COLLATE utf8_polish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `modalities`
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
  `model_name` varchar(50) COLLATE utf8_polish_ci NOT NULL,
  `url` varchar(100) COLLATE utf8_polish_ci NOT NULL,
  `description` varchar(2048) COLLATE utf8_polish_ci NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_input_modalities`
--

CREATE TABLE `model_input_modalities` (
  `model_id` int(11) NOT NULL,
  `modality_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_output_modalities`
--

CREATE TABLE `model_output_modalities` (
  `model_id` int(11) NOT NULL,
  `modality_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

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

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `model_reports`
--

CREATE TABLE `model_reports` (
  `id` int(11) NOT NULL,
  `target_id` int(11) NOT NULL,
  `description` varchar(200) COLLATE utf8_polish_ci NOT NULL,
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
  `status` varchar(30) COLLATE utf8_polish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `model_statuses`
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
  `type` varchar(30) COLLATE utf8_polish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `pricings`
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
  `description` varchar(200) COLLATE utf8_polish_ci NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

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

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `ticket_statuses`
--

CREATE TABLE `ticket_statuses` (
  `id` int(11) NOT NULL,
  `status` varchar(30) COLLATE utf8_polish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `ticket_statuses`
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
  `username` varchar(30) COLLATE utf8_polish_ci NOT NULL,
  `email` varchar(100) COLLATE utf8_polish_ci NOT NULL,
  `password` varchar(255) COLLATE utf8_polish_ci NOT NULL,
  `role_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role_id`, `created_at`) VALUES
(1, 'Slav', 'cosmoslaviori@gmail.com', '*781BB47CAAEE51790F359E71F6C26D42D8848606', 4, '2025-12-12 22:45:55'),
(2, 'Nikkie', 'nikolazaba123@gmail.com', '*9BA05113251579A63E18EFFE7AC8CD341E299335', 2, '2025-12-12 22:48:58');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_appeals`
--

CREATE TABLE `user_appeals` (
  `id` int(11) NOT NULL,
  `creator_id` int(11) NOT NULL,
  `description` varchar(200) COLLATE utf8_polish_ci NOT NULL,
  `status_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_reports`
--

CREATE TABLE `user_reports` (
  `id` int(11) NOT NULL,
  `target_id` int(11) NOT NULL,
  `description` varchar(200) COLLATE utf8_polish_ci NOT NULL,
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
  `name` varchar(30) COLLATE utf8_polish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `user_roles`
--

INSERT INTO `user_roles` (`id`, `name`) VALUES
(1, 'Default'),
(2, 'Content provider'),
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
-- AUTO_INCREMENT dla zrzuconych tabel
--

--
-- AUTO_INCREMENT dla tabeli `modalities`
--
ALTER TABLE `modalities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT dla tabeli `models`
--
ALTER TABLE `models`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT dla tabeli `model_reports`
--
ALTER TABLE `model_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT dla tabeli `model_statuses`
--
ALTER TABLE `model_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `pricings`
--
ALTER TABLE `pricings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT dla tabeli `promotion_requests`
--
ALTER TABLE `promotion_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT dla tabeli `ticket_statuses`
--
ALTER TABLE `ticket_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT dla tabeli `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `user_appeals`
--
ALTER TABLE `user_appeals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT dla tabeli `user_reports`
--
ALTER TABLE `user_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT dla tabeli `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ograniczenia dla zrzutów tabel
--

--
-- Ograniczenia dla tabeli `favourites`
--
ALTER TABLE `favourites`
  ADD CONSTRAINT `favourites_ibfk_post_id` FOREIGN KEY (`post_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `favourites_ibfk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `models`
--
ALTER TABLE `models`
  ADD CONSTRAINT `models_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `model_statuses` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `models_ibfk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `model_input_modalities`
--
ALTER TABLE `model_input_modalities`
  ADD CONSTRAINT `mim_ibfk_modality_id` FOREIGN KEY (`modality_id`) REFERENCES `modalities` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `mim_ibfk_model_id` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `model_output_modalities`
--
ALTER TABLE `model_output_modalities`
  ADD CONSTRAINT `mom_ibfk_modality_id` FOREIGN KEY (`modality_id`) REFERENCES `modalities` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `mom_ibfk_model_id` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `model_pricings`
--
ALTER TABLE `model_pricings`
  ADD CONSTRAINT `mp_ibfk_model_id` FOREIGN KEY (`model_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `mp_ibfk_pricing_id` FOREIGN KEY (`pricing_id`) REFERENCES `pricings` (`id`) ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `model_reports`
--
ALTER TABLE `model_reports`
  ADD CONSTRAINT `model_reports_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`),
  ADD CONSTRAINT `model_reports_ibfk_target_id` FOREIGN KEY (`target_id`) REFERENCES `models` (`id`) ON DELETE CASCADE;

--
-- Ograniczenia dla tabeli `promotion_requests`
--
ALTER TABLE `promotion_requests`
  ADD CONSTRAINT `promotions_ibfk_creator_id` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `promotions_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`);

--
-- Ograniczenia dla tabeli `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_ibfk_post_id` FOREIGN KEY (`post_id`) REFERENCES `models` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `ratings_ibfk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_role_id` FOREIGN KEY (`role_id`) REFERENCES `user_roles` (`id`) ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `user_appeals`
--
ALTER TABLE `user_appeals`
  ADD CONSTRAINT `user_appeals_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`),
  ADD CONSTRAINT `user_appeals_ibfk_target_id` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ograniczenia dla tabeli `user_reports`
--
ALTER TABLE `user_reports`
  ADD CONSTRAINT `user_reports_ibfk_status_id` FOREIGN KEY (`status_id`) REFERENCES `ticket_statuses` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `user_reports_ibfk_target_id` FOREIGN KEY (`target_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
