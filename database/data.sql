-- phpMyAdmin SQL Dump
-- version 5.2.2deb1+deb13u1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 03:27 PM
-- Server version: 11.8.6-MariaDB-0+deb13u1 from Debian-log
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Qriosity`
--

DELIMITER $$
--
-- Procedures
--
<<<<<<< HEAD
CREATE PROCEDURE `del_ticket` (IN `p_tic_id` INT)   BEGIN
=======
CREATE DEFINER=`Qriosity`@`%` PROCEDURE `del_ticket` (IN `p_tic_id` INT)   BEGIN
>>>>>>> 38a0d1bdd7ab07dd35a8d027f2942a423344d388
    DECLARE v_vis_id INT DEFAULT NULL;

    -- Mémoriser le visiteur avant d'effacer son ticket
    SELECT vis_id INTO v_vis_id
    FROM t_ticket_tic
    WHERE tic_id = p_tic_id;

    DELETE FROM t_commentaire_com
    WHERE tic_id = p_tic_id;

    DELETE FROM t_ticket_tic
    WHERE tic_id = p_tic_id;

    -- Effacer la fiche du visiteur si c'était son dernier ticket
    DELETE FROM t_visiteur_vis
    WHERE vis_id = v_vis_id
      AND NOT EXISTS (
          SELECT 1
          FROM t_ticket_tic
          WHERE vis_id = v_vis_id
      );
END$$

<<<<<<< HEAD
CREATE PROCEDURE `form_commentaire` (IN `p_matricule` CHAR(6), IN `p_mdp` CHAR(15), IN `p_commentaire` VARCHAR(500), IN `p_email` VARCHAR(300), IN `p_prenom` VARCHAR(80), IN `p_nom` VARCHAR(80), IN `p_departement` CHAR(3), IN `pays` VARCHAR(100), OUT `res` INT)   BEGIN
=======
CREATE DEFINER=`Qriosity`@`%` PROCEDURE `form_commentaire` (IN `p_matricule` CHAR(6), IN `p_mdp` CHAR(15), IN `p_commentaire` VARCHAR(500), IN `p_email` VARCHAR(300), IN `p_prenom` VARCHAR(80), IN `p_nom` VARCHAR(80), IN `p_departement` CHAR(3), IN `pays` VARCHAR(100), OUT `res` INT)   BEGIN
>>>>>>> 38a0d1bdd7ab07dd35a8d027f2942a423344d388

    DECLARE v_tk_id INT DEFAULT NULL;
    DECLARE v_date_tk DATETIME DEFAULT NULL;
    DECLARE v_vis_id INT DEFAULT NULL;

    -- Recherche du ticket
    SELECT tic_id, tic_date
    INTO v_tk_id, v_date_tk
    FROM t_ticket_tic
    WHERE tic_vis_matr = p_matricule
      AND tic_mdp = p_mdp;

    -- Vérification du ticket
    IF v_tk_id IS NOT NULL THEN

        -- Vérification de sa validité (3 heures)
        IF NOW() BETWEEN v_date_tk
           AND DATE_ADD(v_date_tk, INTERVAL 3 HOUR) THEN

            -- Vérifier que le ticket n'a pas déjà un commentaire
            IF NOT EXISTS (
                SELECT 1
                FROM t_commentaire_com
                WHERE tic_id = v_tk_id
            ) THEN

                -- Ajouter le commentaire
                INSERT INTO t_commentaire_com
                    (tic_id, com_texte, com_date, com_etat)
                VALUES
                    (v_tk_id, p_commentaire, NOW(), 'A');

                -- Rechercher le visiteur par son email
                SELECT vis_id
                INTO v_vis_id
                FROM t_visiteur_vis
                WHERE vis_email = p_email
                LIMIT 1;

                -- Si le visiteur n'existe pas, l'ajouter
                IF v_vis_id IS NULL THEN

                    INSERT INTO t_visiteur_vis
                        (vis_id, vis_email, vis_nom,vis_prenom,
                         vis_depart, vis_pays)
                    VALUES
                        (NULL, p_email,p_nom, p_prenom,
                         p_departement,pays);

                    SET v_vis_id = LAST_INSERT_ID();

                END IF;

                -- Associer le ticket au visiteur
                UPDATE t_ticket_tic
                SET vis_id = v_vis_id
                WHERE tic_id = v_tk_id;

                SET res = 1;   -- succès

            ELSE
                SET res = -3;  -- ticket déjà commenté
            END IF;

        ELSE
            SET res = -2;      -- délai des 3 heures dépassé
        END IF;

    ELSE
        SET res = -1;          -- matricule/mot de passe erroné(s)
    END IF;

END$$

--
-- Functions
--
<<<<<<< HEAD
CREATE FUNCTION `nb_tick` (`id` INT) RETURNS INT(11)  BEGIN
=======
CREATE DEFINER=`Qriosity`@`%` FUNCTION `nb_tick` (`id` INT) RETURNS INT(11)  BEGIN
>>>>>>> 38a0d1bdd7ab07dd35a8d027f2942a423344d388


SET @NB = -1;

SELECT tic_id INTO @tic_id FROM t_ticket_tic WHERE tic_id=id;

IF @tic_id is null THEN 

SET @NB = -1;
    RETURN @NB;

ELSE


SELECT vis_id INTO @vis_id FROM t_ticket_tic WHERE tic_id=@tic_id;

if @vis_id=null THEN 
      SET @NB = -1;
    RETURN @NB;

ELSE 
   SELECT COUNT(*) INTO @NB FROM t_ticket_tic WHERE vis_id=@vis_id;

   RETURN @NB;



END IF;

END IF;

END$$

<<<<<<< HEAD
CREATE FUNCTION `nom_exp` (`oev` INT) RETURNS TEXT CHARSET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci  BEGIN
=======
CREATE DEFINER=`Qriosity`@`%` FUNCTION `nom_exp` (`oev` INT) RETURNS TEXT CHARSET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci  BEGIN
>>>>>>> 38a0d1bdd7ab07dd35a8d027f2942a423344d388

SELECT GROUP_CONCAT(exp_nom) INTO @res FROM t_exposant_exp JOIN t_association USING (exp_id) JOIN t_oeuvre_oeuv USING (oeuv_id) WHERE oeuv_id=oev;

RETURN @res;

END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `t_actualite_act`
--

CREATE TABLE `t_actualite_act` (
  `act_id` int(11) NOT NULL,
  `cpt_id` int(11) NOT NULL,
  `act_titre` varchar(80) NOT NULL,
  `act_texte` varchar(500) DEFAULT NULL,
  `act_date` datetime NOT NULL,
  `act_etat` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_actualite_act`
--

INSERT INTO `t_actualite_act` (`act_id`, `cpt_id`, `act_titre`, `act_texte`, `act_date`, `act_etat`) VALUES
(1, 3, 'Bienvenue dans Art du son', 'Découvrez notre exposition pédagogique sur le Hip-Hop et le R&B : neuf artistes, des projets individuels et des collaborations.', '2026-09-01 09:00:00', 'A'),
(2, 4, 'Les voix du R&B', 'Le parcours réunit SZA, Brent Faiyaz, Frank Ocean et The Weeknd à travers une sélection de leurs projets.', '2026-09-02 09:00:00', 'A'),
(3, 5, 'Raconter en musique', 'Explorez les récits de Kendrick Lamar, Nas, JAY-Z et 2Pac dans notre sélection patrimoniale.', '2026-09-03 09:00:00', 'A'),
(4, 6, 'Au croisement des univers', 'All The Stars et Watch the Throne illustrent deux collaborations présentes dans le parcours.', '2026-09-16 09:00:00', 'A'),
(5, 7, 'Un catalogue de démonstration', 'Les prix affichés servent uniquement à tester le catalogue pédagogique et ne constituent pas des offres réelles.', '2026-09-05 09:00:00', 'A'),
(6, 3, 'Préparer votre visite', 'Les fiches sont disponibles en français et en anglais. Le ticket permet une session de trois heures.', '2026-09-06 09:00:00', 'A'),
(7, 4, 'Votre avis sur le parcours', 'Le livre d’or accueille les retours associés à un ticket encore valide.', '2026-09-07 09:00:00', 'A'),
(8, 5, 'Informations pratiques', 'Cette exposition est un scénario de projet universitaire. Les artistes ne sont pas annoncés comme participants.', '2026-09-08 09:00:00', 'A'),
(9, 6, 'Brouillon de médiation', 'Texte de travail pour une future présentation thématique.', '2026-09-09 09:00:00', 'A'),
(10, 7, 'Archive éditoriale', 'Annonce archivée pour tester le filtre des actualités.', '2026-09-10 09:00:00', 'A'),
(11, 3, 'Artiste à Venir', 'Venez decouvrir cet artiste tout droit venu de Londre', '2026-10-04 15:14:07', 'A');

-- --------------------------------------------------------

--
-- Table structure for table `t_association`
--

