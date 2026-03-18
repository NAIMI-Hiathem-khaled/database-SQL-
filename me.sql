-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 18 mars 2026 à 20:42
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
-- Base de données : `me`
--

-- --------------------------------------------------------

--
-- Structure de la table `coustomer`
--

CREATE TABLE `coustomer` (
  `coustomer_id` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `coustomer`
--

INSERT INTO `coustomer` (`coustomer_id`, `first_name`, `last_name`) VALUES
(1, 'haithem', 'Naimi'),
(2, 'Moha', 'mokh '),
(3, 'moman ', 'Naimi'),
(4, 'ali', 'Naimi');

-- --------------------------------------------------------

--
-- Structure de la table `employees`
--

CREATE TABLE `employees` (
  `employees_id` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL,
  `hourly_pay` decimal(3,0) DEFAULT NULL,
  `job` varchar(10) DEFAULT NULL,
  `hire_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `employees`
--

INSERT INTO `employees` (`employees_id`, `first_name`, `last_name`, `hourly_pay`, `job`, `hire_date`) VALUES
(1, 'haithem', 'Naimi', 26, ' manager ', '2023-05-02'),
(2, 'ali', 'Naimi', 16, 'cashier ', '2023-05-03'),
(3, 'moman', 'Naimi', 13, 'cook ', '2023-05-03'),
(4, 'Moha', 'mokhtari', 16, 'ass. manaj', '2023-05-04'),
(5, 'ALIx', 'star', 18, 'jinitor ', '2023-05-05'),
(6, 'sandy ', 'faljkon ', 10, 'jinitor ', '2023-05-06');

-- --------------------------------------------------------

--
-- Structure de la table `trnsactions`
--

CREATE TABLE `trnsactions` (
  `transaction_id` int(11) NOT NULL,
  `amount` decimal(4,0) DEFAULT NULL,
  `coustomer_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `trnsactions`
--

INSERT INTO `trnsactions` (`transaction_id`, `amount`, `coustomer_id`) VALUES
(5, 5, 3),
(6, 3, 2),
(7, 4, 3),
(8, 5, 1);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `coustomer`
--
ALTER TABLE `coustomer`
  ADD PRIMARY KEY (`coustomer_id`);

--
-- Index pour la table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employees_id`);

--
-- Index pour la table `trnsactions`
--
ALTER TABLE `trnsactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `foreign_key` (`coustomer_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `employees`
--
ALTER TABLE `employees`
  MODIFY `employees_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `trnsactions`
--
ALTER TABLE `trnsactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `trnsactions`
--
ALTER TABLE `trnsactions`
  ADD CONSTRAINT `trnsactions_ibfk_1` FOREIGN KEY (`coustomer_id`) REFERENCES `coustomer` (`coustomer_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
