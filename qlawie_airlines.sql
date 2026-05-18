-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Gegenereerd op: 18 mei 2026 om 14:28
-- Serverversie: 8.0.46
-- PHP-versie: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `qlawie_airlines`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `Accomodatie`
--

CREATE TABLE `Accomodatie` (
  `AccommodatieId` int DEFAULT NULL,
  `Name` varchar(100) NOT NULL,
  `Type` varchar(50) NOT NULL,
  `Location` varchar(100) NOT NULL,
  `PricePerNight` decimal(10,2) NOT NULL,
  `AvailableRooms` int NOT NULL,
  `Rating` decimal(2,1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `Booking`
--

CREATE TABLE `Booking` (
  `BookingId` int NOT NULL,
  `UserId` int NOT NULL,
  `ReisId` int NOT NULL,
  `AccomodatieId` int NOT NULL,
  `BookingDate` datetime NOT NULL,
  `TotalPrice` decimal(10,2) NOT NULL,
  `Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `Reis`
--

CREATE TABLE `Reis` (
  `ReisId` int NOT NULL,
  `Departure` varchar(100) NOT NULL,
  `Destination` varchar(100) NOT NULL,
  `DepartureDate` date NOT NULL,
  `DepartureTime` time NOT NULL,
  `Price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `User`
--

CREATE TABLE `User` (
  `UserId` int NOT NULL,
  `Username` varchar(250) NOT NULL,
  `Paswoord` varchar(250) NOT NULL,
  `Role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `Booking`
--
ALTER TABLE `Booking`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indexen voor tabel `Reis`
--
ALTER TABLE `Reis`
  ADD PRIMARY KEY (`ReisId`);

--
-- Indexen voor tabel `User`
--
ALTER TABLE `User`
  ADD PRIMARY KEY (`UserId`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `Booking`
--
ALTER TABLE `Booking`
  MODIFY `BookingId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `Reis`
--
ALTER TABLE `Reis`
  MODIFY `ReisId` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `User`
--
ALTER TABLE `User`
  MODIFY `UserId` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