CREATE TABLE `t_association` (
  `exp_id` int(11) NOT NULL,
  `oeuv_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_association`
--

INSERT INTO `t_association` (`exp_id`, `oeuv_id`) VALUES
(1, 1),
(5, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(2, 6),
(3, 7),
(3, 8),
(3, 9),
(4, 10),
(4, 11),
(4, 12),
(5, 13),
(5, 14),
(5, 15),
(7, 15),
(6, 16),
(6, 17),
(6, 18),
(5, 19),
(7, 19),
(7, 20),
(7, 21),
(8, 22),
(8, 23),
(8, 24),
(9, 25),
(9, 26),
(9, 27),
(1, 28),
(2, 28),
(5, 29),
(7, 29),
(1, 30);

-- --------------------------------------------------------

--
-- Table structure for table `t_commentaire_com`
--

CREATE TABLE `t_commentaire_com` (
  `tic_id` int(11) NOT NULL,
  `com_texte` varchar(500) NOT NULL,
  `com_date` date NOT NULL,
  `com_etat` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_commentaire_com`
--

INSERT INTO `t_commentaire_com` (`tic_id`, `com_texte`, `com_date`, `com_etat`) VALUES
(1, 'L\'album 4:44 c\'est le meilleur de toute l\'expo', '2026-11-30', 'A'),
(13, 'Le parcours permet de comparer plusieurs générations du hip-hop.', '2026-09-13', 'A'),
(26, 'La fiche sur Ctrl m’a donné envie de découvrir davantage le R&B.', '2026-09-26', 'A'),
(39, 'L\'album Sonder\'s son m’a donné envie de découvrir davantage le R&B.', '2026-09-11', 'A'),
(52, 'Une présentation chronologique serait un complément intéressant.', '2026-09-24', 'A'),
(65, 'La prochaine fois inviter Sno Aalegra serait mieux.', '2026-09-09', 'A'),
(78, 'J\'ai pas aimé les albums de Kanye West', '2026-09-22', 'A'),
(91, ' J’aimerais découvrir davantage de détails sur la production musicale.', '2026-09-07', 'A'),
(100, 'Le parcours autour de la narration dans le rap est accessible', '2026-10-21', 'A'),
(104, 'Les collaborations sont une bonne porte d’entré pour découvrir les artistes.', '2026-09-20', 'A'),
(117, ' Le parcours permet de comparer plusieurs générations du hip-hop.', '2026-09-05', 'A'),
(130, ' La fiche sur Ctrl m’a donné envie de découvrir davantage le R&B.', '2026-09-18', 'A'),
(143, ' Les liens entre les artistes et les collaborations ', '2026-09-03', 'A'),
(156, ' Une présentation chronologique serait un complément intér', '2026-09-16', 'A'),
(169, 'Je ne savais pas que le RnB était aussi bon', '2026-09-01', 'A'),
(182, 'Je suis surpris par le talent de SZA', '2026-09-14', 'A'),
(195, 'Je me suis régalé', '2026-09-27', 'A'),
(208, 'Les collaborations sont une bonne porte d’entrée pour découvrir les artistes.', '2026-09-12', 'A'),
(221, 'Le parcours permet de comparer plusieurs générations du hip-hop.', '2026-09-25', 'A'),
(234, 'La fiche sur Ctrl m’a donné envie de découvrir davantage .', '2026-09-10', 'A'),
(247, 'Les liens entre les artistes et les collaborations sont', '2026-09-23', 'A'),
(260, 'Kendrick Lamar , j\'ai pas d\'autres motss', '2026-09-08', 'A'),
(273, 'AFTER HOURS c\'est quoi cette album ???? Oh mon Dieu ', '2026-09-21', 'A'),
(286, ' Le parcours autour de la narration dans le rap est accessible.', '2026-09-06', 'A'),
(299, 'Mais pourquoi Franck ne sort plus de chanson?', '2026-09-19', 'A'),
(312, 'L\'album After hours a changé ma vie', '2026-09-04', 'A'),
(325, 'Le parcours permet de comparer plusieurs générations du hip-hop.', '2026-09-17', 'A'),
(338, 'La fiche sur Ctrl m’a donné envie de découvrir davantage le R&B.', '2026-09-02', 'A'),
(351, 'Les liens entre les artistes et les collaborations sont clairs.', '2026-09-15', 'A'),
(364, 'Une présentation chronologique serait un complément intéressant.', '2026-09-28', 'A'),
(377, 'La version anglaise aide à partager la visite.', '2026-09-13', 'A'),
(390, 'Le parcours autour de la narration dans le rap est accessible.', '2026-09-26', 'A'),
(403, 'J’aimerais découvrir davantage de détails sur la production musicale.', '2026-09-11', 'A'),
(416, 'Les collaborations sont une bonne porte d’entrée pour découvrir les artistes.', '2026-09-24', 'A'),
(429, 'Le parcours permet de comparer plusieurs générations du hip-hop.', '2026-09-09', 'A'),
(442, 'La fiche sur Ctrl m’a donné envie de découvrir davantage le R&B.', '2026-09-22', 'A'),
(455, 'Les liens entre les artistes et les collaborations sont clairs.', '2026-09-07', 'A'),
(468, 'Une présentation chronologique serait un complément intéressant.', '2026-09-20', 'A'),
(481, 'La version anglaise aide à partager la visite.', '2026-09-05', 'A'),
(494, 'Le parcours autour de la narration dans le rap est accessible.', '2026-09-18', 'A'),
(507, 'J’aimerais découvrir davantage de détails sur la production musicale.', '2026-09-03', 'A'),
(520, 'Les collaborations sont une bonne porte d’entrée pour découvrir les artistes.', '2026-09-16', 'A'),
(951, 'L\'album After Hours est juste fabuleux', '2026-11-27', 'A'),
(979, 'Aller voir l\'album Mr Morale and the big Steppers ', '2026-11-21', 'A');

-- --------------------------------------------------------

--
-- Table structure for table `t_compte_cpt`
--

CREATE TABLE `t_compte_cpt` (
  `cpt_id` int(11) NOT NULL,
  `cpt_pseudo` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `cpt_mdp` char(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_compte_cpt`
--

INSERT INTO `t_compte_cpt` (`cpt_id`, `cpt_pseudo`, `cpt_mdp`) VALUES
(1, 'gEstionnaire1@qriosity.fr', 'dd9bf59e2931752740269eef0f0a984e1984f81511d4b38ac1c59eccd341fd42'),
(2, 'Shawn.carter@gmail.com', '7fc6ef43f7a8f06e3c8813bdcf8a0f7aa035470453f859ee6cf986ad148887c1'),
(3, 'k.duckworth@gmail.com', '72729ec40a88ff5147c2626ce7172b29144eb78abe096e653d86fd2b98109748'),
(4, 'j.cole@gmail.com', '3f9e8cce57120eb9a8d7811fac39490802b769e4e20dc82f237ae9feda6d6336'),
(5, 'j.apattow@gmail.com', '74105b922199e66a9ddee8c9093505fbfe080862ec8a5a5efb18b2bea1c68e9b'),
(6, 'Shanks.roux@gmail.com', '0e66138837e2e95f0ddd4542bd077f1b8c5ec27efcd456685a582ccd2ca78d91'),
(7, 'solana.row@gmail.com', '762f206704a357f7c598bd213df507859639a41134040cc3bcb160a693f985a7'),
(8, 'brentwood@gmail.com', 'c00c992f064d60f733c3f7ca659e11162de956353cb0ec5f1c6cedec04faaff8'),
(11, 'collinsP@gmail.com', 'dd9bf59e2931752740269eef0f0a984e1984f81511d4b38ac1c59eccd341fd42'),
(16, 'gEstionnaire@qriosity.fr', 'bbc219018b974a4fa67dcb7aa5190b6eda458347ba3e2fb888b840578fb4e20b'),
(17, 'gEstionnaire2@qriosity.fr', '048b7e0c4a84707bed034cbb2723cfe704881356a4f6f0368cdef60407558f33'),
(18, 'organisAteur@qriosity.fr', '3efdc6a3a4497da36a9a8098f114f656c3afc476dd3587f98d537e9cf0b8297a'),
(19, 'organisAteur2@qriosity.fr', 'af1b4f7e77ef2f061ca292bdd483fd70bc5b699ad40ad13397dc7bb8e71e82b7'),
(21, 'vm81@toto.fr', 'f5c6f1ce520acc422dd1f9c5970d457de2c48f2cdd38e9a59227b4be91b4d204');

--
-- Triggers `t_compte_cpt`
--
DELIMITER $$
CREATE TRIGGER `maj_compte` BEFORE INSERT ON `t_compte_cpt` FOR EACH ROW BEGIN
    SET NEW.cpt_mdp = SHA2(CONCAT(NEW.cpt_mdp, '2026'), 256);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `t_exposant_exp`
--

CREATE TABLE `t_exposant_exp` (
  `exp_id` int(11) NOT NULL,
  `cpt_id` int(11) NOT NULL,
  `exp_code` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `exp_nom` varchar(80) NOT NULL,
  `exp_prenom` varchar(80) DEFAULT NULL,
  `exp_photo` varchar(255) DEFAULT NULL,
  `exp_bio` varchar(255) DEFAULT NULL,
  `exp_site` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_exposant_exp`
--

INSERT INTO `t_exposant_exp` (`exp_id`, `cpt_id`, `exp_code`, `exp_nom`, `exp_prenom`, `exp_photo`, `exp_bio`, `exp_site`) VALUES
(1, 3, '875B50B20B', 'Kendrick Lamar', NULL, 'Kendrick.jpeg', 'Rappeur américain, dont le travail associe narration, introspection et réflexion sociale.', 'https://music.apple.com/us/artist/kendrick-lamar/368183298'),
(2, 4, '8FF4340C0B', 'SZA', NULL, 'sza.png', 'Chanteuse américaine de R&B, dont les projets explorent les relations, le doute et la construction de soi.', 'https://music.apple.com/us/artist/sza/605800394'),
(3, 5, '728317FED6', 'Brent Faiyaz', NULL, 'brent.png', 'Chanteur américain de R&B, connu pour une approche intimiste et des atmosphères musicales feutrées.', 'https://music.apple.com/us/artist/brent-faiyaz/960127446'),
(4, 6, 'CB690D836A', '2Pac', NULL, '2pac.png', 'Rappeur américain disparu en 1996. Son parcours est présenté ici dans une section patrimoniale, sans participation personnelle à l’exposition.', 'https://music.apple.com/us/artist/2pac/105998'),
(5, 7, '9F693F9E1E', 'JAY-Z', NULL, 'jay.png', 'Rappeur américain associé à la scène new-yorkaise, dont les albums mêlent récit personnel et observation sociale.', 'https://music.apple.com/us/artist/ja%C3%BF-z/1352449404'),
(6, 3, '2BFCEEDFD5', 'Nas', NULL, 'nas.png', 'Rappeur américain associé à New York, reconnu pour son écriture narrative et ses portraits de la vie urbaine.', 'https://music.apple.com/us/artist/nas/35307'),
(7, 4, 'F1ABCD60DA', 'Kanye West', NULL, 'kanye.png', 'Rappeur et producteur américain dont les projets explorent plusieurs formes de production et de composition hip-hop.', 'https://music.apple.com/us/artist/kanye-west/2715720'),
(8, 5, '5782855921', 'Frank Ocean', NULL, 'franck.png', 'Auteur-compositeur-interprète américain associé au R&B contemporain et aux formes musicales expérimentales.', 'https://music.apple.com/us/artist/frank-ocean/442122051'),
(9, 6, '592BDF4C8F', 'The Weeknd', NULL, 'abel.png', 'Chanteur canadien dont les projets relient R&B, pop et textures électroniques.', 'https://music.apple.com/us/artist/the-weeknd/479756766');

-- --------------------------------------------------------

--
-- Table structure for table `t_langue_lang`
--

CREATE TABLE `t_langue_lang` (
  `lang_id` int(11) NOT NULL,
  `lang_code` char(2) NOT NULL,
  `lang_nom` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_langue_lang`
--

INSERT INTO `t_langue_lang` (`lang_id`, `lang_code`, `lang_nom`) VALUES
(1, 'fr', 'Français'),
(2, 'en', 'Anglais');

-- --------------------------------------------------------

--
-- Table structure for table `t_oeuvre_cat`
--

CREATE TABLE `t_oeuvre_cat` (
  `cat_id` int(11) NOT NULL,
  `exp_id` int(11) NOT NULL,
  `cat_img` varchar(300) DEFAULT NULL,
  `cat_prix` double NOT NULL,
  `cat_descrp` varchar(300) DEFAULT NULL,
  `cat_dispo` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_oeuvre_cat`
--

INSERT INTO `t_oeuvre_cat` (`cat_id`, `exp_id`, `cat_img`, `cat_prix`, `cat_descrp`, `cat_dispo`) VALUES
(1, 1, NULL, 35, 'Carnet de studio — Kendrick Lamar.', 'D'),
(2, 1, NULL, 55, 'Étude de rythme — Kendrick Lamar.', 'D'),
(3, 2, NULL, 35, 'Carnet de studio — SZA.', 'D'),
(4, 2, NULL, 55, 'Étude de rythme — SZA.', 'D'),
(5, 3, NULL, 35, 'Carnet de studio — Brent Faiyaz.', 'D'),
(6, 3, NULL, 55, 'Étude de rythme — Brent Faiyaz.', 'D'),
(7, 4, NULL, 35, 'Carnet de studio — 2Pac.', 'D'),
(8, 4, NULL, 55, 'Étude de rythme — 2Pac.', 'D'),
(9, 5, NULL, 35, 'Carnet de studio — JAY-Z.', 'D'),
(10, 5, NULL, 55, 'Étude de rythme — JAY-Z.', 'D'),
(11, 6, NULL, 35, 'Carnet de studio — Nas.', 'D'),
(12, 6, NULL, 55, 'Étude de rythme — Nas.', 'D'),
(13, 7, NULL, 35, 'Carnet de studio — Kanye West.', 'D'),
(14, 7, NULL, 55, 'Étude de rythme — Kanye West.', 'D'),
(15, 8, NULL, 35, 'Carnet de studio — Frank Ocean.', 'D'),
(16, 8, NULL, 55, 'Étude de rythme — Frank Ocean.', 'D'),
(17, 9, NULL, 35, 'Carnet de studio — The Weeknd.', 'D'),
(18, 9, NULL, 55, 'Étude de rythme — The Weeknd.', 'D');

-- --------------------------------------------------------

--
-- Table structure for table `t_oeuvre_oeuv`
--

CREATE TABLE `t_oeuvre_oeuv` (
  `oeuv_id` int(11) NOT NULL,
  `oeuv_code` char(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `oeuv_titre` varchar(150) NOT NULL,
  `oeuv_descript` varchar(300) NOT NULL,
  `oeuv_img` varchar(300) DEFAULT NULL,
  `ouev_type` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_oeuvre_oeuv`
--

INSERT INTO `t_oeuvre_oeuv` (`oeuv_id`, `oeuv_code`, `oeuv_titre`, `oeuv_descript`, `oeuv_img`, `ouev_type`) VALUES
(1, '8E223AEDD643', 'good kid, m.A.A.d city', 'Album de Kendrick Lamar, paru en 2012.', 'good-kid-m-a-a-d-city.jpg', 'I'),
(2, 'A02416915ADC', 'To Pimp a Butterfly', 'Album de Kendrick Lamar, paru en 2015.', 'to-pimp-a-butterfly.jpg', 'I'),
(3, '710CAFC27F69', 'DAMN.', 'Album de Kendrick Lamar, paru en 2017.', 'Damn.jpg', 'I'),
(4, '7075F0797DA5', 'Ctrl', 'Album de SZA, paru en 2017.', 'ctrl.jpeg', 'I'),
(5, 'C37F7D3F58C5', 'SOS', 'Album de SZA, paru en 2022.', 'sos.jpg', 'I'),
(6, '40131CB461F6', 'Z', 'Ep de SZA, paru en 2014.', 'z.jpg', 'I'),
(7, '77962BC2526B', 'Sonder Son', 'Album de Brent Faiyaz, paru en 2017.', 'sonder-son.jpg', 'I'),
(8, '639C0DE7D81B', 'WASTELAND', 'Album de Brent Faiyaz, paru en 2022.', 'wasteland.jpg', 'I'),
(9, 'BE6465B9C46B', 'Larger Than Life', 'Mixtape de Brent Faiyaz, paru en 2023.', 'larger-than-life.jpg', 'I'),
(10, 'F5E0B1B095BC', 'Me Against the World', 'Album de 2Pac, paru en 1995.', 'me-against-the-world.jpg', 'I'),
(11, 'BC3936F425D1', 'All Eyez on Me', 'Album de 2Pac, paru en 1996.', 'all-eyez-on-me.jpg', 'I'),
(12, '79F29BA318A0', 'Strictly 4 My', 'Album de 2Pac, paru en 1993.', 'strictly-4-my.jpg', 'I'),
(13, '7DE6C43A573D', 'Reasonable Doubt', 'Album de JAY-Z, paru en 1996.', 'reasonable-doubt.jpg', 'I'),
(14, '05367292E3CD', 'The Blueprint', 'Album de JAY-Z, paru en 2001.', 'the-blueprint.jpg', 'I'),
(15, '4D07EF9EA4D9', '4:44', 'Album de JAY-Z, paru en 2017.', '4-44.jpg', 'I'),
(16, '6DBE09E546B0', 'Illmatic', 'Album de Nas, paru en 1994.', 'illmatic.jpg', 'I'),
(17, 'C439050B2A03', 'It Was Written', 'Album de Nas, paru en 1996.', 'it-was-written.jpg', 'I'),
(18, '50BF0794BB25', 'God,s Son', 'Album de Nas, paru en 2002.', 'god-s-son.jpg', 'I'),
(19, 'A9AE40B55A55', 'The College Dropout', 'Album de Kanye West, paru en 2004.', 'the-college-dropout.jpg', 'I'),
(20, '96C7BC5E2F94', 'Late Registration', 'Album de Kanye West, paru en 2005.', 'late-registration.jpg', 'I'),
(21, 'AC0B9092B3D9', 'Graduation', 'Album de Kanye West, paru en 2007.', 'graduation.jpg', 'I'),
(22, 'A1F6FBAE8C19', 'channel ORANGE', 'Album de Frank Ocean, paru en 2012.', 'channel-orange.jpg', 'I'),
(23, '208BA5401D65', 'Blonde', 'Album de Frank Ocean, paru en 2016.', 'blonde.jpg', 'I'),
(24, 'B131151CD1BD', 'Endless', 'Album visuel de Frank Ocean, paru en 2016.', 'endless.jpg', 'I'),
(25, '468890524DA3', 'After Hours', 'Album de The Weeknd, paru en 2020.', 'after-hours.jpg', 'I'),
(26, '851880C8E2DE', 'Dawn FM', 'Album de The Weeknd, paru en 2022.', 'dawn-fm.jpg', 'I'),
(27, '8B7451C125A0', 'Starboy', 'Album de The Weeknd, paru en 2016.', 'starboy.jpg', 'I'),
(28, '1501A4976FE9', 'All The Stars', 'Single de Kendrick Lamar & SZA, paru en 2018.', 'all-the-stars.jpg', 'C'),
(29, 'D9FE0E96A9EF', 'Watch the Throne', 'Album de JAY-Z & Kanye West, paru en 2011.', 'watch-the-throne.jpg', 'C'),
(30, '27D7FF2F1113', 'Mr. Morale', 'Album de Kendrick Lamar, paru en 2022.', 'mr-morales.jpeg', 'I');

-- --------------------------------------------------------

--
-- Table structure for table `t_presentation_pres`
--

CREATE TABLE `t_presentation_pres` (
  `pres_id` int(11) NOT NULL,
  `pres_info` varchar(300) NOT NULL,
  `pres_ouvert` varchar(20) NOT NULL,
  `pres_email` varchar(300) NOT NULL,
  `pres_logo` varchar(150) NOT NULL,
  `pres_tel` char(12) NOT NULL,
  `pres_date` date NOT NULL,
  `pres_codeWifi` varchar(45) NOT NULL,
  `pres_adresse` varchar(100) NOT NULL,
  `cpt_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_presentation_pres`
--

INSERT INTO `t_presentation_pres` (`pres_id`, `pres_info`, `pres_ouvert`, `pres_email`, `pres_logo`, `pres_tel`, `pres_date`, `pres_codeWifi`, `pres_adresse`, `cpt_id`) VALUES
(1, 'L’Art du son', 'Lun-sam 09h-17h', 'carlchris48@gmail.com', 'assets/images/exposition/logo.png', '0299000000', '2026-12-25', 'ArtDuSon!2026', 'Galerie du Passage, 12 rue des Ateliers, 29200 Brest', 1);

-- --------------------------------------------------------

--
-- Table structure for table `t_profil_pfl`
--

CREATE TABLE `t_profil_pfl` (
  `cpt_id` int(11) NOT NULL,
  `pfl_nom` varchar(80) NOT NULL,
  `pfl_prenom` varchar(80) NOT NULL,
  `pfl_valide` char(1) NOT NULL,
  `pfl_date` date NOT NULL,
  `pfl_role` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_profil_pfl`
--

INSERT INTO `t_profil_pfl` (`cpt_id`, `pfl_nom`, `pfl_prenom`, `pfl_valide`, `pfl_date`, `pfl_role`) VALUES
(1, 'Carl', 'Chrys', 'A', '2026-09-01', 'A'),
(2, 'Shawn', 'Carter', 'A', '2026-09-01', 'A'),
(3, 'Kendrick', 'Duckworth', 'A', '2026-09-01', 'O'),
(4, 'Jermain', 'Cole', 'A', '2026-09-01', 'O'),
(5, 'Jude', 'Apatow', 'A', '2026-09-01', 'O'),
(6, 'Shanks', 'Leroux', 'A', '2026-09-01', 'O'),
(7, 'Solana', 'Row', 'A', '2026-09-01', 'O'),
(8, 'Brent', 'wood', 'A', '2026-09-01', 'O'),
(11, 'phill', 'Collins', 'A', '2026-09-29', 'A'),
(16, 'Marshall', 'Matters', 'A', '2026-11-30', 'A'),
(17, 'Christopher', 'Breaux', 'A', '2026-11-30', 'A'),
(18, 'Tyler', 'Woods', 'D', '2026-11-30', 'O'),
(19, 'Rakim', 'Mayers', 'A', '2026-11-30', 'O');

-- --------------------------------------------------------

--
-- Table structure for table `t_reseau_res`
--

CREATE TABLE `t_reseau_res` (
  `res_id` int(11) NOT NULL,
  `exp_id` int(11) NOT NULL,
  `res_type` varchar(50) NOT NULL,
  `res_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_reseau_res`
--

INSERT INTO `t_reseau_res` (`res_id`, `exp_id`, `res_type`, `res_url`) VALUES
(1, 1, 'Apple Music', 'https://music.apple.com/us/artist/kendrick-lamar/368183298'),
(2, 2, 'Apple Music', 'https://music.apple.com/us/artist/sza/605800394'),
(3, 3, 'Apple Music', 'https://music.apple.com/us/artist/brent-faiyaz/960127446'),
(4, 4, 'Apple Music', 'https://music.apple.com/us/artist/2pac/105998'),
(5, 5, 'Apple Music', 'https://music.apple.com/us/artist/ja%C3%BF-z/1352449404'),
(6, 6, 'Apple Music', 'https://music.apple.com/us/artist/nas/35307'),
(7, 7, 'Apple Music', 'https://music.apple.com/us/artist/kanye-west/2715720'),
(8, 8, 'Apple Music', 'https://music.apple.com/us/artist/frank-ocean/442122051'),
(9, 9, 'Apple Music', 'https://music.apple.com/us/artist/the-weeknd/479756766');

-- --------------------------------------------------------

--
-- Table structure for table `t_ticket_tic`
--

CREATE TABLE `t_ticket_tic` (
  `tic_id` int(11) NOT NULL,
  `cpt_id` int(11) NOT NULL,
  `vis_id` int(11) DEFAULT NULL,
  `tic_date` datetime NOT NULL,
  `tic_mdp` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `tic_vis_matr` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_ticket_tic`
--

INSERT INTO `t_ticket_tic` (`tic_id`, `cpt_id`, `vis_id`, `tic_date`, `tic_mdp`, `tic_vis_matr`) VALUES
(1, 3, 1, '2026-11-30 15:38:00', 'JF1jldmyDNA9v1l', 'V00001'),
(2, 4, 2, '2026-09-19 11:14:00', 'w2NiOesNECcS5Gd', 'V00002'),
(4, 6, 4, '2026-09-25 12:16:00', '6sgBEGutiaAjXbE', 'V00004'),
(5, 7, 5, '2026-09-10 11:16:00', 'xQTR2USPk2Tg2v9', 'V00005'),
(6, 3, 6, '2026-09-25 09:20:00', '7xslxHnTQ6N5XPV', 'V00006'),
(7, 4, 7, '2026-10-01 11:56:00', 'EFEZi0aUIlozbfV', 'V00007'),
(8, 5, 8, '2026-09-23 11:29:00', '5V1MiT0LSbRL15R', 'V00008'),
(9, 6, 9, '2026-10-02 10:02:00', 'dqwpnh3iJqTgpKw', 'V00009'),
(10, 7, 10, '2026-09-26 10:04:00', 'D7Go4FK4yTLozMR', 'V00010'),
(11, 3, 11, '2026-09-18 10:00:00', '8t1LsG9DfCg455t', 'V00011'),
(12, 4, 12, '2026-09-03 10:14:00', 'BfdJviZcQZWWXDh', 'V00012'),
(13, 5, 13, '2026-09-16 10:51:00', 'SFyi9vpNs3kvVCA', 'V00013'),
(14, 6, 14, '2026-10-03 10:12:00', 'P7x20QixlwljLZn', 'V00014'),
(15, 7, 15, '2026-09-23 13:12:00', 'O8sRQAOUTyKFc9N', 'V00015'),
(16, 3, 16, '2026-09-17 12:14:00', 'GJnPvCAZHzayy3A', 'V00016'),
(17, 4, 17, '2026-09-04 11:44:00', '7QDYk4UbXI24qDl', 'V00017'),
(18, 5, 18, '2026-09-01 10:25:00', 'TXIKNRdY0pOd3ui', 'V00018'),
(19, 6, 19, '2026-09-18 12:35:00', 'ELPtvTlKBPAkdJc', 'V00019'),
(20, 7, 20, '2026-09-28 10:38:00', 'Ek5uEMzWUCb1Zmn', 'V00020'),
(21, 3, 21, '2026-09-17 11:52:00', 'z7yPt0QxNnkVoi1', 'V00021'),
(22, 4, 22, '2026-09-15 11:21:00', '70tv8Tb418gA1z3', 'V00022'),
(23, 5, 23, '2026-09-01 12:10:00', 'lhtdzI2CvfrTzzP', 'V00023'),
(24, 6, 24, '2026-09-12 11:29:00', '4fWcaVsjvCQ42IM', 'V00024'),
(25, 7, 25, '2026-09-14 11:39:00', 'kVxoKtZw4oUXH88', 'V00025'),
(26, 3, 26, '2026-09-18 10:26:00', 'wTHfCpJXzrnYmmU', 'V00026'),
(27, 4, 27, '2026-09-04 13:18:00', '7DVV2Ra5yDun4Ls', 'V00027'),
(28, 5, 28, '2026-09-14 12:39:00', 'ofrl6lVDkrVWIFf', 'V00028'),
(29, 6, 29, '2026-09-15 12:23:00', 'BH4wRxUzgw7pxAh', 'V00029'),
(30, 7, 30, '2026-09-03 13:07:00', '4PYW7O8huGSqmqW', 'V00030'),
(31, 3, 31, '2026-09-02 11:38:00', 'esPvmOkzRBP2dvH', 'V00031'),
(32, 4, 32, '2026-09-09 11:43:00', 'fPaPqTy436qkhUI', 'V00032'),
(33, 5, 33, '2026-09-14 11:14:00', 'QvzcdaLn50W5zRg', 'V00033'),
(34, 6, 34, '2026-09-21 10:18:00', 'rBV51OlG5DGOTKp', 'V00034'),
(35, 7, 35, '2026-09-12 13:41:00', 'qroS85lMueJYobO', 'V00035'),
(36, 3, 36, '2026-09-29 12:19:00', 'OSLhWh1F1bbWMgn', 'V00036'),
(37, 4, 37, '2026-09-18 10:17:00', '0GzJBRGnKuwkn4W', 'V00037'),
(38, 5, 38, '2026-09-11 09:27:00', 't01UJyQEdm1rDrU', 'V00038'),
(39, 6, 39, '2026-09-30 10:16:00', 'i5hvoho6VYg7Srp', 'V00039'),
(40, 7, 40, '2026-09-26 12:36:00', 'k5bngAS6hT8hwOn', 'V00040'),
(41, 3, 41, '2026-09-19 10:25:00', 'cJpwv0zd4ANoOAJ', 'V00041'),
(42, 4, 42, '2026-09-18 13:40:00', 'uf0sJ5UZy5OoCFC', 'V00042'),
(43, 5, 43, '2026-10-03 11:57:00', 'bc1QesxuRWBAsC2', 'V00043'),
(44, 6, 44, '2026-09-05 11:11:00', 'NdAhTjhXlQRWMpS', 'V00044'),
(45, 7, 45, '2026-09-17 12:03:00', 'jGAK6sRyKbzSdzO', 'V00045'),
(46, 3, 46, '2026-09-12 13:01:00', 'powFbGDZWhonZL6', 'V00046'),
(47, 4, 47, '2026-10-01 09:00:00', 'gKnVxSb4bUzdmGB', 'V00047'),
(48, 5, 48, '2026-09-15 12:26:00', '4ygUQxNySTFXiO6', 'V00048'),
(49, 6, 49, '2026-09-26 13:34:00', 'foxcTC8ZFMCHD0m', 'V00049'),
(50, 7, 50, '2026-09-14 11:55:00', 'dEAOeJqmTt94A5V', 'V00050'),
(51, 3, 51, '2026-09-07 10:01:00', 'khoYdTMFf7v08I2', 'V00051'),
(52, 4, 52, '2026-09-15 09:42:00', 'qSfKwoTXj51o8Rw', 'V00052'),
(53, 5, 53, '2026-09-25 13:45:00', 'Y5X3ahReA9BOhRI', 'V00053'),
(54, 6, 54, '2026-09-23 13:36:00', 'JU9KFwRO7YJqeah', 'V00054'),
(55, 7, 55, '2026-09-04 11:40:00', 'YHfbdS9o3xkL2h0', 'V00055'),
(56, 3, 56, '2026-10-01 09:22:00', 'LyaMbXgVTUUHhEy', 'V00056'),
(57, 4, 57, '2026-09-18 11:36:00', 'F1b1botbQOkj2OC', 'V00057'),
(58, 5, 58, '2026-09-03 13:37:00', 'DQrxEyySJ3HExog', 'V00058'),
(59, 6, 59, '2026-09-10 11:05:00', 'vNwvJiboV94U4al', 'V00059'),
(60, 7, 60, '2026-09-11 10:29:00', 'PReP7O67XKUcnHm', 'V00060'),
(61, 3, 61, '2026-09-10 09:15:00', 'dt00AA1UN45y0lG', 'V00061'),
(62, 4, 62, '2026-09-03 11:22:00', 'nGLxZlKTd72ODmi', 'V00062'),
(63, 5, 63, '2026-10-03 13:23:00', 'FfbsqI5po6vQbX8', 'V00063'),
(64, 6, 64, '2026-09-29 13:16:00', 'bOeiVPUpa6TwPde', 'V00064'),
(65, 7, 65, '2026-09-22 11:10:00', 'eKdFzMVCyOq56Pd', 'V00065'),
(66, 3, 66, '2026-09-07 09:15:00', 'bIRvfruV24ZAwPE', 'V00066'),
(67, 4, 67, '2026-09-12 11:56:00', 'HACDN8ovrdxnT6d', 'V00067'),
(68, 5, 68, '2026-09-22 10:21:00', 'hIUmay5AVJhhSul', 'V00068'),
(69, 6, 69, '2026-09-11 13:33:00', 'm98ZCqcNwK6uldu', 'V00069'),
(70, 7, 70, '2026-09-02 09:47:00', 'kIF396ef9cp9eTp', 'V00070'),
(71, 3, 71, '2026-09-22 11:44:00', 'Kpn5PUzWRAuvmJP', 'V00071'),
(72, 4, 72, '2026-09-09 10:20:00', '7hqhLVa63oSXdpV', 'V00072'),
(73, 5, 73, '2026-09-05 11:44:00', 'E8wEo6YrJMZhTzc', 'V00073'),
(74, 6, 74, '2026-09-23 12:51:00', 'GJTLF8E1hndWVs5', 'V00074'),
(75, 7, 75, '2026-09-10 11:33:00', 'k37IDJRrsfG5hGd', 'V00075'),
(76, 3, 76, '2026-09-11 09:27:00', 'AJ8lL9Ni8eu2ShR', 'V00076'),
(77, 4, 77, '2026-09-03 11:52:00', '4dNDWzRMS3ahyLT', 'V00077'),
(78, 5, 78, '2026-09-30 11:24:00', 'ZEIjVCY7fxgxd6T', 'V00078'),
(79, 6, 79, '2026-09-25 12:59:00', '37J3eKYMzeVJomL', 'V00079'),
(80, 7, 80, '2026-09-12 11:18:00', 'EYYeBiZRzO0Xs83', 'V00080'),
(81, 3, 81, '2026-09-04 12:05:00', 'oopZ65nuhWRVGYx', 'V00081'),
(82, 4, 82, '2026-09-16 12:09:00', 'Y4vE2GlyTxDLk06', 'V00082'),
(83, 5, 83, '2026-09-17 12:45:00', 'sBtcSI7tfKXTUyZ', 'V00083'),
(84, 6, 84, '2026-09-19 13:59:00', 'm7rbMyRR1lzsw1d', 'V00084'),
(85, 7, 85, '2026-10-02 09:01:00', 'y3RvczhkMhSzKqX', 'V00085'),
(86, 3, 86, '2026-09-16 14:00:00', 'Bv8tUY28ZCb4Ijx', 'V00086'),
(87, 4, 87, '2026-09-12 12:42:00', 'cNSTkWMXMS2wqcI', 'V00087'),
(88, 5, 88, '2026-09-14 10:53:00', 'SdU7Eo3bvg03j5P', 'V00088'),
(89, 6, 89, '2026-09-03 12:19:00', '2RY8JXOtW5LTMgh', 'V00089'),
(90, 7, 90, '2026-09-18 10:04:00', 'Iss0kj9ItDaKIZa', 'V00090'),
(91, 3, 91, '2026-09-28 10:17:00', 'reMsZwkkTE8eDAH', 'V00091'),
(92, 4, 92, '2026-10-02 13:19:00', 'tp8WO1TZNzDdEe1', 'V00092'),
(93, 5, 93, '2026-09-11 13:26:00', 'R0AWPK4UNAEzKqL', 'V00093'),
(94, 6, 94, '2026-10-02 09:44:00', 'KKBW2gKya2XadgP', 'V00094'),
(95, 7, 95, '2026-09-17 09:39:00', 'tJ41X1rSu17raxt', 'V00095'),
(96, 3, 96, '2026-09-26 13:42:00', 'VHfLD968Tx3soOc', 'V00096'),
(97, 4, 97, '2026-09-22 09:37:00', 'axafZacRZ8D4EU6', 'V00097'),
(98, 5, 98, '2026-09-05 10:53:00', 'mN92tsaDba8RKmL', 'V00098'),
(99, 6, 99, '2026-09-12 12:18:00', 'ckbN9VZvnBggstv', 'V00099'),
(100, 7, 100, '2026-09-12 09:17:00', 'OsracS3q1Aj7KGC', 'V00100'),
(101, 3, 101, '2026-09-21 09:10:00', 'eXG0kono5wE2rIH', 'V00101'),
(102, 4, 102, '2026-09-30 11:17:00', 'GtipHJkjTrWLUCW', 'V00102'),
(103, 5, 103, '2026-09-08 11:19:00', 'aXv5ig19LH1izlK', 'V00103'),
(104, 6, 104, '2026-09-15 11:33:00', 'WoQP3UST1nEK4qD', 'V00104'),
(105, 7, 105, '2026-09-23 13:43:00', 'dHfNfFI7jyqdr4V', 'V00105'),
(106, 3, 106, '2026-10-03 09:09:00', 'eUA3shfqGCeMTow', 'V00106'),
(107, 4, 107, '2026-10-02 09:05:00', 'GxkIH1s6x0FqFLY', 'V00107'),
(108, 5, 108, '2026-09-10 13:04:00', '9gHuWRy0dy2UhJP', 'V00108'),
(109, 6, 109, '2026-09-26 11:30:00', 'YQVYKqqfAkL4CTJ', 'V00109'),
(110, 7, 110, '2026-09-08 13:30:00', 'Usiz5gkMSOyS7bU', 'V00110'),
(111, 3, 111, '2026-09-23 11:53:00', '2vBd9fnOXqCfV0q', 'V00111'),
(112, 4, 112, '2026-09-11 13:54:00', 'nd7GRi00yNphElM', 'V00112'),
(113, 5, 113, '2026-09-10 12:55:00', 'wu8w91orH5ANni6', 'V00113'),
(114, 6, 114, '2026-09-17 11:34:00', 'VUsxFV1ISUYia3z', 'V00114'),
(115, 7, 115, '2026-09-22 10:16:00', 'PWv6sWBKOr0aNeA', 'V00115'),
(116, 3, 116, '2026-09-15 09:07:00', 'bTkbE2xWCzeqDsK', 'V00116'),
(117, 4, 117, '2026-10-01 13:30:00', 'Iu3Ok7Cnhun8j5A', 'V00117'),
(118, 5, 118, '2026-09-25 11:23:00', 'JoKTdriNiyjSf57', 'V00118'),
(119, 6, 119, '2026-09-15 10:19:00', 'kvFjQ56AsMEsh3c', 'V00119'),
(120, 7, 120, '2026-09-29 12:45:00', 'dLcOJ9Lqwtu17aW', 'V00120'),
(121, 3, 121, '2026-09-05 09:30:00', 'ypwf50mRxRTJaBE', 'V00121'),
(122, 4, 122, '2026-09-28 09:56:00', 'dkaCZtT7F4os1oY', 'V00122'),
(123, 5, 123, '2026-09-15 09:22:00', 'Pyf5CnNGjycekf6', 'V00123'),
(124, 6, 124, '2026-09-05 13:12:00', 'OwPIb8m6WlHflEN', 'V00124'),
(125, 7, 125, '2026-09-16 09:53:00', 'WgZjwzpXVFggbJx', 'V00125'),
(126, 3, 126, '2026-09-28 09:54:00', 'u860HccxewgABUb', 'V00126'),
(127, 4, 127, '2026-09-23 11:26:00', 'g2eHuZ8bjsYdg6d', 'V00127'),
(128, 5, 128, '2026-09-07 13:23:00', 'af73z2d1Jzrtjvv', 'V00128'),
(129, 6, 129, '2026-09-23 09:34:00', '0ehkPlWxtY3E7xz', 'V00129'),
(130, 7, 130, '2026-09-26 09:12:00', '0VT6SKzuzfTFJUE', 'V00130'),
(131, 3, 131, '2026-10-03 09:19:00', 'Y7eDqdULhnjU0AF', 'V00131'),
(132, 4, 132, '2026-09-05 09:02:00', 'RKA1OZL0u76FJ5v', 'V00132'),
(133, 5, 133, '2026-09-11 10:14:00', 'ilUq52Twxw25XhH', 'V00133'),
(134, 6, 134, '2026-09-30 10:08:00', 'dCTe36rnqVKkke8', 'V00134'),
(135, 7, 135, '2026-09-19 11:48:00', 'tY6rqDx1H1od0ph', 'V00135'),
(136, 3, 136, '2026-09-26 09:42:00', '7y8sorzP4LnmDcY', 'V00136'),
(137, 4, 137, '2026-10-01 10:41:00', '73cYlG6UhQHfNbH', 'V00137'),
(138, 5, 138, '2026-09-23 10:24:00', 'UCBCgqmjmGZyQJj', 'V00138'),
(139, 6, 139, '2026-09-05 09:37:00', 'sRQIztI2mvhx0De', 'V00139'),
(140, 7, 140, '2026-09-19 12:53:00', 'CDuZL52qP7XSQp9', 'V00140'),
(141, 3, 141, '2026-09-03 11:19:00', 'yusDImkJL19brco', 'V00141'),
(142, 4, 142, '2026-09-14 12:42:00', 'sueRX10BuX0nB6A', 'V00142'),
(143, 5, 143, '2026-09-07 10:21:00', '7MKRYUeOMPEwEKu', 'V00143'),
(144, 6, 144, '2026-09-18 13:24:00', '99OM2VxJSDGr1Zw', 'V00144'),
(145, 7, 145, '2026-09-17 09:40:00', 'wPdodiyTe2nJkav', 'V00145'),
(146, 3, 146, '2026-09-25 12:26:00', 'xdGfzfA0ZNnu4ub', 'V00146'),
(147, 4, 147, '2026-09-26 09:54:00', 'kllHLOl1cVSMV0X', 'V00147'),
(148, 5, 148, '2026-09-24 09:11:00', '05Ng49vmhHcaBXq', 'V00148'),
(149, 6, 149, '2026-09-16 13:27:00', 'b0uyWs4UXoeyLKc', 'V00149'),
(150, 7, 150, '2026-09-07 11:59:00', 'wIxYILN6IAQ0Vf5', 'V00150'),
(151, 3, 151, '2026-09-10 09:10:00', 'G9kQdTU9AzHxnqq', 'V00151'),
(152, 4, 152, '2026-09-26 11:00:00', 'W0ZJY4stxl9AQRg', 'V00152'),
(153, 5, 153, '2026-10-03 09:05:00', 'VnYC61bzWqpL4Ve', 'V00153'),
(154, 6, 154, '2026-10-03 12:54:00', 'K7w0qffEOkNqXNw', 'V00154'),
(155, 7, 155, '2026-09-28 13:18:00', 'amBhYV9dXqrpcaz', 'V00155'),
(156, 3, 156, '2026-09-26 12:28:00', 'CkdXmFmRJKyVKmi', 'V00156'),
(157, 4, 157, '2026-09-05 11:03:00', 'UlfOr6o8x0gq8WZ', 'V00157'),
(158, 5, 158, '2026-09-28 12:23:00', 'LNSKmpMkQo9Cj9f', 'V00158'),
(159, 6, 159, '2026-09-29 10:54:00', 'tmFqSiHc2wb7e9d', 'V00159'),
(160, 7, 160, '2026-09-03 11:08:00', 'xAYbTCWpE4ZBN91', 'V00160'),
(161, 3, 161, '2026-09-12 13:48:00', 'r9KUgFGv5JYe92k', 'V00161'),
(162, 4, 162, '2026-09-09 12:17:00', '9nPuUi7lXaEoHFN', 'V00162'),
(163, 5, 163, '2026-09-10 11:02:00', 'ojFnJNtHKP5sRcl', 'V00163'),
(164, 6, 164, '2026-10-03 13:03:00', 'NnI2zP1aZRWxAal', 'V00164'),
(165, 7, 165, '2026-09-11 13:34:00', '5x2CYRQeWVGa1E1', 'V00165'),
(166, 3, 166, '2026-10-02 12:01:00', 'T7wMQSfHT0Jp5Be', 'V00166'),
(167, 4, 167, '2026-09-04 10:29:00', 'PwxaVkRcVYXnyiR', 'V00167'),
(168, 5, 168, '2026-09-03 10:05:00', 'xOlByO1lXuA9wUL', 'V00168'),
(169, 6, 169, '2026-10-02 10:34:00', 'tVSgTsggum39gYQ', 'V00169'),
(170, 7, 170, '2026-09-02 12:56:00', 'XbTt545dqhLoQ9o', 'V00170'),
(171, 3, 171, '2026-09-28 13:05:00', 't1BGjvX9Tkp8YxS', 'V00171'),
(172, 4, 172, '2026-09-03 12:45:00', 'GedqkRDTF7qu3e1', 'V00172'),
(173, 5, 173, '2026-09-29 09:41:00', 'mx8sSVBVP58KcaE', 'V00173'),
(174, 6, 174, '2026-09-22 13:25:00', 'NHhU6m3vmlCSOtm', 'V00174'),
(175, 7, 175, '2026-09-22 11:56:00', 'laZJ8YXQIFzZtDD', 'V00175'),
(176, 3, 176, '2026-09-14 11:34:00', 'G3an5Fr6NQ8CtqR', 'V00176'),
(177, 4, 177, '2026-09-21 09:42:00', 'tpVRJ1n7lD5i8EH', 'V00177'),
(178, 5, 178, '2026-09-12 12:04:00', 'kwTpFWdhpegO4Dr', 'V00178'),
(179, 6, 179, '2026-09-08 10:00:00', 'slKAWAEiZySljoH', 'V00179'),
(180, 7, 180, '2026-09-23 12:05:00', 'kWaPFtdey1JFsiL', 'V00180'),
(181, 3, 181, '2026-09-22 10:43:00', 'iYGZfFYyHbCmX3Z', 'V00181'),
(182, 4, 182, '2026-09-08 09:17:00', '0mXDk8Uc71Eo5xx', 'V00182'),
(183, 5, 183, '2026-09-04 11:20:00', 'NWmDXcZgfkBRzxR', 'V00183'),
(184, 6, 184, '2026-10-01 12:06:00', 'rgquVvNhHQFHwag', 'V00184'),
(185, 7, 185, '2026-09-03 10:28:00', 'Enu66fWxdtyNBqr', 'V00185'),
(186, 3, 186, '2026-09-19 09:43:00', 'vHXtqFDY2ewxM6H', 'V00186'),
(187, 4, 187, '2026-09-03 09:30:00', '3qupRMhpdCneGGu', 'V00187'),
(188, 5, 188, '2026-09-25 12:04:00', 'SnWk4g6gKEkeyMg', 'V00188'),
(189, 6, 189, '2026-09-22 09:26:00', 'dXdtH8rUAaoDfyD', 'V00189'),
(190, 7, 190, '2026-09-26 10:41:00', 'GojeqTV9UUnQeaq', 'V00190'),
(191, 3, 191, '2026-09-02 11:15:00', 'zTlennYl46AtKFQ', 'V00191'),
(192, 4, 192, '2026-09-11 10:40:00', 'tDgEx4C8c9awuOx', 'V00192'),
(193, 5, 193, '2026-09-24 12:34:00', 'RXpzUwgQFqtf6lm', 'V00193'),
(194, 6, 194, '2026-10-02 13:55:00', 'hG0onXV5SBDOv5R', 'V00194'),
(195, 7, 195, '2026-09-04 09:58:00', '4C5x54PLEKc8Fxz', 'V00195'),
(196, 3, 196, '2026-09-02 09:23:00', '4kcjLTa36rWPPUA', 'V00196'),
(197, 4, 197, '2026-09-24 10:03:00', 'R02t2JTQpwy27Kx', 'V00197'),
(198, 5, 198, '2026-10-01 09:56:00', 'XxNl0jgPXdpc8vE', 'V00198'),
(199, 6, 199, '2026-09-22 12:04:00', 'nm9Iq8BHLwl1Jrj', 'V00199'),
(200, 7, 200, '2026-10-02 09:06:00', 'X9VoX38aE4rlZzp', 'V00200'),
(201, 3, 1, '2026-09-10 13:28:00', 'SNlLAKaQG4BoTux', 'V00201'),
(202, 4, 2, '2026-10-01 10:05:00', 'N0xJGd5b80DY5L4', 'V00202'),
(203, 5, 3, '2026-09-25 13:09:00', 'edintMk67FNcqJo', 'V00203'),
(204, 6, 4, '2026-09-15 11:18:00', 'YhVrflzi2zYTyfO', 'V00204'),
(205, 7, 5, '2026-09-09 12:21:00', 'qGqIxbJltOhsBbL', 'V00205'),
(206, 3, 6, '2026-09-05 10:20:00', 'XvyGOe8w3doC86s', 'V00206'),
(207, 4, 7, '2026-09-11 12:06:00', 'i88iyM9QFtE2t3T', 'V00207'),
(208, 5, 8, '2026-09-26 09:26:00', 'dmMaIz7OWZukAjG', 'V00208'),
(209, 6, 9, '2026-09-04 11:21:00', 'otR3Xi1yB4p2gQv', 'V00209'),
(210, 7, 10, '2026-09-24 09:50:00', '9LUXUp7Zg9TbfJx', 'V00210'),
(211, 3, 11, '2026-09-03 11:54:00', 'mIRQvRFpkAcRmgR', 'V00211'),
(212, 4, 12, '2026-09-25 12:54:00', '2Ya8Lejo1CGZ7kC', 'V00212'),
(213, 5, 13, '2026-09-04 12:53:00', 'iXHYM9YMJPjIJTW', 'V00213'),
(214, 6, 14, '2026-09-28 11:45:00', 'W8zKgATDcEoItOM', 'V00214'),
(215, 7, 15, '2026-09-23 11:59:00', '8OCpXVFEYfk0Oo2', 'V00215'),
(216, 3, 16, '2026-09-09 10:35:00', 'Da3Qu7BOpfh7vvJ', 'V00216'),
(217, 4, 17, '2026-09-11 11:17:00', 'HlMTthWxmVnHMUO', 'V00217'),
(218, 5, 18, '2026-10-03 12:31:00', '5ATOQY1mVLj4ilR', 'V00218'),
(219, 6, 19, '2026-09-18 10:01:00', 'CTJTYuusjvdrm9W', 'V00219'),
(220, 7, 20, '2026-09-12 12:02:00', 'gQEu8hqwNhIPB8M', 'V00220'),
(221, 3, 21, '2026-09-03 11:02:00', 'omLyTQuFJCZaFhG', 'V00221'),
(222, 4, 22, '2026-09-19 13:31:00', 'LdrkBo0qla7MVx8', 'V00222'),
(223, 5, 23, '2026-09-10 12:28:00', 'VGhaDHPAP3SBKqv', 'V00223'),
(224, 6, 24, '2026-09-02 11:31:00', 'IrGKKJcJqedUr6M', 'V00224'),
(225, 7, 25, '2026-09-03 11:17:00', 'w0tG8Vktm0F1aP6', 'V00225'),
(226, 3, 26, '2026-09-28 11:06:00', 'nx7TToUeMh1DIuG', 'V00226'),
(227, 4, 27, '2026-09-03 11:13:00', 'ul7WpAeaBssqrj9', 'V00227'),
(228, 5, 28, '2026-09-10 09:12:00', 'wAnqRiX6N4ahOGm', 'V00228'),
(229, 6, 29, '2026-09-17 12:22:00', 'hTSQqRjiUdfJMm5', 'V00229'),
(230, 7, 30, '2026-09-28 12:10:00', 'JhaUcbeBQ2KKO03', 'V00230'),
(231, 3, 31, '2026-09-14 11:54:00', 'Yxgu6n3A93ucFFM', 'V00231'),
(232, 4, 32, '2026-09-12 12:12:00', 'JKWhKms3sluF0z4', 'V00232'),
(233, 5, 33, '2026-09-08 09:27:00', 'yAsLNkQsHz0FswD', 'V00233'),
(234, 6, 34, '2026-10-02 10:56:00', 'banql0x8o2ShGah', 'V00234'),
(235, 7, 35, '2026-09-15 11:53:00', 'JmiRYFIPdQHDzHb', 'V00235'),
(236, 3, 36, '2026-09-10 10:25:00', 'xBmIJN9hMk8RcN0', 'V00236'),
(237, 4, 37, '2026-09-05 12:51:00', 'Ixg54Xn37pPBcJ3', 'V00237'),
(238, 5, 38, '2026-09-02 11:30:00', '0g1u9EaHw3Aicj6', 'V00238'),
(239, 6, 39, '2026-10-01 11:09:00', 'QXkTcrxfJfCwUyh', 'V00239'),
(240, 7, 40, '2026-09-10 11:37:00', 'J3Nxdlpgi8wCz2I', 'V00240'),
(241, 3, 41, '2026-09-21 10:01:00', 'SMWGASnykkVcLiN', 'V00241'),
(242, 4, 42, '2026-09-19 10:39:00', 'lpuCKB9Z3IXpuow', 'V00242'),
(243, 5, 43, '2026-09-23 13:36:00', 'CdFMAIlfzfUSYlD', 'V00243'),
(244, 6, 44, '2026-09-28 13:19:00', 'aQ0WQ5HnzjRRJfl', 'V00244'),
(245, 7, 45, '2026-09-15 09:46:00', '1pyIvgy2jSL97Bq', 'V00245'),
(246, 3, 46, '2026-10-02 11:39:00', 'i5SGjhAXHNYZw8d', 'V00246'),
(247, 4, 47, '2026-09-09 11:19:00', 'ndJlWkR7EZmMocV', 'V00247'),
(248, 5, 48, '2026-10-02 10:05:00', 'itUnugIsWGD5FT3', 'V00248'),
(249, 6, 49, '2026-09-08 11:43:00', 'YrX922nv6HW2Ljy', 'V00249'),
(250, 7, 50, '2026-09-07 11:00:00', 'QGhJkowexhFZopR', 'V00250'),
(251, 3, 51, '2026-09-15 10:58:00', 'YlPad6CZFAMYivQ', 'V00251'),
(252, 4, 52, '2026-09-09 13:17:00', 'xE01e28souc6M8a', 'V00252'),
(253, 5, 53, '2026-09-24 11:34:00', 'AE8zgUrFpVg50Bv', 'V00253'),
(254, 6, 54, '2026-09-03 09:36:00', 'DXpbb0gv2xthgux', 'V00254'),
(255, 7, 55, '2026-10-01 09:09:00', 'DyWupZPtHKDMX3X', 'V00255'),
(256, 3, 56, '2026-09-19 10:01:00', 'AEcxk8UDl4OfjV7', 'V00256'),
(257, 4, 57, '2026-09-30 13:55:00', 'rZU7PNblKAYPTKx', 'V00257'),
(258, 5, 58, '2026-09-02 10:50:00', 'xqSLcLi4Xfd97S0', 'V00258'),
(259, 6, 59, '2026-09-23 13:04:00', 'W5KoNdxaEqIQI6w', 'V00259'),
(260, 7, 60, '2026-09-26 11:55:00', 'AIWzCsKx2tZB536', 'V00260'),
(261, 3, 61, '2026-09-10 13:29:00', '8zVsxQHtQ6u92Hy', 'V00261'),
(262, 4, 62, '2026-09-12 13:31:00', 'bkowOc6KuPhZqJx', 'V00262'),
(263, 5, 63, '2026-09-18 09:44:00', 'XvZFrAXGbtfEqvH', 'V00263'),
(264, 6, 64, '2026-09-11 09:34:00', 'Vr03HhOR0nuAoZB', 'V00264'),
(265, 7, 65, '2026-09-14 13:31:00', 'DszGGkfeTqOqcLm', 'V00265'),
(266, 3, 66, '2026-09-30 11:35:00', 'xqm8E73gFFURrL3', 'V00266'),
(267, 4, 67, '2026-09-15 10:57:00', 'xc1tJxBmEGnmv8G', 'V00267'),
(268, 5, 68, '2026-09-14 10:48:00', 'DZfK8nwySqRRnk8', 'V00268'),
(269, 6, 69, '2026-09-14 13:12:00', '8YYe5U7OFOi5REh', 'V00269'),
(270, 7, 70, '2026-09-17 13:46:00', 'jvci3EvrSuNKLkR', 'V00270'),
(271, 3, 71, '2026-09-26 11:07:00', 'NUDDbXRR3c9yQOW', 'V00271'),
(272, 4, 72, '2026-09-10 10:38:00', 'zWsohv0dGGAtTBt', 'V00272'),
(273, 5, 73, '2026-09-07 11:17:00', '7svBoYCME7Lx9m4', 'V00273'),
(274, 6, 74, '2026-09-15 13:13:00', 'PBfofBwWVHdTbvq', 'V00274'),
(275, 7, 75, '2026-09-04 12:08:00', 'RYGMRBBfjhim3eG', 'V00275'),
(276, 3, 76, '2026-09-09 13:41:00', 'g207UlTp1Kc18XQ', 'V00276'),
(277, 4, 77, '2026-09-25 12:44:00', 'ZBKt9DYQAH6VAMo', 'V00277'),
(278, 5, 78, '2026-09-17 11:55:00', '8jEFzOVbT5N2kSo', 'V00278'),
(279, 6, 79, '2026-09-21 12:24:00', '0W25rlf3iZ5RAQE', 'V00279'),
(280, 7, 80, '2026-09-30 09:51:00', 'yne3PnFC1UbrODO', 'V00280'),
(281, 3, 81, '2026-10-01 13:27:00', 'Hq77MR3qBHop0gB', 'V00281'),
(282, 4, 82, '2026-09-23 12:27:00', 'SfDKhEiFGOIT4u4', 'V00282'),
(283, 5, 83, '2026-09-02 13:06:00', 'ooaqHIwgEIlLWDJ', 'V00283'),
(284, 6, 84, '2026-09-14 13:37:00', 'ydJlOxD2AqHABBm', 'V00284'),
(285, 7, 85, '2026-10-01 12:47:00', 'ieEIZNhKMrDmhJp', 'V00285'),
(286, 3, 86, '2026-10-02 10:58:00', '2eN7xzD93K53EPU', 'V00286'),
(287, 4, 87, '2026-09-09 13:11:00', 'XHaziXFJe1w7JkO', 'V00287'),
(288, 5, 88, '2026-09-14 12:26:00', 'H0pZLWeKSq9FXpq', 'V00288'),
(289, 6, 89, '2026-09-30 09:39:00', 'n6fytNT4QPuIwEq', 'V00289'),
(290, 7, 90, '2026-09-05 13:50:00', 'SNMhZ9cXcXzsH0A', 'V00290'),
(291, 3, 91, '2026-09-26 13:36:00', 'ic03OsJE2WftJcg', 'V00291'),
(292, 4, 92, '2026-09-21 09:15:00', 'eCYXj4aUhVTG5Cq', 'V00292'),
(293, 5, 93, '2026-09-07 10:05:00', 'JUV7eORJP3LCRya', 'V00293'),
(294, 6, 94, '2026-09-05 13:19:00', 'qZEQqhrS4mKrd8F', 'V00294'),
(295, 7, 95, '2026-09-21 13:15:00', '6W8uVAhjMDBHkhE', 'V00295'),
(296, 3, 96, '2026-09-29 12:43:00', 'HNnbMsOIGzLk3cF', 'V00296'),
(297, 4, 97, '2026-09-21 10:46:00', 'OuT4kjdCul7ZK7M', 'V00297'),
(298, 5, 98, '2026-09-18 10:13:00', 'iFCJZD1cilG3imT', 'V00298'),
(299, 6, 99, '2026-09-15 12:13:00', '1OpKTsevzUjupgv', 'V00299'),
(300, 7, 100, '2026-09-04 09:43:00', 'HaH6zytPpiDwPg0', 'V00300'),
(301, 3, 101, '2026-10-03 12:45:00', 'AUxqCcOIOI7GGlB', 'V00301'),
(302, 4, 102, '2026-09-30 11:09:00', 'n7vt6y1u9GBxOY4', 'V00302'),
(303, 5, 103, '2026-09-02 11:20:00', 'EyA88zTeWVZOG0o', 'V00303'),
(304, 6, 104, '2026-09-09 09:29:00', 'elV9MQ4rTthPdCk', 'V00304'),
(305, 7, 105, '2026-09-29 13:41:00', 'W0bWgwqVmHDH62w', 'V00305'),
(306, 3, 106, '2026-09-24 09:17:00', 'aBqvCFgs6o8rSSS', 'V00306'),
(307, 4, 107, '2026-09-24 13:56:00', 'xSA0CV3R01FnDri', 'V00307'),
(308, 5, 108, '2026-09-03 11:40:00', 'Wwm62C58dDDrPcq', 'V00308'),
(309, 6, 109, '2026-09-03 09:11:00', 'ON86208jljuU4JF', 'V00309'),
(310, 7, 110, '2026-09-24 13:13:00', 'KgI4YXmGeUbb2CA', 'V00310'),
(311, 3, 111, '2026-09-18 13:49:00', 'tLdRcetuDTg5V6J', 'V00311'),
(312, 4, 112, '2026-09-02 12:14:00', 'ezN51JDMyPYrHT2', 'V00312'),
(313, 5, 113, '2026-09-04 09:06:00', '59AfCrHZL1YEkzN', 'V00313'),
(314, 6, 114, '2026-09-11 10:29:00', 'Z8I8iACkxbi537D', 'V00314'),
(315, 7, 115, '2026-10-02 10:17:00', '9jJzoNvWFlof5Ls', 'V00315'),
(316, 3, 116, '2026-09-07 11:11:00', 'Drx8kCVFwXKCHC6', 'V00316'),
(317, 4, 117, '2026-09-22 09:13:00', 'q3Fdv81YiwBq7KF', 'V00317'),
(318, 5, 118, '2026-09-16 11:58:00', 'oSUWtqxyzlUHyQU', 'V00318'),
(319, 6, 119, '2026-10-01 09:14:00', 'zECltYQntsWX6aQ', 'V00319'),
(320, 7, 120, '2026-09-08 10:51:00', 'eEp625PWEkEyrSj', 'V00320'),
(321, 3, 121, '2026-09-21 12:10:00', 'aB6vNutzRSKbHJW', 'V00321'),
(322, 4, 122, '2026-09-23 11:14:00', 'iuoku0n3ibCiPb6', 'V00322'),
(323, 5, 123, '2026-09-18 10:13:00', '0wzOR7gFU1a8aVZ', 'V00323'),
(324, 6, 124, '2026-09-08 10:43:00', '88uHPV22McfDenu', 'V00324'),
(325, 7, 125, '2026-09-15 11:54:00', 'FCymbt3fwyaz1P1', 'V00325'),
(326, 3, 126, '2026-09-21 11:10:00', 'eZSFV3vLOxn1U5O', 'V00326'),
(327, 4, 127, '2026-09-01 10:06:00', 'poEM55WocrI9y1k', 'V00327'),
(328, 5, 128, '2026-09-22 10:45:00', 'Kay1nQDhhCcvSVV', 'V00328'),
(329, 6, 129, '2026-09-29 10:51:00', 'lx0BzpZKHLCKDU3', 'V00329'),
(330, 7, 130, '2026-09-03 09:45:00', 'oPSCEJEKIRlNoc7', 'V00330'),
(331, 3, 131, '2026-09-16 13:26:00', '0B7LswVIdkgDUPy', 'V00331'),
(332, 4, 132, '2026-09-28 11:52:00', '8cb2O9P7JlfyD2X', 'V00332'),
(333, 5, 133, '2026-09-02 09:08:00', 'kDXCr9fZRebCWXq', 'V00333'),
(334, 6, 134, '2026-09-22 10:41:00', 'PdShCZEkgQXGPvq', 'V00334'),
(335, 7, 135, '2026-10-01 10:44:00', 'iSKqERZr2XynjoV', 'V00335'),
(336, 3, 136, '2026-09-30 13:50:00', '1ikMYLlT69wi1wh', 'V00336'),
(337, 4, 137, '2026-09-23 11:54:00', 'qRnPmSDDfF1CsAz', 'V00337'),
(338, 5, 138, '2026-09-09 11:34:00', 'oLD8gvGcLwPFAkc', 'V00338'),
(339, 6, 139, '2026-10-01 12:26:00', 'M5CcqNZAjidTlvt', 'V00339'),
(340, 7, 140, '2026-09-23 12:07:00', '3tdEklQRuX6sdmp', 'V00340'),
(341, 3, 141, '2026-09-10 09:47:00', 'f857sPS48FLXtFk', 'V00341'),
(342, 4, 142, '2026-10-03 09:48:00', 'KNaGGJ2nwoEd7Wb', 'V00342'),
(343, 5, 143, '2026-09-24 10:04:00', 'd461RuY0HCy0b1U', 'V00343'),
(344, 6, 144, '2026-09-24 12:48:00', 'IU9DVD0S6aEZU4r', 'V00344'),
(345, 7, 145, '2026-09-17 11:37:00', 'fTJwWiLDGgJiFSX', 'V00345'),
(346, 3, 146, '2026-09-02 11:10:00', 'Nva9o6YmIusjhKm', 'V00346'),
(347, 4, 147, '2026-09-19 09:44:00', 'YsepVmEmojoaUib', 'V00347'),
(348, 5, 148, '2026-09-24 09:49:00', 'zQ89kWtYVwEX8jr', 'V00348'),
(349, 6, 149, '2026-09-03 09:27:00', 'nGqrxgJsEt3R7Gn', 'V00349'),
(350, 7, 150, '2026-09-07 09:24:00', 'T3CwbSQ9LkcyT51', 'V00350'),
(351, 3, 151, '2026-09-02 10:51:00', 'UejzNI4WnRmpZ5g', 'V00351'),
(352, 4, 152, '2026-09-16 11:07:00', 'sVPm3FBnUD6d08H', 'V00352'),
(353, 5, 153, '2026-09-02 10:49:00', 'Hm0yCEZYjdlOkpF', 'V00353'),
(354, 6, 154, '2026-09-15 10:11:00', '504I0xlhVvuZLCj', 'V00354'),
(355, 7, 155, '2026-09-09 12:50:00', 'gZKRlefNctJxx8U', 'V00355'),
(356, 3, 156, '2026-09-28 12:31:00', 'mLf7cxSgZ0UEAkV', 'V00356'),
(357, 4, 157, '2026-09-24 13:49:00', 'c81NZOCJeyHo0nt', 'V00357'),
(358, 5, 158, '2026-09-19 13:36:00', 'KdCczpdXsRPr7As', 'V00358'),
(359, 6, 159, '2026-09-19 11:35:00', 'G2Hqz7s4ydXUPoQ', 'V00359'),
(360, 7, 160, '2026-09-24 12:08:00', 'vvUXaWtiWQeuNV8', 'V00360'),
(361, 3, 161, '2026-09-04 13:11:00', '5ndaXuzGle2ISX3', 'V00361'),
(362, 4, 162, '2026-09-03 12:30:00', 'ukshqs88UsY8Q6K', 'V00362'),
(363, 5, 163, '2026-09-17 12:08:00', 'zms8nkhRtRCXYVg', 'V00363'),
(364, 6, 164, '2026-12-01 08:37:00', 'valde268', 'V00364'),
(365, 7, 165, '2026-09-21 11:07:00', 'h5Yg4XfrONHRQVq', 'V00365'),
(366, 3, 166, '2026-09-21 12:31:00', 'Abd7664MybxZs1u', 'V00366'),
(367, 4, 167, '2026-09-21 09:44:00', 'hjlf4uUToJjq2Dg', 'V00367'),
(368, 5, 168, '2026-09-15 11:21:00', 'z9SslYWIS9M9yu0', 'V00368'),
(369, 6, 169, '2026-09-19 12:10:00', 'p2m8kIz9cAH8jl1', 'V00369'),
(370, 7, 170, '2026-09-10 13:45:00', '7EQsC1gBdt00KIM', 'V00370'),
(371, 3, 171, '2026-09-12 10:45:00', 'r9H5iCmt7o7Vr0V', 'V00371'),
(372, 4, 172, '2026-09-19 13:45:00', 'MJBUTY05cM2iBzD', 'V00372'),
(373, 5, 173, '2026-09-18 09:03:00', 'rvJEnrUz0Aw6DFU', 'V00373'),
(374, 6, 174, '2026-09-21 10:32:00', 'Fh0xCRQM5oGIQBN', 'V00374'),
(375, 7, 175, '2026-10-02 10:17:00', 'E6ArtV1oifWJTco', 'V00375'),
(376, 3, 176, '2026-09-08 11:36:00', 'dKBlFah0kTxTXxK', 'V00376'),
(377, 4, 177, '2026-09-28 10:57:00', 'EMip66asLqmPOlx', 'V00377'),
(378, 5, 178, '2026-09-08 12:53:00', 'KtuPwg8Vq9okAid', 'V00378'),
(379, 6, 179, '2026-09-18 10:15:00', 'MSujDbNrTqUkn9s', 'V00379'),
(380, 7, 180, '2026-09-12 10:44:00', 'Zi4IjTfWwKAfvqE', 'V00380'),
(381, 3, 181, '2026-09-22 09:31:00', 'kEIQa09SVrVsn28', 'V00381'),
(382, 4, 182, '2026-09-15 13:17:00', 'h6c3R2BLz6vdQ56', 'V00382'),
(383, 5, 183, '2026-09-17 10:16:00', 'yCfcVsFl7EmKHei', 'V00383'),
(384, 6, 184, '2026-09-03 11:38:00', 'esVFOO8CzC8xi6Q', 'V00384'),
(385, 7, 185, '2026-10-01 12:40:00', '01prvSmfJKqJaKk', 'V00385'),
(386, 3, 186, '2026-09-05 13:51:00', 'AaCb1g4NqbrOth9', 'V00386'),
(387, 4, 187, '2026-09-21 11:52:00', '4yewg0vggmxD0ll', 'V00387'),
(388, 5, 188, '2026-10-01 11:33:00', 'CeqQpDeE8i0fGrh', 'V00388'),
(389, 6, 189, '2026-09-02 09:37:00', 'R0aPuOLpbhJvVGz', 'V00389'),
(390, 7, 190, '2026-09-05 13:22:00', '3dZBgzINZ4MLKvP', 'V00390'),
(391, 3, 191, '2026-10-01 11:59:00', 'Bm6ZVaiZDWoB4Jr', 'V00391'),
(392, 4, 192, '2026-09-18 11:18:00', 'iX8qQCcakIF0c7L', 'V00392'),
(393, 5, 193, '2026-09-11 12:42:00', '6GeA7vU7eRybyXF', 'V00393'),
(394, 6, 194, '2026-10-03 11:54:00', 'aHNFMjXfK6uSMcA', 'V00394'),
(395, 7, 195, '2026-10-03 11:13:00', 'ZQLadeMk2YzpX3J', 'V00395'),
(396, 3, 196, '2026-09-03 09:27:00', 'BbtDqQWsjvEvxlt', 'V00396'),
(397, 4, 197, '2026-09-23 10:07:00', 'Vd4GyZtyisHHrcB', 'V00397'),
(398, 5, 198, '2026-09-22 13:01:00', 'Qc4loyCkenvmLkV', 'V00398'),
(399, 6, 199, '2026-09-01 09:11:00', 'u3M2zdgBGxwCt6r', 'V00399'),
(400, 7, 200, '2026-09-09 13:50:00', 'uIX6OyPFVpXTcJv', 'V00400'),
(401, 3, 1, '2026-09-02 12:45:00', 'Zvb7zeJbwqMcLbv', 'V00401'),
(402, 4, 2, '2026-09-19 11:35:00', 'SIbXbanglNJwRiU', 'V00402'),
(403, 5, 3, '2026-09-18 10:29:00', 'LiSni4phVxdqja5', 'V00403'),
(404, 6, 4, '2026-09-18 13:57:00', '67cTZU1Bl1ao5J4', 'V00404'),
(405, 7, 5, '2026-09-29 12:45:00', 'fWoaaKDI7VwC47R', 'V00405'),
(406, 3, 6, '2026-09-08 10:32:00', 'Iuq4WqlnRKYQe3z', 'V00406'),
(407, 4, 7, '2026-09-16 11:05:00', 'N7EYMuevZSJQhOt', 'V00407'),
(408, 5, 8, '2026-09-23 13:32:00', 'ioQHlUITRY5C9Km', 'V00408'),
(409, 6, 9, '2026-09-05 09:17:00', 'CkktHADN3BvTxjO', 'V00409'),
(410, 7, 10, '2026-09-15 10:50:00', 'gLqJIDO36zuhstA', 'V00410'),
(411, 3, 11, '2026-09-12 12:35:00', 'i10QmkRLehdo4HV', 'V00411'),
(412, 4, 12, '2026-09-11 11:24:00', 'M4DHfB2diy6Rafg', 'V00412'),
(413, 5, 13, '2026-09-16 09:56:00', 'K7RAKdDJz2irZPd', 'V00413'),
(414, 6, 14, '2026-09-03 10:13:00', 'i25RzuSE7xL52en', 'V00414'),
(415, 7, 15, '2026-09-12 13:21:00', 'OKp3K9wkEpiNcCu', 'V00415'),
(416, 3, 16, '2026-09-10 11:50:00', 'zYTl17UBaKWUxfO', 'V00416'),
(417, 4, 17, '2026-09-01 12:27:00', 's0t3LTOvpNuJ370', 'V00417'),
(418, 5, 18, '2026-09-01 12:16:00', 'dKxlRVaKOVAlAyY', 'V00418'),
(419, 6, 19, '2026-09-18 13:48:00', 'pti1ZhtfKqJk3DS', 'V00419'),
(420, 7, 20, '2026-09-28 11:53:00', 'Gvjs1K9NRzrLvjO', 'V00420'),
(421, 3, 21, '2026-09-29 12:05:00', 'YddqOwTlONDZkue', 'V00421'),
(422, 4, 22, '2026-09-15 10:47:00', 'oFQCGyvoUZTzDGa', 'V00422'),
(423, 5, 23, '2026-09-03 11:38:00', 'AMp81TyjqLKVPGL', 'V00423'),
(424, 6, 24, '2026-09-16 11:05:00', '3gGvIW4FV9LxZHq', 'V00424'),
(425, 7, 25, '2026-09-17 13:44:00', 'orzoQdvVjXfygSX', 'V00425'),
(426, 3, 26, '2026-09-08 13:01:00', 'x5IxeLjpd7ZZoo4', 'V00426'),
(427, 4, 27, '2026-09-24 12:12:00', 'nina6nxNOuuGX4H', 'V00427'),
(428, 5, 28, '2026-09-12 10:03:00', 'ntWHFA1Bi9Y1ftk', 'V00428'),
(429, 6, 29, '2026-09-30 09:05:00', 'kd2CBh3UA8LYWeY', 'V00429'),
(430, 7, 30, '2026-09-08 09:06:00', 'zXCty6QKdzFQ9HZ', 'V00430'),
(431, 3, 31, '2026-09-01 09:25:00', 'm56r3RrDnqjCpsx', 'V00431'),
(432, 4, 32, '2026-09-03 09:10:00', 'KSsf7Xtl21k4j5p', 'V00432'),
(433, 5, 33, '2026-10-02 10:51:00', 'ZhUQgMzR4EvUbZJ', 'V00433'),
(434, 6, 34, '2026-09-12 11:14:00', 'BqWo5cG8xfkSbOX', 'V00434'),
(435, 7, 35, '2026-09-03 12:56:00', 'V6lKnoVlV9OTgsN', 'V00435'),
(436, 3, 36, '2026-09-21 11:34:00', 'xsmwSv9Duz09VXD', 'V00436'),
(437, 4, 37, '2026-09-22 11:20:00', 'EprS3Mz5sSJwy2B', 'V00437'),
(438, 5, 38, '2026-09-22 12:26:00', 'gCxquRbO9gyp1NZ', 'V00438'),
(439, 6, 39, '2026-09-15 09:00:00', 'wYMgTVpJcZ3w6Xt', 'V00439'),
(440, 7, 40, '2026-09-12 12:21:00', 'IStgOPTl5KwTL6I', 'V00440'),
(441, 3, 41, '2026-10-03 13:41:00', 's9hoBVKBJvBWM28', 'V00441'),
(442, 4, 42, '2026-10-03 13:26:00', '63LZJwTqOAE64gN', 'V00442'),
(443, 5, 43, '2026-09-28 12:58:00', 'svAKHzMUs0CUTF0', 'V00443'),
(444, 6, 44, '2026-09-12 11:23:00', 'DGoAL5Xh9Xa1MkM', 'V00444'),
(445, 7, 45, '2026-10-02 09:05:00', 'xVz7zRp1nRKBhBw', 'V00445'),
(446, 3, 46, '2026-09-16 10:02:00', 'X1zgUawvAtjvsI3', 'V00446'),
(447, 4, 47, '2026-09-04 11:22:00', 'tSWdaD2pR545lCn', 'V00447'),
(448, 5, 48, '2026-09-26 12:56:00', 'p5MoCiwghatCbHK', 'V00448'),
(449, 6, 49, '2026-10-02 09:37:00', '8GzNDrRgBIAXrz2', 'V00449'),
(450, 7, 50, '2026-09-10 12:34:00', 'P75bTK6j2UvzMB6', 'V00450'),
(451, 3, 51, '2026-09-19 09:38:00', 'xf6NpshRrMo7UYD', 'V00451'),
(452, 4, 52, '2026-09-30 10:27:00', 'oW1jqpEnELtibSa', 'V00452'),
(453, 5, 53, '2026-09-21 10:08:00', '4XbtjeL2JXY4UsR', 'V00453'),
(454, 6, 54, '2026-10-03 10:05:00', 'Hqsdkk6XUIKpno3', 'V00454'),
(455, 7, 55, '2026-10-01 13:23:00', 'M4qemAVd7nUrscz', 'V00455'),
(456, 3, 56, '2026-09-10 10:47:00', '5xvzrt00mDlz6WF', 'V00456'),
(457, 4, 57, '2026-09-26 12:34:00', 'Kg6GVbhddd82foU', 'V00457'),
(458, 5, 58, '2026-09-09 11:26:00', 'KlMBZ7YuF3M3WKR', 'V00458'),
(459, 6, 59, '2026-09-02 10:26:00', 'D4hSmL5wXYAD5Qq', 'V00459'),
(460, 7, 60, '2026-09-28 13:46:00', 'ZraLv7TrFeHCQ4L', 'V00460'),
(461, 3, 61, '2026-09-21 11:11:00', 'h7PzO5BTJJI43M4', 'V00461'),
(462, 4, 62, '2026-09-25 09:36:00', 'AWKgPm4eKMiMfg9', 'V00462'),
(463, 5, 63, '2026-09-26 09:06:00', 'GlBGivTOFfBSwtW', 'V00463'),
(464, 6, 64, '2026-09-18 13:44:00', 'q0VGoSjxmjqSJhv', 'V00464'),
(465, 7, 65, '2026-09-26 12:13:00', '60B1TSipXk53327', 'V00465'),
(466, 3, 66, '2026-09-25 10:25:00', 'LbuuomJpo1jQPNz', 'V00466'),
(467, 4, 67, '2026-09-18 09:12:00', '8IT4qadSV1WiDhe', 'V00467'),
(468, 5, 68, '2026-09-21 09:04:00', 'GT4RL5rDwmCx3tW', 'V00468'),
(469, 6, 69, '2026-09-11 13:45:00', 'ymDuSRbXcEhFOBC', 'V00469'),
(470, 7, 70, '2026-09-23 10:55:00', '9FFrGUUZpq8vjoo', 'V00470'),
(471, 3, 71, '2026-09-02 09:15:00', '4W7lJ3d8zfy8PvM', 'V00471'),
(472, 4, 72, '2026-09-05 10:46:00', 'u6wubu8GwkPJk2a', 'V00472'),
(473, 5, 73, '2026-09-22 10:50:00', 'jwedaStaeyIfrwY', 'V00473'),
(474, 6, 74, '2026-09-21 11:06:00', '8HKDRcRtDlPcX7k', 'V00474'),
(475, 7, 75, '2026-09-10 09:55:00', 'RMvytCHekcIc051', 'V00475'),
(476, 3, 76, '2026-09-22 11:58:00', '3Vi20LUBjFaZw3k', 'V00476'),
(477, 4, 77, '2026-09-17 10:03:00', '9dr5ty33A9dUqSe', 'V00477'),
(478, 5, 78, '2026-09-25 10:50:00', 'pDDH6q9tToRK0H8', 'V00478'),
(479, 6, 79, '2026-09-23 11:15:00', 'H152OyKnYQzIwmb', 'V00479'),
(480, 7, 80, '2026-09-10 10:53:00', 'iInADfZoTWZQmvh', 'V00480'),
(481, 3, 81, '2026-09-04 09:43:00', 'DSg57gQnpkOruDm', 'V00481'),
(482, 4, 82, '2026-09-26 12:22:00', 'FWMs2WpNBpxZK98', 'V00482'),
(483, 5, 83, '2026-09-26 10:45:00', 'kJ4SGiPBm2brRa6', 'V00483'),
(484, 6, 84, '2026-09-16 12:02:00', 's1GuWRUC7n2RSfZ', 'V00484'),
(485, 7, 85, '2026-10-03 11:09:00', 'rMh2YK0SbWuZB31', 'V00485'),
(486, 3, 86, '2026-09-28 10:46:00', 'TwqisepMoIZ5mOm', 'V00486'),
(487, 4, 87, '2026-09-12 12:06:00', '4nBN3bn71he8dwz', 'V00487'),
(488, 5, 88, '2026-09-26 13:52:00', 'j7CIWkrrHAwppJX', 'V00488'),
(489, 6, 89, '2026-09-08 13:56:00', 'DEjyhMa5fEP0733', 'V00489'),
(490, 7, 90, '2026-09-14 13:52:00', 'DVOayoSQFcmi0pZ', 'V00490'),
(491, 3, 91, '2026-09-14 09:40:00', 'C1vlsS94kLFBHse', 'V00491'),
(492, 4, 92, '2026-09-21 10:31:00', 'SAjgqNhO53R1jLz', 'V00492'),
(493, 5, 93, '2026-09-28 09:03:00', 'oSG9lz1nEeLdPZg', 'V00493'),
(494, 6, 94, '2026-09-03 09:54:00', 'LohuPT14EqdQMun', 'V00494'),
(495, 7, 95, '2026-09-03 12:43:00', 'icHOiUTnGNjevSJ', 'V00495'),
(496, 3, 96, '2026-09-01 10:42:00', 'VrV5Jr6VC8G7GPi', 'V00496'),
(497, 4, 97, '2026-09-03 13:26:00', 'nh6bkA4VkkaeeAR', 'V00497'),
(498, 5, 98, '2026-09-17 10:08:00', 'qQUdtQR9Hy60hnS', 'V00498'),
(499, 6, 99, '2026-09-19 10:55:00', 'oydXnkQJWiyg0gG', 'V00499'),
(500, 7, 100, '2026-09-24 09:01:00', '4SauDqAupiVSQAq', 'V00500'),
(501, 3, 101, '2026-09-18 09:03:00', 'bql0xBX1resoIu8', 'V00501'),
(502, 4, 102, '2026-09-12 09:23:00', 'OcRkTww6J78fdTz', 'V00502'),
(503, 5, 103, '2026-10-02 11:46:00', 'pZNjgyquOMFupbr', 'V00503'),
(504, 6, 104, '2026-09-16 11:31:00', '4aNmRKP1wGbgG6X', 'V00504'),
(505, 7, 105, '2026-09-12 13:51:00', 's5ZnwnQmwDdqWkW', 'V00505'),
(506, 3, 106, '2026-09-08 12:19:00', 'HCVs3SXPXVOzMwB', 'V00506'),
(507, 4, 107, '2026-09-24 13:14:00', '5xaZ2UtK8u7PrS4', 'V00507'),
(508, 5, 108, '2026-09-21 09:12:00', 'ceZCPksMzRdQsMC', 'V00508'),
(509, 6, 109, '2026-09-21 10:08:00', 'FV4fxXqcfdslGJh', 'V00509'),
(510, 7, 110, '2026-09-09 09:00:00', '5bslzqB4IR3yh1R', 'V00510'),
(511, 3, 111, '2026-09-18 10:19:00', 'Sgp8KUz0FnYxwe0', 'V00511'),
(512, 4, 112, '2026-09-04 11:54:00', '3J3SHfvMTayiu4m', 'V00512'),
(513, 5, 113, '2026-09-24 09:15:00', 'z4zEXw4U8SCvT1U', 'V00513'),
(514, 6, 114, '2026-09-22 10:42:00', 'hRYgzEDFF4g1qTb', 'V00514'),
(515, 7, 115, '2026-09-21 09:15:00', '3BNqhM3lEdZbU4T', 'V00515'),
(516, 3, 116, '2026-09-15 12:04:00', 'mpKBQwxfnUMxPFB', 'V00516'),
(517, 4, 117, '2026-09-11 13:58:00', 'wOyd2MHMVUFhcrR', 'V00517'),
(518, 5, 118, '2026-09-08 11:48:00', 'TM2ts5wUQj9rbnG', 'V00518'),
(519, 6, 119, '2026-09-15 11:52:00', '5R8WeO3Y9opWCom', 'V00519'),
(520, 7, 120, '2026-09-25 10:22:00', 'NtDclJDoKwJ5DJT', 'V00520'),
(521, 3, 121, '2026-09-23 10:01:00', 'XDbmxwPA8oWr2WE', 'V00521'),
(522, 4, 122, '2026-09-10 13:25:00', 'KrnZxqqncB1BtIr', 'V00522'),
(523, 5, 123, '2026-10-02 13:46:00', 'YbgwDxTgozY8851', 'V00523'),
(524, 6, 124, '2026-09-07 12:41:00', 'QVA7LX7saB4JHYs', 'V00524'),
(525, 7, 125, '2026-09-26 12:16:00', 'IP6wzglaxwcOFJ2', 'V00525'),
(526, 3, 126, '2026-09-17 13:19:00', 'TUHysrH0bOmZyVa', 'V00526'),
(527, 4, 127, '2026-10-03 10:09:00', 'qDg3LwGcQPOSOaW', 'V00527'),
(528, 5, 128, '2026-09-08 13:56:00', '0enYfFoJUJHoiVi', 'V00528'),
(529, 6, 129, '2026-09-24 11:07:00', 'dnvMoRW9prnRSB0', 'V00529'),
(530, 7, 130, '2026-09-28 09:40:00', 'CN9BpE4jcIAdmhq', 'V00530'),
(531, 3, 131, '2026-09-18 09:25:00', 'AaplFeoVORsz5FR', 'V00531'),
(532, 4, 132, '2026-09-24 10:21:00', 'HON28r31bG472VL', 'V00532'),
(533, 5, 133, '2026-09-16 10:07:00', 'nEvEZPirpaT53S7', 'V00533'),
(534, 6, 134, '2026-10-03 10:21:00', 'ZzNEzuFRBHbSuU6', 'V00534'),
(535, 7, 135, '2026-09-11 13:30:00', 'BjCUZfo5gFDcMzG', 'V00535'),
(536, 3, 136, '2026-09-10 12:13:00', 'm7AjvaQnr0O9Mem', 'V00536'),
(537, 4, 137, '2026-09-08 10:44:00', 'lQ3dTyKv1n1ydDH', 'V00537'),
(538, 5, 138, '2026-09-03 13:32:00', 'rF1rRsDr4aFBvMm', 'V00538'),
(539, 6, 139, '2026-09-23 10:38:00', 'DVp4tlseB6AGeDy', 'V00539'),
(540, 7, 140, '2026-09-25 12:58:00', '7fP7puaFNUSkN5J', 'V00540'),
(541, 3, 141, '2026-09-09 13:07:00', 'cmgR9mxod3FXyCb', 'V00541'),
(542, 4, 142, '2026-09-03 09:32:00', 'pJ9Gx5wU5UqvmAo', 'V00542'),
(543, 5, 143, '2026-09-04 13:42:00', '8PUlZCXkDJDiOuy', 'V00543'),
(544, 6, 144, '2026-09-08 13:41:00', 'XZ9XFIBdSKItkVU', 'V00544'),
(545, 7, 145, '2026-09-12 10:23:00', 'Evz7iYBnw5IHErD', 'V00545'),
(546, 3, 146, '2026-09-25 13:00:00', 'F5MNSqZzPW0bEK7', 'V00546'),
(547, 4, 147, '2026-09-19 10:20:00', 'WJ6wUSsez1gSYHo', 'V00547'),
(548, 5, 148, '2026-10-02 13:33:00', 'wWEQFYgBgnHAY3j', 'V00548'),
(549, 6, 149, '2026-09-02 12:24:00', '9MV1xkderC4Yi3m', 'V00549'),
(550, 7, 150, '2026-09-08 12:54:00', '2D1Ocv1u6BzLBgM', 'V00550'),
(551, 3, 151, '2026-10-01 09:17:00', '4FQPA6qnXCn8R5v', 'V00551'),
(552, 4, 152, '2026-09-10 09:29:00', 'gdmCK4bjFwtZH5w', 'V00552'),
(553, 5, 153, '2026-09-17 13:44:00', '8pEkARvx1mqVZGz', 'V00553'),
(554, 6, 154, '2026-09-29 10:00:00', 'vNCF706bNTb3djm', 'V00554'),
(555, 7, 155, '2026-09-03 11:48:00', 'jSzLqb9ZbZHgdIs', 'V00555'),
(556, 3, 156, '2026-09-07 12:40:00', 'bJHHbvHBeEK3eVh', 'V00556'),
(557, 4, 157, '2026-09-12 12:51:00', 'ex1FRiDKHZkWEJU', 'V00557'),
(558, 5, 158, '2026-09-24 12:23:00', 'diff40LvmBj5ySk', 'V00558'),
(559, 6, 159, '2026-10-03 12:02:00', 'aqpb1UMEOSuYy2P', 'V00559'),
(560, 7, 160, '2026-09-05 13:00:00', 'DeYBNDeBDqZEdRJ', 'V00560'),
(561, 3, 161, '2026-09-15 10:43:00', 'q0iRkZtHDAiWflP', 'V00561'),
(562, 4, 162, '2026-09-19 11:23:00', 'DLAEXN9W2Bjp953', 'V00562'),
(563, 5, 163, '2026-09-22 09:12:00', 'x6fZPwTyN9X9ouf', 'V00563'),
(564, 6, 164, '2026-09-01 11:25:00', 'oeZi8ANggazcpHx', 'V00564'),
(565, 7, 165, '2026-09-11 13:33:00', 'BzoWfPf9HJozNxt', 'V00565'),
(566, 3, 166, '2026-09-07 11:44:00', 'pQ7bxYC8JBAjNfq', 'V00566'),
(567, 4, 167, '2026-09-30 12:34:00', 'Mh1JhUZtDxzC07U', 'V00567'),
(568, 5, 168, '2026-09-24 10:56:00', 'ItapMROrVnaY4R0', 'V00568'),
(569, 6, 169, '2026-09-09 12:57:00', 'pBdE5xaOryGWpx7', 'V00569'),
(570, 7, 170, '2026-09-05 11:34:00', 'yFLbHLkewd44dtU', 'V00570'),
(571, 3, 171, '2026-09-18 09:59:00', '4v9U3vJhU584dLC', 'V00571'),
(572, 4, 172, '2026-09-14 11:46:00', 'yLZ6R8PyXKmYVeR', 'V00572'),
(573, 5, 173, '2026-10-03 13:36:00', 'SxcunJaVINlU0GM', 'V00573'),
(574, 6, 174, '2026-09-01 12:31:00', 'MuM4qP4HNDfP6pK', 'V00574'),
(575, 7, 175, '2026-09-24 11:16:00', 'nljywcVt9gKByOR', 'V00575'),
(576, 3, 176, '2026-09-15 11:10:00', 'e7WKK1KCMc2DEUd', 'V00576'),
(577, 4, 177, '2026-09-09 11:32:00', 'v4hZe9JKo0FFnNT', 'V00577'),
(578, 5, 178, '2026-10-03 09:05:00', 'waN84DqeodcAUSq', 'V00578'),
(579, 6, 179, '2026-09-14 10:06:00', 'fLEhmTO8wYCfLtl', 'V00579'),
(580, 7, 180, '2026-09-07 11:32:00', 'TY7NZAZIONru6it', 'V00580'),
(581, 3, 181, '2026-09-29 12:02:00', 'xlH6l0Xi2PmJP5N', 'V00581'),
(582, 4, 182, '2026-09-07 12:37:00', '3bkKcvVsX5fFjmA', 'V00582'),
(583, 5, 183, '2026-09-21 11:21:00', 'Cc1MRJuI7N5Yx7S', 'V00583'),
(584, 6, 184, '2026-09-24 09:33:00', 'u49k2f1f927QXN0', 'V00584'),
(585, 7, 185, '2026-09-05 12:30:00', 'THXa6DCfmq0VV0j', 'V00585'),
(586, 3, 186, '2026-09-19 10:53:00', 'wjP650PhgA6SL4X', 'V00586'),
(587, 4, 187, '2026-09-21 09:43:00', 'FHKwXxtsPKAoYbH', 'V00587'),
(588, 5, 188, '2026-09-23 12:12:00', 'KMGZNYTDxbKKn1L', 'V00588'),
(589, 6, 189, '2026-10-02 12:44:00', 'MIJW4ObrYXjmZ6K', 'V00589'),
(590, 7, 190, '2026-09-16 12:40:00', 'ZtNYmB2NEmNETNf', 'V00590'),
(591, 3, 191, '2026-09-18 11:48:00', '9KPsEdVOITPKUZB', 'V00591'),
(592, 4, 192, '2026-10-02 11:07:00', 'diPizUCIoBQQgzP', 'V00592'),
(593, 5, 193, '2026-09-08 09:58:00', 'rh26QLNqUpEMlpq', 'V00593'),
(594, 6, 194, '2026-09-14 11:39:00', 'E52ecmnYNXndROV', 'V00594'),
(595, 7, 195, '2026-09-21 11:27:00', '2TasMlsr1iJcz8B', 'V00595'),
(596, 3, 196, '2026-09-19 10:25:00', '4xn9X5bpNeBplst', 'V00596'),
(597, 4, 197, '2026-09-16 09:38:00', 'Ys8z2kFR8N5mxWk', 'V00597'),
(598, 5, 198, '2026-09-08 09:16:00', '92ICF8TDaMH6SM7', 'V00598'),
(599, 6, 199, '2026-10-02 09:51:00', 'QnrUhv0nvVQ60sX', 'V00599'),
(600, 7, 200, '2026-09-21 09:21:00', 'UzU324MnZGIItQ2', 'V00600'),
(601, 3, 1, '2026-09-09 12:56:00', 'h63NXwJ3jUzCrJs', 'V00601'),
(602, 4, 2, '2026-09-02 13:21:00', 'XXj7wugZzwYDMq2', 'V00602'),
(603, 5, 3, '2026-09-05 11:20:00', 'y9jIK5QxhCtcl30', 'V00603'),
(604, 6, 4, '2026-09-26 10:00:00', 'nOjDj64b86LfbzG', 'V00604'),
(605, 7, 5, '2026-09-01 12:12:00', 'NUVTeM0IVRbtZby', 'V00605'),
(606, 3, 6, '2026-09-17 13:42:00', 'uN9scNYup8SuJJj', 'V00606'),
(607, 4, 7, '2026-09-08 13:13:00', 'mjMP4fVYpNUBE8C', 'V00607'),
(608, 5, 8, '2026-09-21 10:11:00', '5cekzaQPgBwEzCa', 'V00608'),
(609, 6, 9, '2026-09-22 10:37:00', 'lxEe8ZbFwi2Cy1i', 'V00609'),
(610, 7, 10, '2026-09-07 09:22:00', 'jPNVwwKG1kIecoo', 'V00610'),
(611, 3, 11, '2026-09-26 13:20:00', 'mAxlHiRSjwbQGr5', 'V00611'),
(612, 4, 12, '2026-09-22 11:06:00', 'xB1Aa0iUmeeEy00', 'V00612'),
(613, 5, 13, '2026-09-01 12:24:00', 'Xpocf38lxsse0xi', 'V00613'),
(614, 6, 14, '2026-10-03 13:29:00', '5iHRZQF6l5nFPB7', 'V00614'),
(615, 7, 15, '2026-09-12 12:18:00', '0hykI5oKFOxKwuE', 'V00615'),
(616, 3, 16, '2026-10-01 12:29:00', 'xNT8gqrIJtKsiRI', 'V00616'),
(617, 4, 17, '2026-09-24 12:52:00', 'MQCVG8my3w7PnPK', 'V00617'),
(618, 5, 18, '2026-10-02 13:02:00', '0SiRnreTzP5aRWx', 'V00618'),
(619, 6, 19, '2026-09-09 12:31:00', 'iDx5Ixdq1SUD76x', 'V00619'),
(620, 7, 20, '2026-09-28 09:46:00', 'zklb2MWjjJNzdSL', 'V00620'),
(621, 3, 21, '2026-09-11 13:37:00', 'qmcpiob200oGs2J', 'V00621'),
(622, 4, 22, '2026-09-09 09:01:00', 'oYdA1Mxv4GSDmSm', 'V00622'),
(623, 5, 23, '2026-09-23 11:48:00', 'vU2ADlQNtLBHTYQ', 'V00623'),
(624, 6, 24, '2026-09-26 12:25:00', 'wF6qfstrJhuzSMY', 'V00624'),
(625, 7, 25, '2026-09-24 12:54:00', 'dXXjpONGtEPqGkB', 'V00625'),
(626, 3, 26, '2026-09-12 13:12:00', '6KT7LJeimh07ajG', 'V00626'),
(627, 4, 27, '2026-09-03 10:41:00', 'mol2KWXOVBvWTK2', 'V00627'),
(628, 5, 28, '2026-09-30 09:25:00', 'wwOhqUoo5w99fdw', 'V00628'),
(629, 6, 29, '2026-09-18 11:18:00', 'cFekdDJEHqopxEb', 'V00629'),
(630, 7, 30, '2026-09-15 10:07:00', 'MOe0yhrzShcUyxF', 'V00630'),
(631, 3, 31, '2026-09-09 10:02:00', 'VlgVCwzNEhnS3t9', 'V00631'),
(632, 4, 32, '2026-09-26 10:30:00', 'AsLaLN52crbO7yl', 'V00632'),
(633, 5, 33, '2026-09-04 12:10:00', 'wSsWPwblazDuDCs', 'V00633'),
(634, 6, 34, '2026-09-09 11:03:00', 'eRKXhlKYeZvyhjV', 'V00634'),
(635, 7, 35, '2026-10-03 09:33:00', 'GucUveYLwVWU75N', 'V00635'),
(636, 3, 36, '2026-09-22 10:26:00', 'ufXpvA0qiVgwgAa', 'V00636'),
(637, 4, 37, '2026-09-22 13:16:00', 'EVXu9HbxTDQrTxI', 'V00637'),
(638, 5, 38, '2026-09-07 11:44:00', 'OqqLb2bjHGSsVYF', 'V00638'),
(639, 6, 39, '2026-09-16 13:27:00', 'xfPBbbaLlfciQb4', 'V00639'),
(640, 7, 40, '2026-10-01 12:36:00', 'xBSnd22mJXZENGg', 'V00640'),
(641, 3, 41, '2026-09-01 11:33:00', 'FG4BaKbmihQB2BY', 'V00641'),
(642, 4, 42, '2026-09-07 13:08:00', 'o53gzuJnLXEGBH4', 'V00642'),
(643, 5, 43, '2026-09-01 10:33:00', '9qt5wT798ERFs7f', 'V00643'),
(644, 6, 44, '2026-09-03 13:52:00', 'FoGT7QUaIkYiGeZ', 'V00644'),
(645, 7, 45, '2026-09-02 10:41:00', '72VLhnRfHZ8Cnu5', 'V00645'),
(646, 3, 46, '2026-09-28 12:47:00', 'vaMjxitqZO73u5L', 'V00646'),
(647, 4, 47, '2026-09-09 11:10:00', 'mnOewzgLjzy96ao', 'V00647'),
(648, 5, 48, '2026-09-04 13:59:00', 'icF4XZwpom2kFH5', 'V00648'),
(649, 6, 49, '2026-09-10 12:24:00', 'Eqyf0kGxMuwMkae', 'V00649'),
(650, 7, 50, '2026-09-23 09:46:00', 'zYctLA4gpcdiuA3', 'V00650'),
(651, 3, 51, '2026-09-16 11:39:00', 'iEWP7Y6Fq8qtkdi', 'V00651'),
(652, 4, 52, '2026-10-03 12:59:00', 'lL7qiOkSTLlGknZ', 'V00652'),
(653, 5, 53, '2026-09-24 10:35:00', 'IRS6hHcytKGVFpN', 'V00653'),
(654, 6, 54, '2026-09-18 11:34:00', 'nrjJzoM1FjzF2Fr', 'V00654'),
(655, 7, 55, '2026-09-01 10:49:00', 'LcLHNRsFrMmlpkW', 'V00655'),
(656, 3, 56, '2026-09-26 12:40:00', 'Gcrd0aAHzIR2cT5', 'V00656'),
(657, 4, 57, '2026-09-15 13:59:00', 'NjzBt4lsyO26roU', 'V00657'),
(658, 5, 58, '2026-09-16 10:51:00', 'PVdJ4I0dZBMZF6u', 'V00658'),
(659, 6, 59, '2026-09-03 12:27:00', '60NMXAO1y6OMWay', 'V00659'),
(660, 7, 60, '2026-09-12 10:30:00', '9SdZtNnWr4DZoUj', 'V00660'),
(661, 3, 61, '2026-09-08 10:56:00', 'SqCrG2ZBwtfmkgl', 'V00661'),
(662, 4, 62, '2026-09-07 10:06:00', 'CLLYvRNzSbYN0QL', 'V00662'),
(663, 5, 63, '2026-09-16 09:02:00', 'HGLMSg3BLBk6pIh', 'V00663'),
(664, 6, 64, '2026-09-15 09:15:00', 'C92udtW6Igzq4bI', 'V00664'),
(665, 7, 65, '2026-10-02 11:46:00', 'zKHYs28vPREdhSU', 'V00665'),
(666, 3, 66, '2026-09-17 13:38:00', 'QnA3Jl8SXIqk4Mv', 'V00666'),
(667, 4, 67, '2026-09-15 12:34:00', 'zzXRXEVmZVC6GhM', 'V00667'),
(668, 5, 68, '2026-09-30 13:34:00', '2SpCXeqZoRqXKuS', 'V00668'),
(669, 6, 69, '2026-09-15 10:21:00', 'vaZIS6YDtYud4Sq', 'V00669'),
(670, 7, 70, '2026-09-08 11:26:00', 'gHqDwJmDuE1ezWe', 'V00670'),
(671, 3, 71, '2026-09-17 13:52:00', '1mkIKnVgnNnQpIm', 'V00671'),
(672, 4, 72, '2026-10-02 10:26:00', '2Zf9tHTRgo7aLlw', 'V00672'),
(673, 5, 73, '2026-09-28 12:42:00', 'stRkezSCKpswjjs', 'V00673'),
(674, 6, 74, '2026-09-21 09:33:00', 'BEx5KH7hqdR4AtP', 'V00674'),
(675, 7, 75, '2026-09-26 12:32:00', 'J1iZimn6OB28DGT', 'V00675'),
(676, 3, 76, '2026-09-28 12:44:00', 'Cg9ZlhM4npGGKap', 'V00676'),
(677, 4, 77, '2026-09-02 09:31:00', 'HQcjXMUYIWu9jVt', 'V00677'),
(678, 5, 78, '2026-09-01 10:31:00', 'azzTQrYrOU5BrDh', 'V00678'),
(679, 6, 79, '2026-09-16 10:20:00', 'mG9ZWbEe6IJ7y8r', 'V00679'),
(680, 7, 80, '2026-09-17 13:23:00', 'JSjnzh3cDLMPc19', 'V00680'),
(681, 3, 81, '2026-09-26 12:34:00', 'c42WXIlDpjOdFo5', 'V00681'),
(682, 4, 82, '2026-10-01 09:17:00', '7MXqFslaX0pM19e', 'V00682'),
(683, 5, 83, '2026-09-12 11:29:00', 'RTjw7j0bAgN4ziC', 'V00683'),
(684, 6, 84, '2026-09-22 12:37:00', 'IyxJ1BROMWmdI0u', 'V00684'),
(685, 7, 85, '2026-09-15 10:46:00', '7eGT2Z0UrbqvoSu', 'V00685'),
(686, 3, 86, '2026-09-02 11:25:00', 'P0tai4xSh3YcBu1', 'V00686'),
(687, 4, 87, '2026-09-22 11:24:00', 'ZF9gW3EEsQBqgFp', 'V00687'),
(688, 5, 88, '2026-09-04 11:53:00', 'eQZqd5YQxysPwys', 'V00688'),
(689, 6, 89, '2026-09-21 11:22:00', 'TuO4ff6T5k2dX3R', 'V00689'),
(690, 7, 90, '2026-09-14 12:09:00', 'BYaUBfygZqmbQxj', 'V00690'),
(691, 3, 91, '2026-09-25 13:52:00', '07HInuzLR0F0Iq9', 'V00691'),
(692, 4, 92, '2026-09-04 12:04:00', 'EPQm4gX0dF3WrXA', 'V00692'),
(693, 5, 93, '2026-10-01 12:32:00', 'TMVG03KawvTcVS5', 'V00693'),
(694, 6, 94, '2026-09-07 09:50:00', 'VkHGxYrZxu1uqEL', 'V00694'),
(695, 7, 95, '2026-09-07 11:46:00', 'Z3MF8k6qISUMNxD', 'V00695'),
(696, 3, 96, '2026-09-16 09:26:00', 'vPZprNUzEUmhLas', 'V00696'),
(697, 4, 97, '2026-09-16 11:09:00', 'pKzEwgXEyh16tJv', 'V00697'),
(698, 5, 98, '2026-09-24 09:53:00', '3fiEptKNl9kl6ES', 'V00698'),
(699, 6, 99, '2026-09-19 11:42:00', 'svMasXpCrZU0HHR', 'V00699'),
(700, 7, 100, '2026-09-19 09:39:00', 'buLkkGyuxVLmLbF', 'V00700'),
(701, 3, 101, '2026-09-04 10:02:00', 'JnlwBnsDWRKIe1K', 'V00701'),
(702, 4, 102, '2026-10-01 11:50:00', 'dfq1Bz4BbH2IWOw', 'V00702'),
(703, 5, 103, '2026-09-11 09:24:00', 'sgNnYfZ7cvbwCNw', 'V00703'),
(704, 6, 104, '2026-10-03 13:27:00', 'RhtjP13xZVRarEB', 'V00704'),
(705, 7, 105, '2026-09-05 11:42:00', 'mcHWuW7PpxXVhgM', 'V00705'),
(706, 3, 106, '2026-09-29 11:24:00', 'lTriLqPKQbVzyhp', 'V00706'),
(707, 4, 107, '2026-10-02 12:10:00', '0EGIDUm1Z4WnrEY', 'V00707'),
(708, 5, 108, '2026-09-17 09:12:00', 'PX5uCFAl4Te1j1H', 'V00708'),
(709, 6, 109, '2026-09-26 11:05:00', 'AtfohU1hvhpEMNt', 'V00709'),
(710, 7, 110, '2026-09-17 12:46:00', 'lvxF51e2yGNkaFM', 'V00710'),
(711, 3, 111, '2026-09-04 13:18:00', 'WZ6fOvAnVAKoOHt', 'V00711'),
(712, 4, 112, '2026-09-29 10:05:00', 'aJPtz1kW3Qlawu4', 'V00712'),
(713, 5, 113, '2026-09-04 11:22:00', 'XnHD8XvAZg8jG1u', 'V00713'),
(714, 6, 114, '2026-09-03 12:14:00', 'QjkVr6KzGBCm1XG', 'V00714'),
(715, 7, 115, '2026-09-12 13:40:00', 'vzMRBZ5jhdwQZyO', 'V00715'),
(716, 3, 116, '2026-09-04 09:26:00', 'CK3brXxbrX2855R', 'V00716'),
(717, 4, 117, '2026-09-23 11:10:00', 'PO02Szseha4wpt7', 'V00717'),
(718, 5, 118, '2026-09-11 10:53:00', 'sfBsDgt8kbXgdrq', 'V00718'),
(719, 6, 119, '2026-09-04 11:06:00', 'YzE65zfh3xdxNok', 'V00719'),
(720, 7, 120, '2026-09-18 13:14:00', 'ZfyMRskU0Yybdoi', 'V00720'),
(721, 3, 121, '2026-09-08 12:17:00', 'fU3tgvUvqbLIoC4', 'V00721'),
(722, 4, 122, '2026-09-08 11:42:00', 'qq2mH6EWa3jNHzi', 'V00722'),
(723, 5, 123, '2026-09-01 12:58:00', 'uFTFMVpp8WQSSny', 'V00723'),
(724, 6, 124, '2026-09-04 12:21:00', 'jkR0vU1oyUJCqNu', 'V00724'),
(725, 7, 125, '2026-09-28 12:27:00', 'TPIOBBcT8sYDdFA', 'V00725'),
(726, 3, 126, '2026-09-02 09:35:00', 'FNVpt4zugnUXA3e', 'V00726'),
(727, 4, 127, '2026-09-07 13:28:00', 'NZSXpY4dAehePYR', 'V00727'),
(728, 5, 128, '2026-09-12 10:37:00', 'awz5B3fe1Jbkg46', 'V00728'),
(729, 6, 129, '2026-09-23 11:48:00', 'PHOUCXW5ROQpD1m', 'V00729'),
(730, 7, 130, '2026-09-22 11:08:00', 'DhEvmy8ja1bv3VR', 'V00730'),
(731, 3, 131, '2026-09-19 13:39:00', 'ItL8g9ROHBSgqgE', 'V00731'),
(732, 4, 132, '2026-09-18 10:33:00', '2BUbZTIwFlRDpDt', 'V00732'),
(733, 5, 133, '2026-09-12 11:33:00', 'PYh4PlyiV7uzCyg', 'V00733'),
(734, 6, 134, '2026-09-07 09:18:00', 'FoRxdtAVKziqSAf', 'V00734'),
(735, 7, 135, '2026-09-02 12:50:00', '8dEHoRH9bACdQqz', 'V00735'),
(736, 3, 136, '2026-09-14 11:56:00', 'Z2BTB5T7zAvIq56', 'V00736'),
(737, 4, 137, '2026-09-03 13:47:00', 'a9rDY3JMSkLpDm1', 'V00737'),
(738, 5, 138, '2026-09-30 12:15:00', 'iAy3rPj6QmLnFux', 'V00738'),
(739, 6, 139, '2026-09-28 09:00:00', '9Yoj9lHXkD4mNz3', 'V00739'),
(740, 7, 140, '2026-09-30 09:26:00', 'Bd5Xkg7nIKuPXgx', 'V00740'),
(741, 3, 141, '2026-09-05 10:21:00', 'fMJ1NgaUBhKerKE', 'V00741'),
(742, 4, 142, '2026-09-02 12:17:00', 'IdSNRB3mmGwV8Ov', 'V00742'),
(743, 5, 143, '2026-09-09 09:47:00', 'uocnOfKquusU0Gv', 'V00743'),
(744, 6, 144, '2026-09-25 12:16:00', 'Jvb7m1gkgXLtvxy', 'V00744'),
(745, 7, 145, '2026-09-16 13:50:00', 'iPHqG8F1t096si6', 'V00745'),
(746, 3, 146, '2026-09-28 09:38:00', '7ssVlSbkqJvGspW', 'V00746'),
(747, 4, 147, '2026-09-17 09:46:00', 'BYpFbVGXivWzFwq', 'V00747'),
(748, 5, 148, '2026-09-17 11:08:00', 'V1f6Yy77lGhv42r', 'V00748'),
(749, 6, 149, '2026-09-15 12:06:00', '6D2bWE2zFUTj1pJ', 'V00749'),
(750, 7, 150, '2026-09-07 13:08:00', 'g4yu0qXmaa7DeDa', 'V00750'),
(751, 3, 151, '2026-09-19 13:17:00', '8hD5DT8lB98xbBR', 'V00751'),
(752, 4, 152, '2026-09-08 09:52:00', 'ZjSiz56oBATXyFN', 'V00752'),
(753, 5, 153, '2026-09-24 13:28:00', 'eNyu2SaS6pDbX3i', 'V00753'),
(754, 6, 154, '2026-09-12 10:02:00', 'RWJHNGrW4m8IxEK', 'V00754'),
(755, 7, 155, '2026-09-21 11:30:00', 'o14VD1qeVA7MuNL', 'V00755'),
(756, 3, 156, '2026-09-04 09:29:00', 'nVM1HM3moImItct', 'V00756'),
(757, 4, 157, '2026-09-28 09:21:00', 'HUnudnoydnJwA7c', 'V00757'),
(758, 5, 158, '2026-09-19 10:50:00', 'ld14tbC904VIODY', 'V00758'),
(759, 6, 159, '2026-09-19 12:58:00', '8agWfYutErXsvCn', 'V00759'),
(760, 7, 160, '2026-09-16 12:01:00', 'w0yRd8EMJjBnGEo', 'V00760'),
(761, 3, 161, '2026-09-01 13:01:00', 'cBftKGd1Jb2A0gi', 'V00761'),
(762, 4, 162, '2026-09-14 11:43:00', 'pA7dCxgqfY4MuXK', 'V00762'),
(763, 5, 163, '2026-09-05 11:15:00', 'VBtBDOD5bDhMMjC', 'V00763'),
(764, 6, 164, '2026-09-16 09:44:00', 'j6VVLiXdkEnhlxg', 'V00764'),
(765, 7, 165, '2026-09-10 10:56:00', 'luLAJd23QCzyxz9', 'V00765'),
(766, 3, 166, '2026-09-15 09:52:00', 'VZkkvFgFUnwWQUC', 'V00766'),
(767, 4, 167, '2026-09-23 13:13:00', 'TfTqStG3buT0daY', 'V00767'),
(768, 5, 168, '2026-10-01 11:06:00', 'sNKvue1rExYi0Hx', 'V00768'),
(769, 6, 169, '2026-09-02 13:33:00', 'w2vCjiTqITrI2zW', 'V00769'),
(770, 7, 170, '2026-10-01 11:34:00', '86gaTgNZEGHn56Y', 'V00770'),
(771, 3, 171, '2026-09-03 13:02:00', 'VfUWIYFJILs1xA2', 'V00771'),
(772, 4, 172, '2026-09-23 09:31:00', 'HIieKmbcgpPCLrs', 'V00772'),
(773, 5, 173, '2026-09-05 11:40:00', 'S6CCvi4eXIkMakq', 'V00773'),
(774, 6, 174, '2026-10-01 10:20:00', 'At2xITG9hSaQcD6', 'V00774'),
(775, 7, 175, '2026-09-14 10:38:00', '6OdqqDR5Jcv0rKH', 'V00775'),
(776, 3, 176, '2026-09-28 09:32:00', 'em4j4ZkXFOkoQXR', 'V00776');
INSERT INTO `t_ticket_tic` (`tic_id`, `cpt_id`, `vis_id`, `tic_date`, `tic_mdp`, `tic_vis_matr`) VALUES
(777, 4, 177, '2026-09-19 12:14:00', '6IeyPxwNkebLK7R', 'V00777'),
(778, 5, 178, '2026-09-01 11:32:00', '4W5FvyHq8Xf00tD', 'V00778'),
(779, 6, 179, '2026-09-18 10:25:00', 'nCLnIzATktg9LZU', 'V00779'),
(780, 7, 180, '2026-09-05 10:48:00', 'wIsK2n19ea2WBYK', 'V00780'),
(781, 3, 181, '2026-09-03 12:51:00', 'oruWmwuhIkKajPV', 'V00781'),
(782, 4, 182, '2026-09-21 13:17:00', 'Kvg7VXhCFuhaX1d', 'V00782'),
(783, 5, 183, '2026-10-03 12:41:00', 'Ui1NtuIzy4qYlB0', 'V00783'),
(784, 6, 184, '2026-09-15 09:29:00', 'L9QbJ31vPFSLBQV', 'V00784'),
(785, 7, 185, '2026-09-12 11:16:00', 'bA9CUdJlyglWAGs', 'V00785'),
(786, 3, 186, '2026-09-15 11:26:00', 'vsdOFr4uHfyMZCY', 'V00786'),
(787, 4, 187, '2026-09-21 09:54:00', 'gNbY2wPawzEQFWl', 'V00787'),
(788, 5, 188, '2026-09-02 09:21:00', 'UeGYW9cj4L5mEpY', 'V00788'),
(789, 6, 189, '2026-10-03 13:18:00', 'qQUdB6lYCQ3vf7A', 'V00789'),
(790, 7, 190, '2026-09-08 12:11:00', 'vP8WaNRvgkYDwoc', 'V00790'),
(791, 3, 191, '2026-09-05 11:25:00', 'grqR203Fa7VYMng', 'V00791'),
(792, 4, 192, '2026-09-05 11:53:00', 'JWlmOauFH9OKAVr', 'V00792'),
(793, 5, 193, '2026-09-24 10:44:00', 'T3ZXhN9RiWDxu0g', 'V00793'),
(794, 6, 194, '2026-09-15 11:35:00', 'JoBQI54ESflTGo2', 'V00794'),
(795, 7, 195, '2026-09-03 12:58:00', 'A81ZY0K6gNFDcM8', 'V00795'),
(796, 3, 196, '2026-09-24 10:31:00', 'tljfy5HoaLbgNLN', 'V00796'),
(797, 4, 197, '2026-09-08 13:06:00', 'KbvBv6uXjgh6zpn', 'V00797'),
(798, 5, 198, '2026-09-22 12:14:00', 'pq2R62hzLsqTLg6', 'V00798'),
(799, 6, 199, '2026-09-16 10:22:00', 'Iep5L9cIV6KVJfZ', 'V00799'),
(800, 7, 200, '2026-09-29 12:14:00', 'DUpkGWQhGqCOasy', 'V00800'),
(801, 3, NULL, '2026-10-02 13:47:00', 'GPZtTJPH2eVY4Ix', 'V00801'),
(802, 4, NULL, '2026-09-11 11:20:00', 'hCLZJKbDim0xrzj', 'V00802'),
(803, 5, NULL, '2026-09-29 11:09:00', 'WqwJEImwumRnDbb', 'V00803'),
(804, 6, NULL, '2026-09-14 13:35:00', 'pR329qwhFFUy3Xz', 'V00804'),
(805, 7, NULL, '2026-09-01 12:19:00', 'EIYhbWlQjgvt0r5', 'V00805'),
(806, 3, NULL, '2026-09-14 09:47:00', 'BdHAu8JcIAmF3ok', 'V00806'),
(807, 4, NULL, '2026-10-02 14:00:00', 'w92vOHuXiz3hfHV', 'V00807'),
(808, 5, NULL, '2026-09-19 11:58:00', 'Ha347Og0bHUl21C', 'V00808'),
(809, 6, NULL, '2026-09-01 09:40:00', 'xQXWWpoItRbDeiu', 'V00809'),
(810, 7, NULL, '2026-09-01 12:39:00', 'pCPJYZoErEAagLN', 'V00810'),
(811, 3, NULL, '2026-09-01 13:35:00', 'x61C8GTaThBpnCi', 'V00811'),
(812, 4, NULL, '2026-09-19 13:09:00', 'A7EZJv4U5cNuYO2', 'V00812'),
(813, 5, NULL, '2026-09-17 12:57:00', 'jF1dLk8dg4Mzu3W', 'V00813'),
(814, 6, NULL, '2026-09-01 11:03:00', 'u8KIJQcWDTeR3Nt', 'V00814'),
(815, 7, NULL, '2026-09-19 13:55:00', 'WFIwHW0y16kkROp', 'V00815'),
(816, 3, NULL, '2026-09-03 13:37:00', 'q5BphoQRYJHUH8g', 'V00816'),
(817, 4, NULL, '2026-09-04 10:21:00', 'Gkr3d5VvxXWtIqJ', 'V00817'),
(818, 5, NULL, '2026-09-19 11:50:00', 'b31WTSLoccqj4Xc', 'V00818'),
(819, 6, NULL, '2026-09-22 11:16:00', 'FFPPVPD8XbuRpnR', 'V00819'),
(820, 7, NULL, '2026-09-12 13:13:00', 'FGkd2aw07qskKxQ', 'V00820'),
(821, 3, NULL, '2026-09-19 09:00:00', 's1ld0fIyjcQ8IRh', 'V00821'),
(822, 4, NULL, '2026-09-10 10:06:00', 'QxiEuEJ2g60SnhV', 'V00822'),
(823, 5, NULL, '2026-09-12 11:37:00', 'wv8QmoP8V1kaX1R', 'V00823'),
(824, 6, NULL, '2026-09-17 09:15:00', 'mwIt1Vkp52BcuGB', 'V00824'),
(825, 7, NULL, '2026-09-11 11:22:00', 'a9BU3HxhCwPf20V', 'V00825'),
(826, 3, NULL, '2026-09-15 11:18:00', 'sZZopkhgaz4cAIx', 'V00826'),
(827, 4, NULL, '2026-09-02 12:37:00', 'ouiKJZW9wV6uq7B', 'V00827'),
(828, 5, NULL, '2026-09-04 13:59:00', '0Ra9QiHftBs9bpk', 'V00828'),
(829, 6, NULL, '2026-09-19 10:34:00', 'pvtVC6ratH87cFo', 'V00829'),
(830, 7, NULL, '2026-09-21 13:10:00', 'wPQx5qr5XerHMJR', 'V00830'),
(831, 3, NULL, '2026-09-19 11:44:00', 'PnLjFuetr8VdVD5', 'V00831'),
(832, 4, NULL, '2026-09-24 09:14:00', 'KtxXfBdsFyXuBJ2', 'V00832'),
(833, 5, NULL, '2026-10-01 11:50:00', 'Ia0rRdAc27pFVva', 'V00833'),
(834, 6, NULL, '2026-09-05 10:05:00', 'qBmrZMbuT9SWQJ0', 'V00834'),
(835, 7, NULL, '2026-09-02 10:32:00', '8Xl5UvuijCxLbY5', 'V00835'),
(836, 3, NULL, '2026-09-07 12:31:00', 'W3cYIowGGBbnYIt', 'V00836'),
(837, 4, NULL, '2026-09-19 12:56:00', 'NXjRh8VqatMe3tT', 'V00837'),
(838, 5, NULL, '2026-09-16 11:13:00', 'yAsTISgaQsNQUPF', 'V00838'),
(839, 6, NULL, '2026-10-02 12:24:00', 'kCGt71lGI9cj7J4', 'V00839'),
(840, 7, NULL, '2026-09-29 12:11:00', 'iTtaDtW9NkB0CbT', 'V00840'),
(841, 3, NULL, '2026-09-19 10:09:00', 'lT11AzFfTG8fDJG', 'V00841'),
(842, 4, NULL, '2026-09-09 09:47:00', 'zFKg0p2dbQJa2Co', 'V00842'),
(843, 5, NULL, '2026-09-30 11:30:00', 'Uao6filMr15hbLo', 'V00843'),
(844, 6, NULL, '2026-09-24 11:29:00', 'ko0YaGScQta8vTW', 'V00844'),
(845, 7, NULL, '2026-09-09 10:29:00', 'rN2UzvRL0EHqwAW', 'V00845'),
(846, 3, NULL, '2026-09-17 13:58:00', 'QvNBOhbqwBegRqB', 'V00846'),
(847, 4, NULL, '2026-09-26 09:27:00', '6cb5ur2kArXBfp2', 'V00847'),
(848, 5, NULL, '2026-09-10 09:57:00', 'bsenzRAnU113lFU', 'V00848'),
(849, 6, NULL, '2026-09-26 12:21:00', 'KxVSLs8NRbvEc3G', 'V00849'),
(850, 7, NULL, '2026-09-10 11:49:00', 'bkrh1Arri7mj3vC', 'V00850'),
(851, 3, NULL, '2026-09-19 09:33:00', 'SjNPifeMbNC9a2F', 'V00851'),
(852, 4, NULL, '2026-09-17 10:53:00', 'yPDfi7kYkXAQXu9', 'V00852'),
(853, 5, NULL, '2026-09-16 13:02:00', 'CQHvSefMHSBJo0U', 'V00853'),
(854, 6, NULL, '2026-09-05 09:27:00', 'YMQuAwqPlWT6Ca8', 'V00854'),
(855, 7, NULL, '2026-09-10 10:24:00', '2ZxjdmODbSGfvyV', 'V00855'),
(856, 3, NULL, '2026-09-30 13:17:00', 'R6Hf9jM6FIBojpz', 'V00856'),
(857, 4, NULL, '2026-09-22 13:14:00', 'wrlZbduPIB9NWWI', 'V00857'),
(858, 5, NULL, '2026-09-08 12:35:00', 'KD6vYBnVibJeBCh', 'V00858'),
(859, 6, NULL, '2026-09-22 09:37:00', 'R2lr3373dYFDBkA', 'V00859'),
(860, 7, NULL, '2026-09-29 10:17:00', '3uVx09Da9dN0wdb', 'V00860'),
(861, 3, NULL, '2026-09-11 10:55:00', 'wugTVoaqfatpKgy', 'V00861'),
(862, 4, NULL, '2026-09-26 12:43:00', 'XtiRAVBAwkqWIyT', 'V00862'),
(863, 5, NULL, '2026-09-21 12:04:00', 'KtEXl8s680qUMIX', 'V00863'),
(864, 6, NULL, '2026-09-16 12:13:00', 'Y7OK5TkxB77APy2', 'V00864'),
(865, 7, NULL, '2026-09-29 13:21:00', 'Au5b09DHgAlSZkL', 'V00865'),
(866, 3, NULL, '2026-09-04 10:42:00', 'lyWKMPJzWg9QohG', 'V00866'),
(867, 4, NULL, '2026-09-19 09:03:00', '2pAGVewjrQnIKRN', 'V00867'),
(868, 5, NULL, '2026-09-08 09:00:00', 'PG0AdJSoB0WIcP9', 'V00868'),
(869, 6, NULL, '2026-09-25 12:37:00', 'avnECIGmbzGdoDb', 'V00869'),
(870, 7, NULL, '2026-09-25 13:10:00', 'CDUEMjM3YCUtOfR', 'V00870'),
(871, 3, NULL, '2026-09-08 12:52:00', 'vXqOHRVEzS5vBse', 'V00871'),
(872, 4, NULL, '2026-09-24 09:43:00', 'P5JWxKBwHTF0caq', 'V00872'),
(873, 5, NULL, '2026-09-22 09:02:00', '0YeFIxP74jNCBNK', 'V00873'),
(874, 6, NULL, '2026-09-12 12:51:00', 'LyhpJH5HFlpEAFG', 'V00874'),
(875, 7, NULL, '2026-09-25 13:04:00', 'VBgvTrBOTqKSgwx', 'V00875'),
(876, 3, NULL, '2026-09-10 13:55:00', 'bnTV509JfhrdUdX', 'V00876'),
(877, 4, NULL, '2026-09-01 11:26:00', 'KbCAaEMpi0Id9Id', 'V00877'),
(878, 5, NULL, '2026-09-03 11:51:00', 'IZUtcOI0IYiNv6Q', 'V00878'),
(879, 6, NULL, '2026-09-02 10:09:00', 'jS4XlUZUl8XeRrc', 'V00879'),
(880, 7, NULL, '2026-10-02 09:42:00', 'AUjwroNCq6vijmI', 'V00880'),
(881, 3, NULL, '2026-09-04 10:48:00', 'rQpbDNGaAjOax9f', 'V00881'),
(882, 4, NULL, '2026-09-18 13:38:00', 'yyQqear4UX698lA', 'V00882'),
(883, 5, NULL, '2026-09-25 09:44:00', 'ykS2kyCNrvvTqWu', 'V00883'),
(884, 6, NULL, '2026-09-12 11:42:00', 'B0tjwBaxlvlTqVz', 'V00884'),
(885, 7, NULL, '2026-09-23 13:00:00', 'SWKhzQSnsQiUQx1', 'V00885'),
(886, 3, NULL, '2026-10-03 09:00:00', 'y6YpwtsuxOR95Qr', 'V00886'),
(887, 4, NULL, '2026-09-17 12:33:00', 'NgAkn1XlJV9npmK', 'V00887'),
(888, 5, NULL, '2026-09-29 09:49:00', 'PrLkUAPm4YTcXcG', 'V00888'),
(889, 6, NULL, '2026-09-05 10:44:00', 'ocJafHqfZV4Nh7F', 'V00889'),
(890, 7, NULL, '2026-09-15 11:15:00', 'cBZI8POPFj5orQo', 'V00890'),
(891, 3, NULL, '2026-09-19 10:28:00', 'FKZxqorY0wcxkC7', 'V00891'),
(892, 4, NULL, '2026-09-05 12:49:00', 'sxwh4UciAjyiIgN', 'V00892'),
(893, 5, NULL, '2026-09-01 12:00:00', 'nh0hg4Q3mzxRf9Q', 'V00893'),
(894, 6, NULL, '2026-09-18 09:57:00', 'uDCZlWOXthGhxP6', 'V00894'),
(895, 7, NULL, '2026-09-22 11:06:00', 'KxqXYLNgWuFXiY3', 'V00895'),
(896, 3, NULL, '2026-09-23 09:29:00', 'XlMRkvMVSGGJDmg', 'V00896'),
(897, 4, NULL, '2026-09-18 12:20:00', 'bzFj2MCNEnBRJD5', 'V00897'),
(899, 6, NULL, '2026-09-19 12:11:00', 'FrsYvb8mh2ZHZAh', 'V00899'),
(900, 7, NULL, '2026-10-01 12:42:00', 'N513qYhADxqk3CH', 'V00900'),
(901, 3, NULL, '2026-10-01 12:42:00', 'M6jn0M6dfQLde0G', 'V00901'),
(902, 4, NULL, '2026-09-10 09:58:00', 'wxReO6oqYZ1dDi8', 'V00902'),
(903, 5, NULL, '2026-09-03 11:23:00', 'mnFN6WVOPC2EhDp', 'V00903'),
(904, 6, NULL, '2026-09-23 10:49:00', '5UOTusMowJLaecT', 'V00904'),
(905, 7, NULL, '2026-09-07 11:37:00', 'DyyRe6pF3SebFhn', 'V00905'),
(906, 3, NULL, '2026-09-18 13:12:00', '98N4M1GrQcRh62D', 'V00906'),
(907, 4, NULL, '2026-09-09 13:31:00', 'wzCNrhPbvFw9sEJ', 'V00907'),
(908, 5, NULL, '2026-09-23 10:33:00', 'PUGXE6Z6YX4OB8V', 'V00908'),
(909, 6, NULL, '2026-09-24 10:30:00', 'WVNKhx4jrln1rTY', 'V00909'),
(910, 7, NULL, '2026-09-29 12:18:00', 'xmAPIugF6JHJftp', 'V00910'),
(911, 3, NULL, '2026-09-02 09:33:00', '4z9bs5LXcc52mws', 'V00911'),
(912, 4, NULL, '2026-09-30 11:51:00', 'rtr8FN8Tk7zoJRX', 'V00912'),
(913, 5, NULL, '2026-10-01 09:07:00', 'ZczH1BSk3YblARd', 'V00913'),
(914, 6, NULL, '2026-09-05 12:32:00', 'qkgIrrrCghWxbCT', 'V00914'),
(915, 7, NULL, '2026-10-01 10:00:00', 'fGPxfLI9LWd4pY1', 'V00915'),
(916, 3, NULL, '2026-09-05 12:00:00', 'LtXH50W1IYcARnD', 'V00916'),
(917, 4, NULL, '2026-09-25 10:51:00', 'HLKRMWhMy3XwHFs', 'V00917'),
(918, 5, NULL, '2026-09-24 09:02:00', 'nIIp1KVjms9mQKZ', 'V00918'),
(919, 6, NULL, '2026-09-26 09:14:00', 'eWrRBUxv0fgIIr1', 'V00919'),
(920, 7, NULL, '2026-09-11 13:52:00', 'VtyE58VTJNGBdQf', 'V00920'),
(921, 3, NULL, '2026-09-22 10:16:00', 'puVy6yHsZRbLsmr', 'V00921'),
(922, 4, NULL, '2026-09-03 10:40:00', 'u6GT5XvxnbO0Diz', 'V00922'),
(923, 5, NULL, '2026-09-05 12:11:00', 'xC8W8J157nY5r5S', 'V00923'),
(924, 6, NULL, '2026-09-14 11:38:00', '5GRTlFGpGV7nTLF', 'V00924'),
(925, 7, NULL, '2026-09-12 09:04:00', 'T5TIkDe5mLQWZrx', 'V00925'),
(926, 3, NULL, '2026-09-05 12:12:00', 'U9LzOgqXai8XElE', 'V00926'),
(927, 4, NULL, '2026-09-19 12:03:00', 'E06cAUpbxlMVq3Z', 'V00927'),
(928, 5, NULL, '2026-10-01 10:26:00', 'cue27GyaYAu2QIc', 'V00928'),
(929, 6, NULL, '2026-09-05 10:53:00', 'y00naMaQoUAVJAi', 'V00929'),
(930, 7, NULL, '2026-09-30 13:09:00', 'sJhHFmUnk3a9zeM', 'V00930'),
(931, 3, NULL, '2026-09-11 11:56:00', 'LPADgqF6yEsqmx0', 'V00931'),
(932, 4, NULL, '2026-09-03 11:05:00', 'ca8bhARbKmTMUii', 'V00932'),
(933, 5, NULL, '2026-09-17 10:38:00', 'ISLUSkNu4kWHETZ', 'V00933'),
(934, 6, NULL, '2026-09-04 09:06:00', '3XjwRICLodBiRDH', 'V00934'),
(935, 7, NULL, '2026-09-10 09:11:00', '3YlLmqpNrET7Dxq', 'V00935'),
(936, 3, NULL, '2026-09-15 11:29:00', 'QQcvxwKUfQOIk9Y', 'V00936'),
(937, 4, NULL, '2026-09-21 11:15:00', 'oqAvlCjWYIt3kVc', 'V00937'),
(938, 5, NULL, '2026-09-17 09:33:00', 'c1roEt6BRXoh8Nr', 'V00938'),
(939, 6, NULL, '2026-09-16 13:22:00', 'i3nzgXZ1oiWmtL2', 'V00939'),
(940, 7, NULL, '2026-09-15 10:05:00', 'IBRE6ZXnNOWEXYn', 'V00940'),
(941, 3, NULL, '2026-10-02 11:34:00', 'AoogIyPwLWh8Gb8', 'V00941'),
(942, 4, NULL, '2026-09-23 09:09:00', 'tXVb3T4wrUrCwz7', 'V00942'),
(943, 5, NULL, '2026-09-11 10:49:00', 'p6B5cuFIaxuBIsK', 'V00943'),
(944, 6, NULL, '2026-09-11 09:38:00', 'Tkg26gHThBXzT0I', 'V00944'),
(945, 7, NULL, '2026-09-04 12:12:00', '12dcIgc7F5yRxbO', 'V00945'),
(946, 3, NULL, '2026-09-01 10:10:00', 'XA55cmd4JqF1aO4', 'V00946'),
(947, 4, NULL, '2026-09-02 09:26:00', '51PkT7eXARC22Xg', 'V00947'),
(949, 6, NULL, '2026-10-01 10:38:00', 'dZTUJqAzxH5rOtK', 'V00949'),
(950, 7, NULL, '2026-09-21 11:17:00', 'CS0LLICslYPgVGU', 'V00950'),
(951, 3, 204, '2026-11-27 15:19:00', 'JmCq0tJdioCH7hg', 'V00951'),
(952, 4, NULL, '2026-09-30 12:36:00', 'sjfooTq6p3AeZi9', 'V00952'),
(953, 5, NULL, '2026-09-30 13:30:00', '6mYtwMLI00SnTLE', 'V00953'),
(954, 6, NULL, '2026-09-28 11:44:00', 'zATinQpOOJXzyq8', 'V00954'),
(955, 7, NULL, '2026-09-29 12:51:00', 'IaWwNC3UMaeQeVD', 'V00955'),
(956, 3, NULL, '2026-09-05 12:51:00', 'kjMo9Xzh6BRRNgX', 'V00956'),
(957, 4, NULL, '2026-09-04 10:46:00', 'E6ATNI2pwcNGWgn', 'V00957'),
(958, 5, NULL, '2026-09-29 10:54:00', 'hRRWLZO1j9R5BFE', 'V00958'),
(959, 6, NULL, '2026-09-07 12:49:00', 'lRS9NlTjyYebatL', 'V00959'),
(960, 7, NULL, '2026-09-18 12:54:00', 'kiosx0Q1EfI0xwM', 'V00960'),
(961, 3, NULL, '2026-09-17 11:32:00', 'r1lrKhcz3gW5faW', 'V00961'),
(962, 4, NULL, '2026-09-10 10:16:00', 'Kv70dbPDOWvDLkj', 'V00962'),
(963, 5, NULL, '2026-09-01 12:29:00', '2I5PYTYIVp6dcQH', 'V00963'),
(964, 6, NULL, '2026-09-30 12:00:00', 'qUIulqHhFOHOgXp', 'V00964'),
(965, 7, NULL, '2026-09-02 13:03:00', 'QvwCBSiY2xcboIF', 'V00965'),
(966, 3, NULL, '2026-09-21 09:20:00', 'J23PtFki6jkl2hx', 'V00966'),
(967, 4, NULL, '2026-09-17 10:57:00', 'AmRs1vAPO4ykmX3', 'V00967'),
(968, 5, NULL, '2026-09-03 11:56:00', '8SJ7hdB7g9X37pT', 'V00968'),
(969, 6, NULL, '2026-09-03 12:37:00', 'rTmCPDeeeuLmEmS', 'V00969'),
(970, 7, NULL, '2026-09-30 12:44:00', '6yziWgVQkdav6Xf', 'V00970'),
(971, 3, NULL, '2026-09-04 11:48:00', 'ysthK0mXNoCgKTH', 'V00971'),
(972, 4, NULL, '2026-09-02 10:31:00', 'KJEL5etmiX79r0r', 'V00972'),
(973, 5, NULL, '2026-09-10 12:22:00', 'uqU8MJK7oRySTe6', 'V00973'),
(974, 6, NULL, '2026-09-18 12:31:00', 'QUjJ3b0IjtD6InG', 'V00974'),
(975, 7, NULL, '2026-09-25 09:33:00', 'd3yW4LecMcRgt2I', 'V00975'),
(979, 6, 203, '2026-11-21 15:47:00', 'Ense4qxGMw817Or', 'V00979'),
(980, 7, NULL, '2026-09-10 09:30:00', 'JfujVZpp7nTj3zq', 'V00980'),
(981, 3, NULL, '2026-09-01 11:50:00', 'DnVZ7Swk3Pq5bso', 'V00981'),
(982, 4, NULL, '2026-09-21 09:12:00', 'zMV2isBNGYbrnpg', 'V00982'),
(983, 5, NULL, '2026-09-30 10:06:00', 'TRNUel3QokRjXSb', 'V00983'),
(984, 6, NULL, '2026-09-07 11:02:00', 'zSiJDG5rvmMrOAR', 'V00984'),
(985, 7, NULL, '2026-10-02 10:13:00', 'r0QQUGJdWLTEeXX', 'V00985'),
(986, 3, NULL, '2026-09-23 11:34:00', 'Yo9gcHPhjR5rmHC', 'V00986'),
(987, 4, NULL, '2026-09-14 12:15:00', 'fgNpqBSYjZrMc7a', 'V00987'),
(988, 5, NULL, '2026-09-30 09:38:00', 'WsxlXM8kB4dUE6W', 'V00988'),
(989, 6, NULL, '2026-10-03 10:06:00', 'xcaEDL9fIRgtwb4', 'V00989'),
(990, 7, NULL, '2026-09-23 12:51:00', 'bkXuT6xk70kOJpK', 'V00990'),
(991, 3, NULL, '2026-09-03 12:06:00', 'Bylz6QiZiLot3iK', 'V00991'),
(992, 4, NULL, '2026-09-18 11:44:00', 'wPXfSvxMuDfk3I7', 'V00992'),
(993, 5, NULL, '2026-09-04 13:38:00', 'uT4bJEUF6T1i8UH', 'V00993'),
(994, 6, NULL, '2026-09-30 12:35:00', '1m5fuAMaRzD8ntP', 'V00994'),
(995, 7, NULL, '2026-09-24 11:35:00', 'HwdrRFPA2k47nP0', 'V00995'),
(996, 3, NULL, '2026-09-15 13:46:00', 'AZ1Oh7Wd2pOG0eL', 'V00996'),
(997, 4, NULL, '2026-09-15 10:11:00', '0JGylgOGFhF8p7b', 'V00997'),
(998, 5, NULL, '2026-10-01 12:00:00', 'ZtqMvJQyAh7HTHO', 'V00998'),
(999, 6, NULL, '2026-09-25 11:10:00', 'OTFLMQuuIMZMssF', 'V00999'),
(1000, 7, NULL, '2026-09-16 09:25:00', 'CXWNIaW3S57IOmp', 'V01000'),
(1111, 8, NULL, '2026-11-30 11:10:22', '7d25b27ea198cc5', 'V01001'),
(1112, 8, NULL, '2026-11-30 11:10:28', 'f69e60311da6b76', 'V01112'),
(1113, 8, NULL, '2026-11-30 11:15:55', '316b156c35df347', 'V01113'),
(1114, 8, NULL, '2026-11-30 11:15:55', '6a1ae99500decc6', 'V01114'),
(1115, 8, NULL, '2026-11-30 11:15:55', 'f602c486ef75bcd', 'V01115'),
(1116, 8, NULL, '2026-11-30 11:15:55', '76206daf0ef94e3', 'V01116'),
(1117, 8, NULL, '2026-12-01 08:16:13', 'azerty', 'V01117'),
(1118, 8, NULL, '2026-12-01 08:16:13', 'azer123', 'V01118'),
(1119, 8, NULL, '2026-12-01 08:16:13', 'test125', 'V01119'),
(1120, 8, NULL, '2026-11-30 11:16:13', '5b34ff1247b7191', 'V01120'),
(1121, 8, NULL, '2026-11-30 11:33:16', '517e2183eba4e01', 'V01121'),
(1123, 8, NULL, '2026-11-30 14:14:54', 'b4ced684e12ccc1', 'V01122'),
(1124, 8, NULL, '2026-11-30 16:03:27', 'af37528a76d0a69', 'V01124'),
(1125, 8, NULL, '2026-11-30 16:03:48', 'f2fb78e4902a189', 'V01125'),
(1129, 8, NULL, '2026-12-01 08:42:28', 'test3', 'V01129'),
(1130, 8, NULL, '2026-12-01 08:42:28', 'test4', 'V01130'),
(1131, 8, NULL, '2026-12-01 08:42:28', 'test5', 'V01131'),
(1132, 19, NULL, '2026-12-01 09:32:53', '9a5b82d3d2c4cc9', 'V01132'),
(1133, 19, NULL, '2026-12-01 09:32:53', '25c3b3b248abeba', 'V01133'),
(1134, 19, NULL, '2026-12-01 09:32:53', 'd83f973df3e3ae9', 'V01134'),
(1135, 19, NULL, '2026-12-01 09:32:53', 'a6ba4d43bca45e9', 'V01135'),
(1136, 19, NULL, '2026-12-01 09:32:53', '71f1e6861edff76', 'V01136');

--
-- Triggers `t_ticket_tic`
--
DELIMITER $$
CREATE TRIGGER ` matricule_ticket` BEFORE INSERT ON `t_ticket_tic` FOR EACH ROW SET NEW.tic_vis_matr = CONCAT('V0', (SELECT MAX(tic_id) + 1 FROM t_ticket_tic))
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `mdp_ticket` BEFORE INSERT ON `t_ticket_tic` FOR EACH ROW SET NEW.tic_mdp = SUBSTRING(MD5(RAND()), 1, 15)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `t_traduction`
--

CREATE TABLE `t_traduction` (
  `oeuv_id` int(11) NOT NULL,
  `lang_id` int(11) NOT NULL,
  `traduction` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_traduction`
--

INSERT INTO `t_traduction` (`oeuv_id`, `lang_id`, `traduction`) VALUES
(1, 1, 'Album de Kendrick Lamar, paru en 2012.'),
(1, 2, 'album by Kendrick Lamar, released in 2012.'),
(2, 1, 'Album de Kendrick Lamar, paru en 2015.'),
(2, 2, 'album by Kendrick Lamar, released in 2015.'),
(3, 1, 'Album de Kendrick Lamar, paru en 2017.'),
(3, 2, 'album by Kendrick Lamar, released in 2017.'),
(4, 1, 'Album de SZA, paru en 2017.'),
(4, 2, 'album by SZA, released in 2017.'),
(5, 1, 'Album de SZA, paru en 2022.'),
(5, 2, 'album by SZA, released in 2022.'),
(6, 1, 'Ep de SZA, paru en 2014.'),
(6, 2, 'EP by SZA, released in 2014.'),
(7, 1, 'Album de Brent Faiyaz, paru en 2017.'),
(7, 2, 'album by Brent Faiyaz, released in 2017.'),
(8, 1, 'Album de Brent Faiyaz, paru en 2022.'),
(8, 2, 'album by Brent Faiyaz, released in 2022.'),
(9, 1, 'Mixtape de Brent Faiyaz, paru en 2023.'),
(9, 2, 'mixtape by Brent Faiyaz, released in 2023.'),
(10, 1, 'Album de 2Pac, paru en 1995.'),
(10, 2, 'album by 2Pac, released in 1995.'),
(11, 1, 'Album de 2Pac, paru en 1996.'),
(11, 2, 'album by 2Pac, released in 1996.'),
(12, 1, 'Album de 2Pac, paru en 1993.'),
(12, 2, 'album by 2Pac, released in 1993.'),
(13, 1, 'Album de JAY-Z, paru en 1996.'),
(13, 2, 'album by JAY-Z, released in 1996.'),
(14, 1, 'Album de JAY-Z, paru en 2001.'),
(14, 2, 'album by JAY-Z, released in 2001.'),
(15, 1, 'Album de JAY-Z, paru en 2017.'),
(15, 2, 'album by JAY-Z, released in 2017.'),
(16, 1, 'Album de Nas, paru en 1994.'),
(16, 2, 'album by Nas, released in 1994.'),
(17, 1, 'Album de Nas, paru en 1996.'),
(17, 2, 'album by Nas, released in 1996.'),
(18, 1, 'Album de Nas, paru en 2002.'),
(18, 2, 'album by Nas, released in 2002.'),
(19, 1, 'Album de Kanye West, paru en 2004.'),
(19, 2, 'album by Kanye West, released in 2004.'),
(20, 1, 'Album de Kanye West, paru en 2005.'),
(20, 2, 'album by Kanye West, released in 2005.'),
(21, 1, 'Album de Kanye West, paru en 2007.'),
(21, 2, 'album by Kanye West, released in 2007.'),
(22, 1, 'Album de Frank Ocean, paru en 2012.'),
(22, 2, 'album by Frank Ocean, released in 2012.'),
(23, 1, 'Album de Frank Ocean, paru en 2016.'),
(23, 2, 'album by Frank Ocean, released in 2016.'),
(24, 1, 'Album visuel de Frank Ocean, paru en 2016.'),
(24, 2, 'Visual album by Frank Ocean, released in 2016.'),
(25, 1, 'Album de The Weeknd, paru en 2020.'),
(25, 2, 'album by The Weeknd, released in 2020.'),
(26, 1, 'Album de The Weeknd, paru en 2022.'),
(26, 2, 'album by The Weeknd, released in 2022.'),
(27, 1, 'Album de The Weeknd, paru en 2016.'),
(27, 2, 'album by The Weeknd, released in 2016.'),
(28, 1, 'Single de Kendrick Lamar & SZA, paru en 2018.'),
(28, 2, 'Single by Kendrick Lamar & SZA, released in 2018.'),
(29, 1, 'Album de JAY-Z & Kanye West, paru en 2011.'),
(29, 2, 'Album by JAY-Z & Kanye West, released in 2011.');

-- --------------------------------------------------------

--
-- Table structure for table `t_visiteur_vis`
--

CREATE TABLE `t_visiteur_vis` (
  `vis_id` int(11) NOT NULL,
  `vis_email` varchar(300) NOT NULL,
  `vis_nom` varchar(80) DEFAULT NULL,
  `vis_prenom` varchar(80) DEFAULT NULL,
  `vis_depart` varchar(3) DEFAULT NULL,
  `vis_pays` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `t_visiteur_vis`
--

INSERT INTO `t_visiteur_vis` (`vis_id`, `vis_email`, `vis_nom`, `vis_prenom`, `vis_depart`, `vis_pays`) VALUES
(1, 'rose.le.gall@gmail.com', 'Le Gall', 'Rose', '44', 'France'),
(2, 'rose.lefebvre@gmail.com', 'Lefebvre', 'Rose', '22', 'France'),
(3, 'noah.diallo@gmail.com', 'Diallo', 'Noah', '29', 'France'),
(4, 'gabriel.richard@gmail.com', 'Richard', 'Gabriel', '22', 'France'),
(5, 'clara.kerjean@gmail.com', 'Kerjean', 'Clara', '29', 'France'),
(6, 'lucas.le.goff@gmail.com', 'Le Goff', 'Lucas', NULL, 'Belgique'),
(7, 'louis.bertrand@gmail.com', 'Bertrand', 'Louis', '29', 'France'),
(8, 'louis.rousseau@gmail.com', 'Rousseau', 'Louis', '29', 'France'),
(9, 'emma.nguyen@gmail.com', 'Nguyen', 'Emma', '29', 'France'),
(10, 'adam.lefebvre@gmail.com', 'Lefebvre', 'Adam', NULL, 'Canada'),
(11, 'jade.david@gmail.com', 'David', 'Jade', '75', 'France'),
(12, 'lucas.richard@gmail.com', 'Richard', 'Lucas', '29', 'France'),
(13, 'nathan.garnier@gmail.com', 'Garnier', 'Nathan', '56', 'France'),
(14, 'chloe.laurent@gmail.com', 'Laurent', 'Chloé', NULL, 'Suisse'),
(15, 'sacha.benali@gmail.com', 'Benali', 'Sacha', '29', 'France'),
(16, 'hugo.laurent@gmail.com', 'Laurent', 'Hugo', '22', 'France'),
(17, 'noah.nguyen@gmail.com', 'Nguyen', 'Noah', '29', 'France'),
(18, 'ambre.diallo@gmail.com', 'Diallo', 'Ambre', '22', 'France'),
(19, 'emma.richard@gmail.com', 'Richard', 'Emma', '29', 'France'),
(20, 'mohamed.michel@gmail.com', 'Michel', 'Mohamed', '29', 'France'),
(21, 'mohamed.masson@gmail.com', 'Masson', 'Mohamed', '44', 'France'),
(22, 'hugo.roux@gmail.com', 'Roux', 'Hugo', '56', 'France'),
(23, 'camille.nguyen@gmail.com', 'Nguyen', 'Camille', NULL, 'Suisse'),
(24, 'ambre.le.goff@gmail.com', 'Le Goff', 'Ambre', '35', 'France'),
(25, 'sacha.roux@gmail.com', 'Roux', 'Sacha', NULL, 'Belgique'),
(26, 'noah.bernard@gmail.com', 'Bernard', 'Noah', '56', 'France'),
(27, 'clara.michel@gmail.com', 'Michel', 'Clara', '29', 'France'),
(28, 'louis.bonnet@gmail.com', 'Bonnet', 'Louis', '29', 'France'),
(29, 'gabriel.le.gall@gmail.com', 'Le Gall', 'Gabriel', '44', 'France'),
(30, 'alice.benali@gmail.com', 'Benali', 'Alice', NULL, 'Belgique'),
(31, 'sarah.lefebvre@gmail.com', 'Lefebvre', 'Sarah', NULL, 'Belgique'),
(32, 'nathan.benali@gmail.com', 'Benali', 'Nathan', '29', 'France'),
(33, 'nathan.diallo@gmail.com', 'Diallo', 'Nathan', '29', 'France'),
(34, 'arthur.bonnet@gmail.com', 'Bonnet', 'Arthur', NULL, 'Belgique'),
(35, 'camille.benali@gmail.com', 'Benali', 'Camille', '44', 'France'),
(36, 'rose.leroy@gmail.com', 'Leroy', 'Rose', '22', 'France'),
(37, 'gabriel.dubois@gmail.com', 'Dubois', 'Gabriel', '22', 'France'),
(38, 'mohamed.martin@gmail.com', 'Martin', 'Mohamed', '44', 'France'),
(39, 'louis.le.gall@gmail.com', 'Le Gall', 'Louis', '29', 'France'),
(40, 'hugo.michel@gmail.com', 'Michel', 'Hugo', NULL, 'Suisse'),
(41, 'hugo.francois@gmail.com', 'François', 'Hugo', '75', 'France'),
(42, 'manon.robert@gmail.com', 'Robert', 'Manon', '35', 'France'),
(43, 'nathan.masson@gmail.com', 'Masson', 'Nathan', '35', 'France'),
(44, 'raphael.roux@gmail.com', 'Roux', 'Raphaël', '22', 'France'),
(45, 'sarah.rousseau@gmail.com', 'Rousseau', 'Sarah', '29', 'France'),
(46, 'clara.garnier@gmail.com', 'Garnier', 'Clara', NULL, 'Belgique'),
(47, 'nathan.thomas@gmail.com', 'Thomas', 'Nathan', '33', 'France'),
(48, 'arthur.david@gmail.com', 'David', 'Arthur', NULL, 'Burundi'),
(49, 'manon.moreau@gmail.com', 'Moreau', 'Manon', '33', 'France'),
(50, 'manon.garnier@gmail.com', 'Garnier', 'Manon', NULL, 'Belgique'),
(51, 'raphael.francois@gmail.com', 'François', 'Raphaël', '22', 'France'),
(52, 'noah.petit@gmail.com', 'Petit', 'Noah', '56', 'France'),
(53, 'clara.simon@gmail.com', 'Simon', 'Clara', '22', 'France'),
(54, 'sacha.robert@gmail.com', 'Robert', 'Sacha', '44', 'France'),
(55, 'mohamed.le.goff@gmail.com', 'Le Goff', 'Mohamed', '22', 'France'),
(56, 'camille.bonnet@gmail.com', 'Bonnet', 'Camille', '29', 'France'),
(57, 'clara.rousseau@gmail.com', 'Rousseau', 'Clara', '29', 'France'),
(58, 'jules.diallo@gmail.com', 'Diallo', 'Jules', '35', 'France'),
(59, 'camille.le.roux@gmail.com', 'Le Roux', 'Camille', '29', 'France'),
(60, 'ines.le.roux@gmail.com', 'Le Roux', 'Inès', '29', 'France'),
(61, 'louis.leroy@gmail.com', 'Leroy', 'Louis', '56', 'France'),
(62, 'gabriel.petit@gmail.com', 'Petit', 'Gabriel', '35', 'France'),
(63, 'hugo.david@gmail.com', 'David', 'Hugo', '29', 'France'),
(64, 'anna.bernard@gmail.com', 'Bernard', 'Anna', '22', 'France'),
(65, 'jade.thomas@gmail.com', 'Thomas', 'Jade', '75', 'France'),
(66, 'emma.dubois@gmail.com', 'Dubois', 'Emma', '44', 'France'),
(67, 'jules.simon@gmail.com', 'Simon', 'Jules', '75', 'France'),
(68, 'jules.david@gmail.com', 'David', 'Jules', '44', 'France'),
(69, 'sarah.bertrand@gmail.com', 'Bertrand', 'Sarah', '35', 'France'),
(70, 'ambre.kerjean@gmail.com', 'Kerjean', 'Ambre', '22', 'France'),
(71, 'louis.dubois@gmail.com', 'Dubois', 'Louis', NULL, 'Belgique'),
(72, 'sacha.francois@gmail.com', 'François', 'Sacha', '29', 'France'),
(73, 'theo.simon@gmail.com', 'Simon', 'Théo', '22', 'France'),
(74, 'lina.roux@gmail.com', 'Roux', 'Lina', '29', 'France'),
(75, 'raphael.laurent@gmail.com', 'Laurent', 'Raphaël', '29', 'France'),
(76, 'chloe.le.goff@gmail.com', 'Le Goff', 'Chloé', '22', 'France'),
(77, 'theo.benali@gmail.com', 'Benali', 'Théo', '56', 'France'),
(78, 'sacha.lefebvre@gmail.com', 'Lefebvre', 'Sacha', '75', 'France'),
(79, 'clara.laurent@gmail.com', 'Laurent', 'Clara', '75', 'France'),
(80, 'anna.michel@gmail.com', 'Michel', 'Anna', '29', 'France'),
(81, 'anna.chevalier@gmail.com', 'Chevalier', 'Anna', NULL, 'Belgique'),
(82, 'mohamed.simon@gmail.com', 'Simon', 'Mohamed', '29', 'France'),
(83, 'chloe.michel@gmail.com', 'Michel', 'Chloé', '29', 'France'),
(84, 'raphael.rousseau@gmail.com', 'Rousseau', 'Raphaël', '29', 'France'),
(85, 'adam.le.gall@gmail.com', 'Le Gall', 'Adam', '29', 'France'),
(86, 'clara.petit@gmail.com', 'Petit', 'Clara', '22', 'France'),
(87, 'louis.simon@gmail.com', 'Simon', 'Louis', '29', 'France'),
(88, 'louis.kerjean@gmail.com', 'Kerjean', 'Louis', NULL, 'Belgique'),
(89, 'theo.roux@gmail.com', 'Roux', 'Théo', '35', 'France'),
(90, 'manon.chevalier@gmail.com', 'Chevalier', 'Manon', '29', 'France'),
(91, 'noah.michel@gmail.com', 'Michel', 'Noah', '29', 'France'),
(92, 'arthur.le.goff@gmail.com', 'Le Goff', 'Arthur', '75', 'France'),
(93, 'clara.robert@gmail.com', 'Robert', 'Clara', '35', 'France'),
(94, 'theo.masson@gmail.com', 'Masson', 'Théo', '29', 'France'),
(95, 'noah.martin@gmail.com', 'Martin', 'Noah', '56', 'France'),
(96, 'camille.dubois@gmail.com', 'Dubois', 'Camille', '35', 'France'),
(97, 'lea.le.gall@gmail.com', 'Le Gall', 'Léa', NULL, 'Belgique'),
(98, 'louis.richard@gmail.com', 'Richard', 'Louis', '33', 'France'),
(99, 'raphael.le.gall@gmail.com', 'Le Gall', 'Raphaël', '44', 'France'),
(100, 'rose.kerjean@gmail.com', 'Kerjean', 'Rose', '44', 'France'),
(101, 'emma.durand@gmail.com', 'Durand', 'Emma', '44', 'France'),
(102, 'gabriel.francois@gmail.com', 'François', 'Gabriel', '29', 'France'),
(103, 'lea.benali@gmail.com', 'Benali', 'Léa', '22', 'France'),
(104, 'ambre.richard@gmail.com', 'Richard', 'Ambre', '29', 'France'),
(105, 'louise.bernard@gmail.com', 'Bernard', 'Louise', '22', 'France'),
(106, 'camille.laurent@gmail.com', 'Laurent', 'Camille', '44', 'France'),
(107, 'lina.le.goff@gmail.com', 'Le Goff', 'Lina', '22', 'France'),
(108, 'manon.durand@gmail.com', 'Durand', 'Manon', '35', 'France'),
(109, 'louis.le.goff@gmail.com', 'Le Goff', 'Louis', '33', 'France'),
(110, 'manon.le.roux@gmail.com', 'Le Roux', 'Manon', NULL, 'Belgique'),
(111, 'ambre.bertrand@gmail.com', 'Bertrand', 'Ambre', '29', 'France'),
(112, 'hugo.chevalier@gmail.com', 'Chevalier', 'Hugo', '44', 'France'),
(113, 'lea.michel@gmail.com', 'Michel', 'Léa', NULL, 'Suisse'),
(114, 'louise.le.gall@gmail.com', 'Le Gall', 'Louise', '35', 'France'),
(115, 'anna.nguyen@gmail.com', 'Nguyen', 'Anna', '29', 'France'),
(116, 'hugo.bernard@gmail.com', 'Bernard', 'Hugo', '56', 'France'),
(117, 'lea.rousseau@gmail.com', 'Rousseau', 'Léa', '29', 'France'),
(118, 'jules.bertrand@gmail.com', 'Bertrand', 'Jules', '56', 'France'),
(119, 'lina.nguyen@gmail.com', 'Nguyen', 'Lina', '29', 'France'),
(120, 'lea.bernard@gmail.com', 'Bernard', 'Léa', '75', 'France'),
(121, 'anna.dubois@gmail.com', 'Dubois', 'Anna', '29', 'France'),
(122, 'camille.francois@gmail.com', 'François', 'Camille', '29', 'France'),
(123, 'hugo.thomas@gmail.com', 'Thomas', 'Hugo', '22', 'France'),
(124, 'gabriel.david@gmail.com', 'David', 'Gabriel', '29', 'France'),
(125, 'raphael.martin@gmail.com', 'Martin', 'Raphaël', '29', 'France'),
(126, 'mael.durand@gmail.com', 'Durand', 'Maël', '35', 'France'),
(127, 'anna.leroy@gmail.com', 'Leroy', 'Anna', '44', 'France'),
(128, 'noah.leroy@gmail.com', 'Leroy', 'Noah', NULL, 'Suisse'),
(129, 'hugo.leroy@gmail.com', 'Leroy', 'Hugo', '33', 'France'),
(130, 'hugo.benali@gmail.com', 'Benali', 'Hugo', NULL, 'Suisse'),
(131, 'camille.robert@gmail.com', 'Robert', 'Camille', '29', 'France'),
(132, 'lucas.kerjean@gmail.com', 'Kerjean', 'Lucas', '35', 'France'),
(133, 'chloe.bernard@gmail.com', 'Bernard', 'Chloé', NULL, 'Suisse'),
(134, 'camille.martin@gmail.com', 'Martin', 'Camille', '35', 'France'),
(135, 'sacha.petit@gmail.com', 'Petit', 'Sacha', '35', 'France'),
(136, 'sacha.michel@gmail.com', 'Michel', 'Sacha', '29', 'France'),
(137, 'ines.lefebvre@gmail.com', 'Lefebvre', 'Inès', '29', 'France'),
(138, 'louis.garnier@gmail.com', 'Garnier', 'Louis', '22', 'France'),
(139, 'gabriel.roux@gmail.com', 'Roux', 'Gabriel', '75', 'France'),
(140, 'anna.garnier@gmail.com', 'Garnier', 'Anna', '56', 'France'),
(141, 'lea.richard@gmail.com', 'Richard', 'Léa', '22', 'France'),
(142, 'lucas.le.gall@gmail.com', 'Le Gall', 'Lucas', '22', 'France'),
(143, 'lina.petit@gmail.com', 'Petit', 'Lina', '75', 'France'),
(144, 'arthur.dubois@gmail.com', 'Dubois', 'Arthur', '35', 'France'),
(145, 'louise.moreau@gmail.com', 'Moreau', 'Louise', '29', 'France'),
(146, 'paul.david@gmail.com', 'David', 'Paul', '22', 'France'),
(147, 'rose.petit@gmail.com', 'Petit', 'Rose', '29', 'France'),
(148, 'mael.masson@gmail.com', 'Masson', 'Maël', '22', 'France'),
(149, 'lina.martin@gmail.com', 'Martin', 'Lina', '29', 'France'),
(150, 'noah.dubois@gmail.com', 'Dubois', 'Noah', '44', 'France'),
(151, 'raphael.bernard@gmail.com', 'Bernard', 'Raphaël', '44', 'France'),
(152, 'paul.lefebvre@gmail.com', 'Lefebvre', 'Paul', '22', 'France'),
(153, 'mael.bertrand@gmail.com', 'Bertrand', 'Maël', '29', 'France'),
(154, 'paul.masson@gmail.com', 'Masson', 'Paul', '35', 'France'),
(155, 'lina.masson@gmail.com', 'Masson', 'Lina', '44', 'France'),
(156, 'mael.nguyen@gmail.com', 'Nguyen', 'Maël', NULL, 'Canada'),
(157, 'rose.chevalier@gmail.com', 'Chevalier', 'Rose', '22', 'France'),
(158, 'jules.nguyen@gmail.com', 'Nguyen', 'Jules', NULL, 'Belgique'),
(159, 'manon.le.goff@gmail.com', 'Le Goff', 'Manon', NULL, 'Canada'),
(160, 'ines.leroy@gmail.com', 'Leroy', 'Inès', '29', 'France'),
(161, 'camille.david@gmail.com', 'David', 'Camille', NULL, 'Belgique'),
(162, 'manon.bernard@gmail.com', 'Bernard', 'Manon', '35', 'France'),
(163, 'mael.diallo@gmail.com', 'Diallo', 'Maël', '56', 'France'),
(164, 'louise.benali@gmail.com', 'Benali', 'Louise', '22', 'France'),
(165, 'nathan.david@gmail.com', 'David', 'Nathan', '29', 'France'),
(166, 'mael.bonnet@gmail.com', 'Bonnet', 'Maël', '22', 'France'),
(167, 'adam.bertrand@gmail.com', 'Bertrand', 'Adam', '35', 'France'),
(168, 'louis.michel@gmail.com', 'Michel', 'Louis', '22', 'France'),
(169, 'lucas.garnier@gmail.com', 'Garnier', 'Lucas', '29', 'France'),
(170, 'mohamed.bonnet@gmail.com', 'Bonnet', 'Mohamed', NULL, 'Canada'),
(171, 'raphael.durand@gmail.com', 'Durand', 'Raphaël', '35', 'France'),
(172, 'sarah.david@gmail.com', 'David', 'Sarah', NULL, 'Burundi'),
(173, 'louis.diallo@gmail.com', 'Diallo', 'Louis', '29', 'France'),
(174, 'louis.moreau@gmail.com', 'Moreau', 'Louis', '44', 'France'),
(175, 'mohamed.robert@gmail.com', 'Robert', 'Mohamed', '29', 'France'),
(176, 'louise.garnier@gmail.com', 'Garnier', 'Louise', '22', 'France'),
(177, 'nathan.dubois@gmail.com', 'Dubois', 'Nathan', NULL, 'Burundi'),
(178, 'arthur.benali@gmail.com', 'Benali', 'Arthur', NULL, 'Suisse'),
(179, 'lucas.roux@gmail.com', 'Roux', 'Lucas', '29', 'France'),
(180, 'adam.david@gmail.com', 'David', 'Adam', '29', 'France'),
(181, 'noah.francois@gmail.com', 'François', 'Noah', '56', 'France'),
(182, 'clara.diallo@gmail.com', 'Diallo', 'Clara', NULL, 'Belgique'),
(183, 'sacha.bertrand@gmail.com', 'Bertrand', 'Sacha', '29', 'France'),
(184, 'rose.le.goff@gmail.com', 'Le Goff', 'Rose', '29', 'France'),
(185, 'rose.garnier@gmail.com', 'Garnier', 'Rose', '35', 'France'),
(186, 'adam.roux@gmail.com', 'Roux', 'Adam', NULL, 'Belgique'),
(187, 'jules.francois@gmail.com', 'François', 'Jules', '69', 'France'),
(188, 'adam.masson@gmail.com', 'Masson', 'Adam', '29', 'France'),
(189, 'camille.bertrand@gmail.com', 'Bertrand', 'Camille', NULL, 'Canada'),
(190, 'hugo.petit@gmail.com', 'Petit', 'Hugo', '29', 'France'),
(191, 'lucas.leroy@gmail.com', 'Leroy', 'Lucas', NULL, 'Suisse'),
(192, 'hugo.richard@gmail.com', 'Richard', 'Hugo', '22', 'France'),
(193, 'jade.le.gall@gmail.com', 'Le Gall', 'Jade', '69', 'France'),
(194, 'hugo.le.roux@gmail.com', 'Le Roux', 'Hugo', '29', 'France'),
(195, 'jade.francois@gmail.com', 'François', 'Jade', '29', 'France'),
(196, 'sacha.le.gall@gmail.com', 'Le Gall', 'Sacha', '29', 'France'),
(197, 'louise.david@gmail.com', 'David', 'Louise', '29', 'France'),
(198, 'mohamed.richard@gmail.com', 'Richard', 'Mohamed', '29', 'France'),
(199, 'arthur.francois@gmail.com', 'François', 'Arthur', '44', 'France'),
(200, 'lea.martin@gmail.com', 'Martin', 'Léa', '56', 'France'),
(203, 'carl@gmail.com', '', '', '', 'Italie'),
(204, 'anthonykanaan@gmail.com', 'kanaan', 'anthony', '29', 'Liban');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vue_tickets`
-- (See below for the actual view)
--
CREATE TABLE `vue_tickets` (
`tic_id` int(11)
,`tic_vis_matr` char(6)
,`tic_mdp` char(15)
,`tic_date` datetime
,`com_texte` varchar(500)
,`vis_nom` varchar(80)
,`vis_prenom` varchar(80)
,`vis_email` varchar(300)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `t_actualite_act`
--
ALTER TABLE `t_actualite_act`
  ADD PRIMARY KEY (`act_id`),
  ADD UNIQUE KEY `act_id_UNIQUE` (`act_id`),
  ADD KEY `fk_t_actualite_act_t_compte_cpt1_idx` (`cpt_id`);

--
-- Indexes for table `t_association`
--
ALTER TABLE `t_association`
  ADD PRIMARY KEY (`exp_id`,`oeuv_id`),
  ADD KEY `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_oeuvre_oeuv1_idx` (`oeuv_id`),
  ADD KEY `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_exposant_exp1_idx` (`exp_id`);

--
-- Indexes for table `t_commentaire_com`
--
ALTER TABLE `t_commentaire_com`
  ADD PRIMARY KEY (`tic_id`),
  ADD UNIQUE KEY `tic_id_UNIQUE` (`tic_id`),
  ADD KEY `fk_t_commentaire_com_t_ticket_tic1_idx` (`tic_id`);

--
-- Indexes for table `t_compte_cpt`
--
ALTER TABLE `t_compte_cpt`
  ADD PRIMARY KEY (`cpt_id`),
  ADD UNIQUE KEY `cpt_pseudo_UNIQUE` (`cpt_pseudo`);

--
-- Indexes for table `t_exposant_exp`
--
ALTER TABLE `t_exposant_exp`
  ADD PRIMARY KEY (`exp_id`),
  ADD UNIQUE KEY `exp_code_UNIQUE` (`exp_code`),
  ADD KEY `fk_t_exposant_exp_t_compte_cpt1_idx` (`cpt_id`);

--
-- Indexes for table `t_langue_lang`
--
ALTER TABLE `t_langue_lang`
  ADD PRIMARY KEY (`lang_id`),
  ADD UNIQUE KEY `lang_code_UNIQUE` (`lang_code`);

--
-- Indexes for table `t_oeuvre_cat`
--
ALTER TABLE `t_oeuvre_cat`
  ADD PRIMARY KEY (`cat_id`),
  ADD KEY `fk_t_oeuvre_cat_t_exposant_exp1_idx` (`exp_id`);

--
-- Indexes for table `t_oeuvre_oeuv`
--
ALTER TABLE `t_oeuvre_oeuv`
  ADD PRIMARY KEY (`oeuv_id`),
  ADD UNIQUE KEY `oeuvr_code_UNIQUE` (`oeuv_code`);

--
-- Indexes for table `t_presentation_pres`
--
ALTER TABLE `t_presentation_pres`
  ADD PRIMARY KEY (`pres_id`,`cpt_id`),
  ADD KEY `fk_t_presentation_pres_t_compte_cpt1_idx` (`cpt_id`);

--
-- Indexes for table `t_profil_pfl`
--
ALTER TABLE `t_profil_pfl`
  ADD PRIMARY KEY (`cpt_id`);

--
-- Indexes for table `t_reseau_res`
--
ALTER TABLE `t_reseau_res`
  ADD PRIMARY KEY (`res_id`),
  ADD KEY `fk_t_reseau_res_t_exposant_exp1_idx` (`exp_id`);

--
-- Indexes for table `t_ticket_tic`
--
ALTER TABLE `t_ticket_tic`
  ADD PRIMARY KEY (`tic_id`),
  ADD UNIQUE KEY `tick_vis_matr_UNIQUE` (`tic_vis_matr`),
  ADD KEY `fk_t_ticket_tic_t_compte_cpt1_idx` (`cpt_id`),
  ADD KEY `fk_t_ticket_tic_t_visteur_vis1_idx` (`vis_id`);

--
-- Indexes for table `t_traduction`
--
ALTER TABLE `t_traduction`
  ADD PRIMARY KEY (`oeuv_id`,`lang_id`),
  ADD KEY `fk_t_oeuvre_oeuv_has_t_langue_lang_t_langue_lang1_idx` (`lang_id`),
  ADD KEY `fk_t_oeuvre_oeuv_has_t_langue_lang_t_oeuvre_oeuv1_idx` (`oeuv_id`);

--
-- Indexes for table `t_visiteur_vis`
--
ALTER TABLE `t_visiteur_vis`
  ADD PRIMARY KEY (`vis_id`),
  ADD UNIQUE KEY `vis_email` (`vis_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `t_actualite_act`
--
ALTER TABLE `t_actualite_act`
  MODIFY `act_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `t_compte_cpt`
--
ALTER TABLE `t_compte_cpt`
  MODIFY `cpt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `t_exposant_exp`
--
ALTER TABLE `t_exposant_exp`
  MODIFY `exp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `t_langue_lang`
--
ALTER TABLE `t_langue_lang`
  MODIFY `lang_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `t_oeuvre_cat`
--
ALTER TABLE `t_oeuvre_cat`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `t_oeuvre_oeuv`
--
ALTER TABLE `t_oeuvre_oeuv`
  MODIFY `oeuv_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `t_profil_pfl`
--
ALTER TABLE `t_profil_pfl`
  MODIFY `cpt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `t_ticket_tic`
--
ALTER TABLE `t_ticket_tic`
  MODIFY `tic_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1137;

--
-- AUTO_INCREMENT for table `t_visiteur_vis`
--
ALTER TABLE `t_visiteur_vis`
  MODIFY `vis_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=207;

-- --------------------------------------------------------

--
-- Structure for view `vue_tickets`
--
DROP TABLE IF EXISTS `vue_tickets`;

<<<<<<< HEAD
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vue_tickets`  AS SELECT `t_ticket_tic`.`tic_id` AS `tic_id`, `t_ticket_tic`.`tic_vis_matr` AS `tic_vis_matr`, `t_ticket_tic`.`tic_mdp` AS `tic_mdp`, `t_ticket_tic`.`tic_date` AS `tic_date`, `t_commentaire_com`.`com_texte` AS `com_texte`, `t_visiteur_vis`.`vis_nom` AS `vis_nom`, `t_visiteur_vis`.`vis_prenom` AS `vis_prenom`, `t_visiteur_vis`.`vis_email` AS `vis_email` FROM ((`t_ticket_tic` left join `t_commentaire_com` on(`t_ticket_tic`.`tic_id` = `t_commentaire_com`.`tic_id`)) left join `t_visiteur_vis` on(`t_ticket_tic`.`vis_id` = `t_visiteur_vis`.`vis_id`)) ;
=======
CREATE ALGORITHM=UNDEFINED DEFINER=`Qriosity`@`%` SQL SECURITY DEFINER VIEW `vue_tickets`  AS SELECT `t_ticket_tic`.`tic_id` AS `tic_id`, `t_ticket_tic`.`tic_vis_matr` AS `tic_vis_matr`, `t_ticket_tic`.`tic_mdp` AS `tic_mdp`, `t_ticket_tic`.`tic_date` AS `tic_date`, `t_commentaire_com`.`com_texte` AS `com_texte`, `t_visiteur_vis`.`vis_nom` AS `vis_nom`, `t_visiteur_vis`.`vis_prenom` AS `vis_prenom`, `t_visiteur_vis`.`vis_email` AS `vis_email` FROM ((`t_ticket_tic` left join `t_commentaire_com` on(`t_ticket_tic`.`tic_id` = `t_commentaire_com`.`tic_id`)) left join `t_visiteur_vis` on(`t_ticket_tic`.`vis_id` = `t_visiteur_vis`.`vis_id`)) ;
>>>>>>> 38a0d1bdd7ab07dd35a8d027f2942a423344d388

--
-- Constraints for dumped tables
--

--
-- Constraints for table `t_actualite_act`
--
ALTER TABLE `t_actualite_act`
  ADD CONSTRAINT `fk_t_actualite_act_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_association`
--
ALTER TABLE `t_association`
  ADD CONSTRAINT `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_exposant_exp1` FOREIGN KEY (`exp_id`) REFERENCES `t_exposant_exp` (`exp_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_oeuvre_oeuv1` FOREIGN KEY (`oeuv_id`) REFERENCES `t_oeuvre_oeuv` (`oeuv_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_commentaire_com`
--
ALTER TABLE `t_commentaire_com`
  ADD CONSTRAINT `fk_t_commentaire_com_t_ticket_tic1` FOREIGN KEY (`tic_id`) REFERENCES `t_ticket_tic` (`tic_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_exposant_exp`
--
ALTER TABLE `t_exposant_exp`
  ADD CONSTRAINT `fk_t_exposant_exp_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_oeuvre_cat`
--
ALTER TABLE `t_oeuvre_cat`
  ADD CONSTRAINT `fk_t_oeuvre_cat_t_exposant_exp1` FOREIGN KEY (`exp_id`) REFERENCES `t_exposant_exp` (`exp_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_presentation_pres`
--
ALTER TABLE `t_presentation_pres`
  ADD CONSTRAINT `fk_t_presentation_pres_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_profil_pfl`
--
ALTER TABLE `t_profil_pfl`
  ADD CONSTRAINT `fk_t_profil_pfl_t_compte_cpt` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_reseau_res`
--
ALTER TABLE `t_reseau_res`
  ADD CONSTRAINT `fk_t_reseau_res_t_exposant_exp1` FOREIGN KEY (`exp_id`) REFERENCES `t_exposant_exp` (`exp_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_ticket_tic`
--
ALTER TABLE `t_ticket_tic`
  ADD CONSTRAINT `fk_t_ticket_tic_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_t_ticket_tic_t_visteur_vis1` FOREIGN KEY (`vis_id`) REFERENCES `t_visiteur_vis` (`vis_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `t_traduction`
--
ALTER TABLE `t_traduction`
  ADD CONSTRAINT `fk_t_oeuvre_oeuv_has_t_langue_lang_t_langue_lang1` FOREIGN KEY (`lang_id`) REFERENCES `t_langue_lang` (`lang_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_t_oeuvre_oeuv_has_t_langue_lang_t_oeuvre_oeuv1` FOREIGN KEY (`oeuv_id`) REFERENCES `t_oeuvre_oeuv` (`oeuv_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
<<<<<<< HEAD
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
=======
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
>>>>>>> 38a0d1bdd7ab07dd35a8d027f2942a423344d388
