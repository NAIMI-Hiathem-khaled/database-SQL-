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
-- Base de données : `revision`
--

-- --------------------------------------------------------

--
-- Structure de la table `num`
--

CREATE TABLE `num` (
  `id_prod` int(11) NOT NULL,
  `name_prod` varchar(10) DEFAULT NULL,
  `wight` decimal(4,0) DEFAULT NULL,
  `class` int(11) DEFAULT NULL
) ;

--
-- Déchargement des données de la table `num`
--

INSERT INTO `num` (`id_prod`, `name_prod`, `wight`, `class`) VALUES
(1, 'wight', 50, 20230530),
(2, 'wight', 50, 20230530),
(3, 'wight', 50, 20230530),
(4, 'potato', 45, NULL),
(5, NULL, 44, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `sall`
--

CREATE TABLE `sall` (
  `nsall` varchar(7) NOT NULL,
  `nb_post` int(11) DEFAULT NULL,
  `nbpost` int(11) DEFAULT NULL,
  `indIP` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `segment`
--

CREATE TABLE `segment` (
  `ind_tp` varchar(10) NOT NULL,
  `nom_segment` varchar(10) DEFAULT NULL,
  `etage` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `worker`
--

CREATE TABLE `worker` (
  `class` int(11) NOT NULL,
  `id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `worker`
--

INSERT INTO `worker` (`class`, `id`) VALUES
(1, NULL),
(2, NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `num`
--
ALTER TABLE `num`
  ADD PRIMARY KEY (`id_prod`);

--
-- Index pour la table `sall`
--
ALTER TABLE `sall`
  ADD PRIMARY KEY (`nsall`);

--
-- Index pour la table `segment`
--
ALTER TABLE `segment`
  ADD PRIMARY KEY (`ind_tp`);

--
-- Index pour la table `worker`
--
ALTER TABLE `worker`
  ADD PRIMARY KEY (`class`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
