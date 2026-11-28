-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2026 at 12:36 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `book_review_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `book_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `category` varchar(100) NOT NULL,
  `publication_year` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`book_id`, `title`, `author`, `description`, `category`, `publication_year`, `image_path`) VALUES
(1, 'The Hobbit', 'J.R.R Tolkein', 'A hobbit named Bilbo Baggins goes on an unexpected adventure.', 'Fantasy', 1937, 'images/hobbit.jpg'),
(2, 'Alice\'s Adventures in Wonderland', 'Lewis Carroll', 'Alice follows a white rabbit into a strange underground world. Her encounters with talking animals, puzzling rules and an unpredictable queen turn an ordinary afternoon into an extraordinary adventure.', 'Fantasy', 1865, 'images/alice-wonderland.jpg'),
(3, 'The Wonderful Wizard of Oz', 'L. Frank Baum', 'Carried away from Kansas by a cyclone, Dorothy sets out through Oz to find a way home. A scarecrow, a tin woodman and a lion join her journey to meet the mysterious wizard.', 'Fantasy', 1900, 'images/wizard-of-oz.jpg'),
(4, 'The Adventures of Sherlock Holmes', 'Arthur Conan Doyle', 'Dr Watson recounts twelve investigations led by Sherlock Holmes. From unusual visitors to carefully concealed crimes, the detective uses close observation and reasoning to uncover what others overlook.', 'Mystery', 1892, 'images/sherlock-holmes.jpg'),
(5, 'The Hound of the Baskervilles', 'Arthur Conan Doyle', 'A death on Dartmoor raises fears of a terrifying family curse. Holmes and Watson investigate the threats surrounding the Baskerville heir and search for a human explanation behind a seemingly supernatural danger.', 'Mystery', 1902, 'images/hound-baskervilles.jpg'),
(6, 'The Moonstone', 'Wilkie Collins', 'A valuable diamond disappears after arriving at an English country house. Accounts from several people reveal conflicting clues, hidden motives and the consequences of the jewel\'s troubled history.', 'Mystery', 1868, 'images/moonstone.jpg'),
(7, 'The War of the Worlds', 'H. G. Wells', 'An invasion from Mars overturns everyday life in England. An unnamed narrator struggles to survive as unfamiliar machines and weapons expose how vulnerable human society can be.', 'Science fiction', 1898, 'images/war-of-worlds.jpg'),
(8, 'The Time Machine', 'H. G. Wells', 'An inventor travels far into the future and discovers a world unlike his own. His encounter with the Eloi and Morlocks becomes an unsettling exploration of humanity, change and social divisions.', 'Science fiction', 1895, 'images/time-machine.jpg'),
(9, 'Journey to the Centre of the Earth', 'Jules Verne', 'A decoded message leads a professor, his nephew and their guide into an Icelandic volcano. Their expedition reveals vast underground spaces and unexpected dangers beneath the Earth\'s surface.', 'Science fiction', 1864, 'images/journey-centre-earth.jpg'),
(10, 'Pride and Prejudice', 'Jane Austen', 'Elizabeth Bennet and Mr Darcy misjudge each other amid family expectations and pressure to marry. As their understanding changes, both must reconsider the assumptions that shape their choices.', 'Romance', 1813, 'images/pride-prejudice.jpg'),
(11, 'Jane Eyre', 'Charlotte Brontë', 'After a difficult childhood, Jane becomes a governess at Thornfield Hall. Her growing attachment to Mr Rochester tests her independence when the house\'s secrets challenge the future she imagines.', 'Romance', 1847, 'images/jane-eyre.jpg'),
(12, 'Sense and Sensibility', 'Jane Austen', 'The Dashwood sisters face reduced circumstances and uncertain romantic prospects. Elinor\'s restraint and Marianne\'s openness lead them through disappointment as they learn to balance feeling with judgment.', 'Romance', 1811, 'images/sense-sensibility.jpg'),
(13, 'Treasure Island', 'Robert Louis Stevenson', 'A map draws young Jim Hawkins into a voyage in search of buried treasure. Mutiny and shifting loyalties force him to navigate the dangers posed by Long John Silver and his fellow pirates.', 'Adventure', 1883, 'images/treasure-island.jpg'),
(14, 'The Call of the Wild', 'Jack London', 'Taken from his comfortable home, Buck is sold as a sled dog in the North. Harsh conditions and new loyalties draw him toward the wilderness and a life beyond domestication.', 'Adventure', 1903, 'images/call-of-wild.jpg'),
(15, 'Around the World in Eighty Days', 'Jules Verne', 'Phileas Fogg and his companion Passepartout attempt to circle the globe within eighty days. Their wager becomes a race through delays, misunderstandings and unexpected encounters across continents.', 'Adventure', 1873, 'images/around-world-eighty-days.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `favourites`
--

CREATE TABLE `favourites` (
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `review_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(1, 'zin test', 'zin.test@example.com', '$2y$12$YHaX/GNtzqMZHIDQE88uROycyWwER.Q1nJcFEpOJ.VqYBKtvDH/y6', '2026-11-06 10:57:38'),
(2, 'zink', 'zink.test@example.com', '$2y$12$UVNyre3mvYAJLSVSXNgU5edFoljLkQdssBO9O2ZZgeCZbMvfy6..S', '2026-11-07 05:21:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_id`);

--
-- Indexes for table `favourites`
--
ALTER TABLE `favourites`
  ADD PRIMARY KEY (`user_id`,`book_id`),
  ADD KEY `book_id` (`book_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `unique_user_book` (`user_id`,`book_id`),
  ADD KEY `reviews_book_fk` (`book_id`);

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
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favourites`
--
ALTER TABLE `favourites`
  ADD CONSTRAINT `favourites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favourites_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_book_fk` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
