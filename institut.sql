-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 18 mars 2026 à 20:41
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
-- Base de données : `institut`
--

-- --------------------------------------------------------

--
-- Structure de la table `cliet`
--

CREATE TABLE `cliet` (
  `num_cli` int(11) NOT NULL,
  `nom_cli` int(11) DEFAULT NULL,
  `adr_cli` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `etudiant`
--

CREATE TABLE `etudiant` (
  `NumIns` int(11) DEFAULT NULL,
  `NomEtud` varchar(25) DEFAULT NULL,
  `PrenomEtud` varchar(25) DEFAULT NULL,
  `DateNais` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `magasin`
--

CREATE TABLE `magasin` (
  `NumMag` decimal(6,0) NOT NULL,
  `Adresse` decimal(30,0) DEFAULT NULL,
  `Surface` decimal(7,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `module`
--

CREATE TABLE `module` (
  `code_mod` varchar(5) DEFAULT NULL,
  `Intitulé_Mod` varchar(30) DEFAULT NULL,
  `coeff` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `Numprod` int(11) DEFAULT NULL,
  `Desprod` varchar(15) DEFAULT NULL,
  `couleur` char(1) DEFAULT NULL,
  `poit` decimal(2,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit_2`
--

CREATE TABLE `produit_2` (
  `Numprod` int(11) NOT NULL,
  `Desprod` varchar(15) DEFAULT NULL,
  `ouleur` char(1) DEFAULT NULL,
  `poids` decimal(4,0) DEFAULT NULL,
  `Qte_stk` decimal(7,0) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Structure de la table `produit_4`
--

CREATE TABLE `produit_4` (
  `Numprod` int(11) NOT NULL,
  `Desprod` varchar(15) DEFAULT NULL,
  `Couleur` char(1) DEFAULT NULL,
  `Poids` decimal(8,0) DEFAULT NULL,
  `Qte_stk` decimal(7,0) DEFAULT NULL,
  `Qte_seuil` decimal(7,0) DEFAULT NULL,
  `prixx` varchar(4) DEFAULT NULL,
  `CodMag` decimal(6,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `produit_4`
--

INSERT INTO `produit_4` (`Numprod`, `Desprod`, `Couleur`, `Poids`, `Qte_stk`, `Qte_seuil`, `prixx`, `CodMag`) VALUES
(44, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `produit_p`
--

CREATE TABLE `produit_p` (
  `num_prod` varchar(8) NOT NULL,
  `des_pord` int(11) DEFAULT NULL,
  `prix` decimal(4,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `cliet`
--
ALTER TABLE `cliet`
  ADD PRIMARY KEY (`num_cli`);

--
-- Index pour la table `magasin`
--
ALTER TABLE `magasin`
  ADD PRIMARY KEY (`NumMag`);

--
-- Index pour la table `produit_2`
--
ALTER TABLE `produit_2`
  ADD PRIMARY KEY (`Numprod`);

--
-- Index pour la table `produit_4`
--
ALTER TABLE `produit_4`
  ADD PRIMARY KEY (`Numprod`),
  ADD KEY `FK_prodoui` (`CodMag`);

--
-- Index pour la table `produit_p`
--
ALTER TABLE `produit_p`
  ADD PRIMARY KEY (`num_prod`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `produit_4`
--
ALTER TABLE `produit_4`
  ADD CONSTRAINT `FK_prodoui` FOREIGN KEY (`CodMag`) REFERENCES `magasin` (`NumMag`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
