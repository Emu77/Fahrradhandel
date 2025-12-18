-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Erstellungszeit: 18. Dez 2025 um 10:16
-- Server-Version: 10.4.32-MariaDB
-- PHP-Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Datenbank: `fahrradladen`
--
CREATE DATABASE IF NOT EXISTS `fahrradladen` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `fahrradladen`;

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `bauteil`
--

CREATE TABLE `bauteil` (
  `BauteilID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Einkaufspreis` decimal(8,2) NOT NULL,
  `Kommentar` text DEFAULT NULL,
  `Lagerbestand` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `bauteil`
--

INSERT INTO `bauteil` (`BauteilID`, `Name`, `Einkaufspreis`, `Kommentar`, `Lagerbestand`) VALUES
(1, 'Rahmen Aluminium', 180.00, '28 Zoll, silber', 15),
(2, 'Lenker Sport', 35.00, 'Ergonomisch', 30),
(3, 'Sattel Komfort', 25.00, 'Gepolstert', 40),
(4, 'Pedale Standard', 15.00, 'Rutschfest', 50),
(5, 'Schaltung 21-Gang', 95.00, 'Shimano', 20),
(6, 'Bremse Scheibenbremse', 70.00, 'Vorne + hinten', 25);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `fahrrad`
--

CREATE TABLE `fahrrad` (
  `FahrradID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Verkaufspreis` decimal(8,2) NOT NULL,
  `Kommentar` text DEFAULT NULL,
  `Lagerbestand` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `fahrrad`
--

INSERT INTO `fahrrad` (`FahrradID`, `Name`, `Verkaufspreis`, `Kommentar`, `Lagerbestand`) VALUES
(1, 'Citybike Comfort', 699.00, 'Für Alltag und Stadt', 5),
(2, 'Mountainbike Pro', 1099.00, 'Geländetauglich', 3),
(3, 'Trekkingbike Tour', 899.00, 'Lange Strecken', 4);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `fahrrad_bauteil`
--

CREATE TABLE `fahrrad_bauteil` (
  `FahrradID` int(11) NOT NULL,
  `BauteilID` int(11) NOT NULL,
  `Menge` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `fahrrad_bauteil`
--

INSERT INTO `fahrrad_bauteil` (`FahrradID`, `BauteilID`, `Menge`) VALUES
(1, 1, 1),
(1, 2, 1),
(1, 3, 1),
(1, 4, 2),
(1, 6, 2),
(2, 1, 1),
(2, 2, 1),
(2, 3, 1),
(2, 4, 2),
(2, 5, 1),
(2, 6, 2),
(3, 1, 1),
(3, 2, 1),
(3, 3, 1),
(3, 4, 2),
(3, 5, 1),
(3, 6, 2);

--
-- Indizes der exportierten Tabellen
--

--
-- Indizes für die Tabelle `bauteil`
--
ALTER TABLE `bauteil`
  ADD PRIMARY KEY (`BauteilID`);

--
-- Indizes für die Tabelle `fahrrad`
--
ALTER TABLE `fahrrad`
  ADD PRIMARY KEY (`FahrradID`);

--
-- Indizes für die Tabelle `fahrrad_bauteil`
--
ALTER TABLE `fahrrad_bauteil`
  ADD PRIMARY KEY (`FahrradID`,`BauteilID`),
  ADD KEY `BauteilID` (`BauteilID`);

--
-- AUTO_INCREMENT für exportierte Tabellen
--

--
-- AUTO_INCREMENT für Tabelle `bauteil`
--
ALTER TABLE `bauteil`
  MODIFY `BauteilID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT für Tabelle `fahrrad`
--
ALTER TABLE `fahrrad`
  MODIFY `FahrradID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints der exportierten Tabellen
--

--
-- Constraints der Tabelle `fahrrad_bauteil`
--
ALTER TABLE `fahrrad_bauteil`
  ADD CONSTRAINT `fahrrad_bauteil_ibfk_1` FOREIGN KEY (`FahrradID`) REFERENCES `fahrrad` (`FahrradID`),
  ADD CONSTRAINT `fahrrad_bauteil_ibfk_2` FOREIGN KEY (`BauteilID`) REFERENCES `bauteil` (`BauteilID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
