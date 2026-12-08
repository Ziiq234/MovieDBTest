-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 08, 2026 at 12:10 PM
-- Server version: 9.6.0
-- PHP Version: 8.5.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `moviedb`
--

-- --------------------------------------------------------

--
-- Table structure for table `age_ratings`
--

CREATE TABLE `age_ratings` (
  `AgeRatingID` int NOT NULL,
  `Name` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `age_ratings`
--

INSERT INTO `age_ratings` (`AgeRatingID`, `Name`) VALUES
(3, '12+'),
(4, '15+'),
(5, '18+'),
(2, 'PG'),
(1, 'U');

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

CREATE TABLE `genres` (
  `GenreID` int NOT NULL,
  `Name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`GenreID`, `Name`) VALUES
(1, 'Action'),
(2, 'Comedy'),
(3, 'Drama'),
(4, 'Horror'),
(5, 'Sci-Fi');

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `MovieID` int NOT NULL,
  `Title` varchar(100) NOT NULL,
  `GenreID` int NOT NULL,
  `AgeRatingID` int NOT NULL,
  `OscarWinner` tinyint(1) NOT NULL DEFAULT '0',
  `EndCreditsScene` tinyint NOT NULL DEFAULT '0',
  `DurationMins` int NOT NULL DEFAULT '0',
  `UserRating` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`MovieID`, `Title`, `GenreID`, `AgeRatingID`, `OscarWinner`, `EndCreditsScene`, `DurationMins`, `UserRating`) VALUES
(7, 'Gladiator', 1, 4, 1, 0, 155, 9),
(8, 'Die Hard', 1, 4, 0, 0, 132, 8),
(9, 'Top Gun: Maverick', 1, 3, 1, 0, 131, 9),
(10, 'Mission: Impossible - Fallout', 1, 3, 0, 0, 147, 8),
(11, 'Black Panther', 1, 3, 1, 1, 134, 7),
(12, 'Avengers: Endgame', 1, 3, 0, 0, 181, 8),
(13, 'Skyfall', 1, 3, 1, 0, 143, 8),
(14, 'Casino Royale', 1, 3, 0, 0, 144, 8),
(15, 'Raiders of the Lost Ark', 1, 2, 1, 0, 115, 9),
(16, 'Terminator 2: Judgment Day', 1, 4, 1, 0, 137, 9),
(17, 'Spider-Man: Into the Spider-Verse', 1, 2, 1, 1, 117, 9),
(18, 'Kill Bill: Vol. 1', 1, 5, 0, 0, 111, 8),
(19, 'Logan', 1, 4, 0, 0, 137, 8),
(20, 'Captain America: The Winter Soldier', 1, 3, 0, 1, 136, 8),
(21, 'Thor: Ragnarok', 1, 3, 0, 1, 130, 8),
(22, 'Spider-Man: No Way Home', 1, 3, 0, 1, 148, 8),
(23, 'Shrek', 2, 1, 1, 0, 90, 8),
(24, 'Finding Nemo', 2, 1, 1, 1, 100, 8),
(25, 'Up', 2, 1, 1, 0, 96, 9),
(26, 'Inside Out', 2, 1, 1, 1, 95, 8),
(27, 'Zootropolis', 2, 2, 1, 0, 108, 8),
(28, 'The Grand Budapest Hotel', 2, 4, 1, 0, 99, 8),
(29, 'Shaun of the Dead', 2, 4, 0, 0, 99, 8),
(30, 'Superbad', 2, 4, 0, 0, 113, 7),
(31, 'Ferris Bueller\'s Day Off', 2, 4, 0, 1, 103, 8),
(32, 'Groundhog Day', 2, 2, 0, 0, 101, 8),
(33, 'Mrs. Doubtfire', 2, 3, 1, 0, 125, 7),
(34, 'Home Alone', 2, 2, 0, 0, 103, 8),
(35, 'The Hangover', 2, 4, 0, 1, 100, 7),
(36, 'Elf', 2, 2, 0, 0, 97, 7),
(37, 'Ratatouille', 2, 1, 1, 0, 111, 8),
(38, 'Monsters, Inc.', 2, 1, 1, 1, 92, 8),
(39, 'The Godfather', 3, 4, 1, 0, 175, 10),
(40, 'The Godfather Part II', 3, 4, 1, 0, 202, 9),
(41, 'Schindler\'s List', 3, 4, 1, 0, 195, 10),
(42, 'Pulp Fiction', 3, 5, 1, 0, 154, 9),
(43, 'Fight Club', 3, 5, 0, 0, 139, 9),
(44, 'Goodfellas', 3, 5, 1, 0, 146, 9),
(45, 'The Green Mile', 3, 5, 0, 0, 189, 9),
(46, 'Saving Private Ryan', 3, 4, 1, 0, 169, 9),
(47, 'Whiplash', 3, 4, 1, 0, 106, 9),
(48, 'La La Land', 3, 3, 1, 0, 128, 8),
(49, 'Oppenheimer', 3, 4, 1, 0, 180, 9),
(50, 'The Social Network', 3, 3, 1, 0, 120, 8),
(51, '12 Years a Slave', 3, 4, 1, 0, 134, 8),
(52, 'Good Will Hunting', 3, 4, 1, 0, 126, 8),
(53, 'Rocky', 3, 2, 1, 0, 120, 8),
(54, 'The Truman Show', 3, 2, 0, 0, 103, 8),
(55, 'The Shining', 4, 4, 0, 0, 144, 9),
(56, 'Halloween', 4, 5, 0, 0, 91, 7),
(57, 'The Silence of the Lambs', 4, 5, 1, 0, 118, 9),
(58, 'Jaws', 4, 3, 1, 0, 124, 9),
(59, 'Psycho', 4, 4, 0, 0, 109, 9),
(60, 'A Nightmare on Elm Street', 4, 5, 0, 0, 91, 7),
(61, 'The Conjuring', 4, 4, 0, 0, 112, 7),
(62, 'Hereditary', 4, 4, 0, 0, 127, 7),
(63, 'It', 4, 4, 0, 0, 135, 7),
(64, 'Scream', 4, 5, 0, 0, 111, 7),
(65, 'The Babadook', 4, 4, 0, 0, 94, 7),
(66, 'Us', 4, 4, 0, 0, 116, 7),
(67, 'Midsommar', 4, 5, 0, 0, 147, 7),
(68, 'The Sixth Sense', 4, 4, 0, 0, 107, 8),
(69, '28 Days Later', 4, 5, 0, 0, 113, 8),
(70, 'The Ring', 4, 4, 0, 0, 115, 7),
(71, 'Star Wars: A New Hope', 5, 1, 1, 0, 121, 9),
(72, 'The Empire Strikes Back', 5, 1, 1, 0, 124, 10),
(73, 'Back to the Future', 5, 2, 1, 0, 116, 9),
(74, 'Blade Runner 2049', 5, 4, 1, 0, 164, 8),
(75, 'E.T. the Extra-Terrestrial', 5, 1, 1, 0, 115, 8),
(76, 'Jurassic Park', 5, 2, 1, 0, 127, 9),
(77, 'Avatar', 5, 3, 1, 0, 162, 8),
(78, 'The Terminator', 5, 4, 0, 0, 107, 8),
(79, 'Arrival', 5, 3, 1, 0, 116, 8),
(80, 'Gravity', 5, 3, 1, 0, 91, 8),
(81, 'The Martian', 5, 3, 0, 0, 144, 8),
(82, 'Ex Machina', 5, 4, 1, 0, 108, 8),
(83, 'Edge of Tomorrow', 5, 3, 0, 0, 113, 8),
(84, 'Everything Everywhere All at Once', 5, 4, 1, 0, 139, 8),
(85, 'WALL-E', 5, 1, 1, 0, 98, 9),
(86, 'District 9', 5, 4, 0, 0, 112, 8);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `age_ratings`
--
ALTER TABLE `age_ratings`
  ADD PRIMARY KEY (`AgeRatingID`),
  ADD UNIQUE KEY `Name` (`Name`);

--
-- Indexes for table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`GenreID`),
  ADD UNIQUE KEY `Name` (`Name`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`MovieID`),
  ADD KEY `GenreID` (`GenreID`),
  ADD KEY `AgeRatingID` (`AgeRatingID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `age_ratings`
--
ALTER TABLE `age_ratings`
  MODIFY `AgeRatingID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `genres`
--
ALTER TABLE `genres`
  MODIFY `GenreID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `MovieID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `movies`
--
ALTER TABLE `movies`
  ADD CONSTRAINT `movies_ibfk_1` FOREIGN KEY (`GenreID`) REFERENCES `genres` (`GenreID`),
  ADD CONSTRAINT `movies_ibfk_2` FOREIGN KEY (`AgeRatingID`) REFERENCES `age_ratings` (`AgeRatingID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
