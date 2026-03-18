-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 18 mars 2026 à 20:38
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `broject1`
--

-- --------------------------------------------------------

--
-- Structure de la table `doctor1`
--

CREATE TABLE `doctor1` (
  `id_malade` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL,
  `the_date` date DEFAULT NULL,
  `the_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `doctor1`
--

INSERT INTO `doctor1` (`id_malade`, `first_name`, `last_name`, `the_date`, `the_time`) VALUES
(14, 'NAIMI', 'Haithe', '2025-03-30', '09:00:00'),
(16, 'NAIMI', 'Haithe', '2025-04-19', '09:00:00'),
(17, 'NAIMI', 'kh', '2025-04-30', '09:00:00'),
(20, 'uuuuuuuuuu', 'Haithe', '2025-05-13', '09:00:00'),
(26, 'NAIMI', 'Haithe', '2025-05-15', '09:00:00'),
(31, 'sssss', 'ssss', '2025-05-07', '09:00:00'),
(35, 'NAIMI', 'kh', '2025-05-22', '10:00:00');

-- --------------------------------------------------------

--
-- Structure de la table `doctor2`
--

CREATE TABLE `doctor2` (
  `id_malade` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL,
  `the_date` date DEFAULT NULL,
  `the_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `doctor2`
--

INSERT INTO `doctor2` (`id_malade`, `first_name`, `last_name`, `the_date`, `the_time`) VALUES
(1, 'haith', 'naimi', '2023-06-03', '09:40:34'),
(2, 'ma', 'kh', '2023-04-30', '09:30:20'),
(3, 'NAIMI', 'said', '2025-04-24', '10:00:00'),
(4, 'NAIMI', 'Haithe', '2025-04-15', '11:00:00'),
(6, 'ddd', 'ddd', '2025-05-13', '10:00:00'),
(7, 'NAIMI', 'Haithe', '2025-05-16', '09:00:00'),
(8, 'NAIMI', 'Ha', '2025-05-21', '00:00:00'),
(9, 'moha', 'na', '2025-05-17', '11:00:00'),
(10, 'NAIMI', 'fff', '2025-05-22', '11:00:00'),
(11, 'ALI', 'NAimi', '2025-05-28', '11:00:00'),
(12, 'dd', 'dd', '2025-05-30', '10:00:00'),
(13, 'dd', 'dd', '2025-05-15', '09:00:00');

-- --------------------------------------------------------

--
-- Structure de la table `doctor3`
--

CREATE TABLE `doctor3` (
  `id_malade` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL,
  `the_date` date DEFAULT NULL,
  `the_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `doctor3`
--

INSERT INTO `doctor3` (`id_malade`, `first_name`, `last_name`, `the_date`, `the_time`) VALUES
(24, 'ma', 'kh', '2025-03-31', '09:00:00'),
(25, 'hhhhh', 'hhhhh', '2025-05-21', '10:00:00'),
(26, 'ooo', 'ooo', '2025-05-22', '10:00:00');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `doctor1`
--
ALTER TABLE `doctor1`
  ADD PRIMARY KEY (`id_malade`),
  ADD UNIQUE KEY `the_date` (`the_date`),
  ADD UNIQUE KEY `unique_solt` (`the_date`,`the_time`);

--
-- Index pour la table `doctor2`
--
ALTER TABLE `doctor2`
  ADD PRIMARY KEY (`id_malade`),
  ADD UNIQUE KEY `the_date` (`the_date`),
  ADD UNIQUE KEY `unique_solt` (`the_date`,`the_time`);

--
-- Index pour la table `doctor3`
--
ALTER TABLE `doctor3`
  ADD PRIMARY KEY (`id_malade`),
  ADD UNIQUE KEY `unique_solt` (`the_date`,`the_time`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `doctor1`
--
ALTER TABLE `doctor1`
  MODIFY `id_malade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `doctor2`
--
ALTER TABLE `doctor2`
  MODIFY `id_malade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `doctor3`
--
ALTER TABLE `doctor3`
  MODIFY `id_malade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
