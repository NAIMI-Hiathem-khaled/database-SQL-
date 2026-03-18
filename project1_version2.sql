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
-- Base de données : `project1_version2`
--

-- --------------------------------------------------------

--
-- Structure de la table `consulte`
--

CREATE TABLE `consulte` (
  `id_d` int(11) NOT NULL,
  `id_p` int(11) NOT NULL,
  `tim` time NOT NULL,
  `dat` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `consulte`
--

INSERT INTO `consulte` (`id_d`, `id_p`, `tim`, `dat`) VALUES
(1, 1, '09:00:00', '2025-05-31'),
(1, 12, '10:00:00', '2025-05-31'),
(1, 13, '11:00:00', '2025-05-28'),
(1, 14, '10:00:00', '2025-05-28'),
(1, 16, '11:00:00', '2025-05-31'),
(1, 18, '11:00:00', '2025-05-30'),
(1, 19, '09:00:00', '2025-05-30'),
(1, 20, '09:00:00', '2025-05-29'),
(1, 26, '00:00:00', '2025-05-30'),
(1, 28, '09:00:00', '2026-01-31'),
(2, 2, '10:00:00', '2025-05-30'),
(2, 6, '11:00:00', '2025-05-23'),
(2, 7, '11:00:00', '2025-05-24'),
(2, 8, '10:00:00', '2025-05-24'),
(2, 10, '10:00:00', '2025-05-28'),
(2, 11, '10:00:00', '2025-05-29'),
(2, 21, '11:00:00', '2025-05-31'),
(3, 3, '11:00:00', '2025-05-24'),
(3, 17, '10:00:00', '2025-05-24'),
(3, 25, '11:00:00', '2025-05-31');

-- --------------------------------------------------------

--
-- Structure de la table `doctor`
--

CREATE TABLE `doctor` (
  `id_d` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `doctor`
--

INSERT INTO `doctor` (`id_d`, `first_name`, `last_name`) VALUES
(1, 'Sandra', 'Cremers'),
(2, 'David', 'Chang'),
(3, 'Emily', 'Chew');

-- --------------------------------------------------------

--
-- Structure de la table `patient`
--

CREATE TABLE `patient` (
  `id_p` int(11) NOT NULL,
  `first_name` varchar(10) DEFAULT NULL,
  `last_name` varchar(10) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `patient`
--

INSERT INTO `patient` (`id_p`, `first_name`, `last_name`, `age`, `gender`) VALUES
(1, 'zzz', 'zzzz', 0, 'femal'),
(2, 'eeee', 'eee', 0, 'mal'),
(3, 'NAIMI', 'Haithe', 0, 'mal'),
(6, 'NAIMI', 'llllll', 0, 'femal'),
(7, 'NAIMI', 'ttt', 0, 'mal'),
(8, 'sss', 'ssss', 0, 'mal'),
(10, 'NAIMI', 'kk', 0, 'femal'),
(11, 'pp', 'ss', 22, 'mal'),
(12, 'YYYY', 'YYYY', 22, 'mal'),
(13, 'ggg', 'gggg', 22, 'mal'),
(14, 'NAIMI', 's', 22, 'mal'),
(16, 'Npp', 'spp', 22, 'mal'),
(17, 'kk', 'ss', 11, 'femal'),
(18, 'xx', 'dd', 22, 'mal'),
(19, 'NAIMI', 'kh', 33, 'mal'),
(20, 'vv', 'cc', 22, 'mal'),
(21, 'haithem', 'Naimi', 13, 'mal'),
(25, 'PROF', 'PROF', 26, 'mal'),
(26, 'NAIMI', 'Haithe', 22, 'mal'),
(28, 'NAIMI', 's', 14, 'mal');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `consulte`
--
ALTER TABLE `consulte`
  ADD PRIMARY KEY (`id_d`,`id_p`,`dat`,`tim`),
  ADD UNIQUE KEY `dat` (`dat`,`tim`,`id_d`),
  ADD KEY `id_p` (`id_p`);

--
-- Index pour la table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`id_d`);

--
-- Index pour la table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`id_p`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `patient`
--
ALTER TABLE `patient`
  MODIFY `id_p` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `consulte`
--
ALTER TABLE `consulte`
  ADD CONSTRAINT `consulte_ibfk_1` FOREIGN KEY (`id_d`) REFERENCES `doctor` (`id_d`),
  ADD CONSTRAINT `consulte_ibfk_2` FOREIGN KEY (`id_p`) REFERENCES `patient` (`id_p`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
