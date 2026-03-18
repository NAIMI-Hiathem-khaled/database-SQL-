-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 18 mars 2026 à 20:44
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
-- Base de données : `tp_3`
--

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `num_cli` int(11) NOT NULL,
  `nomm_cli` varchar(10) DEFAULT NULL,
  `adr_cli` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`num_cli`, `nomm_cli`, `adr_cli`) VALUES
(1, 'Mohamed Al', '123 Rue Pr'),
(2, 'Fatima Zah', '456 Avenue'),
(3, 'Ahmed Hass', '789 Boulev'),
(4, 'Amina Belk', '101 Rue de'),
(5, 'Karim El M', '202 Avenue');

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `Num_Com` int(11) NOT NULL,
  `num_cli` int(11) DEFAULT NULL,
  `dat` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`Num_Com`, `num_cli`, `dat`) VALUES
(1001, 1, '2023-01-15'),
(1002, 2, '2023-02-20'),
(1003, 3, '2023-03-10'),
(1004, 1, '2023-04-05'),
(1005, 4, '2023-05-12'),
(1006, 5, '2023-06-18'),
(1007, 2, '2023-07-22');

-- --------------------------------------------------------

--
-- Structure de la table `detail_1`
--

CREATE TABLE `detail_1` (
  `num_com` int(11) NOT NULL,
  `num_prod` int(11) NOT NULL,
  `qte` decimal(10,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `detail_1`
--

INSERT INTO `detail_1` (`num_com`, `num_prod`, `qte`) VALUES
(1001, 101, 1),
(1001, 104, 2),
(1002, 102, 1),
(1002, 105, 3),
(1003, 103, 1),
(1003, 106, 1),
(1003, 107, 1),
(1004, 101, 1),
(1004, 107, 2),
(1005, 104, 5),
(1006, 102, 2),
(1006, 105, 1),
(1007, 103, 2),
(1007, 106, 2);

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `num_prod` int(11) NOT NULL,
  `des_pord` varchar(10) DEFAULT NULL,
  `prix` decimal(4,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`num_prod`, `des_pord`, `prix`) VALUES
(101, 'Ordinateur', 90),
(102, 'Smartphone', 46),
(103, 'Imprimante', 12),
(104, 'Casque Blu', 600),
(105, 'Souris San', 200),
(106, 'Clavier Mé', 450),
(107, 'Écran 24\" ', 14);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`num_cli`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`Num_Com`),
  ADD KEY `forging_key_co` (`num_cli`);

--
-- Index pour la table `detail_1`
--
ALTER TABLE `detail_1`
  ADD PRIMARY KEY (`num_com`,`num_prod`),
  ADD KEY `num_prod` (`num_prod`);

--
-- Index pour la table `produit`
--
ALTER TABLE `produit`
  ADD PRIMARY KEY (`num_prod`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `forging_key_co` FOREIGN KEY (`num_cli`) REFERENCES `client` (`num_cli`);

--
-- Contraintes pour la table `detail_1`
--
ALTER TABLE `detail_1`
  ADD CONSTRAINT `detail_1_ibfk_1` FOREIGN KEY (`num_com`) REFERENCES `commande` (`Num_Com`),
  ADD CONSTRAINT `detail_1_ibfk_2` FOREIGN KEY (`num_prod`) REFERENCES `produit` (`num_prod`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
