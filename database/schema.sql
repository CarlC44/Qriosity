SET NAMES utf8mb4;

CREATE TABLE `t_actualite_act` (
  `act_id` int(11) NOT NULL,
  `cpt_id` int(11) NOT NULL,
  `act_titre` varchar(80) NOT NULL,
  `act_texte` varchar(500) DEFAULT NULL,
  `act_date` datetime NOT NULL,
  `act_etat` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_association` (
  `exp_id` int(11) NOT NULL,
  `oeuv_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_commentaire_com` (
  `tic_id` int(11) NOT NULL,
  `com_texte` varchar(500) NOT NULL,
  `com_date` date NOT NULL,
  `com_etat` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_compte_cpt` (
  `cpt_id` int(11) NOT NULL,
  `cpt_pseudo` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `cpt_mdp` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_exposant_exp` (
  `exp_id` int(11) NOT NULL,
  `cpt_id` int(11) NOT NULL,
  `exp_code` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `exp_nom` varchar(80) NOT NULL,
  `exp_prenom` varchar(80) DEFAULT NULL,
  `exp_photo` varchar(255) DEFAULT NULL,
  `exp_bio` varchar(255) DEFAULT NULL,
  `exp_site` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_langue_lang` (
  `lang_id` int(11) NOT NULL,
  `lang_code` char(2) NOT NULL,
  `lang_nom` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_oeuvre_cat` (
  `cat_id` int(11) NOT NULL,
  `exp_id` int(11) NOT NULL,
  `cat_img` varchar(300) DEFAULT NULL,
  `cat_prix` double NOT NULL,
  `cat_descrp` varchar(300) DEFAULT NULL,
  `cat_dispo` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_oeuvre_oeuv` (
  `oeuv_id` int(11) NOT NULL,
  `oeuv_code` char(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `oeuv_titre` varchar(150) NOT NULL,
  `oeuv_descript` varchar(300) NOT NULL,
  `oeuv_img` varchar(300) DEFAULT NULL,
  `ouev_type` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_profil_pfl` (
  `cpt_id` int(11) NOT NULL,
  `pfl_nom` varchar(80) NOT NULL,
  `pfl_prenom` varchar(80) NOT NULL,
  `pfl_valide` char(1) NOT NULL,
  `pfl_date` date NOT NULL,
  `pfl_role` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_reseau_res` (
  `res_id` int(11) NOT NULL,
  `exp_id` int(11) NOT NULL,
  `res_type` varchar(50) NOT NULL,
  `res_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_ticket_tic` (
  `tic_id` int(11) NOT NULL,
  `cpt_id` int(11) NOT NULL,
  `vis_id` int(11) DEFAULT NULL,
  `tic_date` datetime NOT NULL,
  `tic_mdp` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `tic_vis_matr` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_traduction` (
  `oeuv_id` int(11) NOT NULL,
  `lang_id` int(11) NOT NULL,
  `traduction` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `t_visiteur_vis` (
  `vis_id` int(11) NOT NULL,
  `vis_email` varchar(300) NOT NULL,
  `vis_nom` varchar(80) DEFAULT NULL,
  `vis_prenom` varchar(80) DEFAULT NULL,
  `vis_depart` varchar(3) DEFAULT NULL,
  `vis_pays` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `t_actualite_act`
  ADD PRIMARY KEY (`act_id`),
  ADD UNIQUE KEY `act_id_UNIQUE` (`act_id`),
  ADD KEY `fk_t_actualite_act_t_compte_cpt1_idx` (`cpt_id`);

ALTER TABLE `t_association`
  ADD PRIMARY KEY (`exp_id`,`oeuv_id`),
  ADD KEY `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_oeuvre_oeuv1_idx` (`oeuv_id`),
  ADD KEY `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_exposant_exp1_idx` (`exp_id`);

ALTER TABLE `t_commentaire_com`
  ADD PRIMARY KEY (`tic_id`),
  ADD UNIQUE KEY `tic_id_UNIQUE` (`tic_id`),
  ADD KEY `fk_t_commentaire_com_t_ticket_tic1_idx` (`tic_id`);

ALTER TABLE `t_compte_cpt`
  ADD PRIMARY KEY (`cpt_id`),
  ADD UNIQUE KEY `cpt_pseudo_UNIQUE` (`cpt_pseudo`);

ALTER TABLE `t_exposant_exp`
  ADD PRIMARY KEY (`exp_id`),
  ADD UNIQUE KEY `exp_code_UNIQUE` (`exp_code`),
  ADD KEY `fk_t_exposant_exp_t_compte_cpt1_idx` (`cpt_id`);

ALTER TABLE `t_langue_lang`
  ADD PRIMARY KEY (`lang_id`),
  ADD UNIQUE KEY `lang_code_UNIQUE` (`lang_code`);

ALTER TABLE `t_oeuvre_cat`
  ADD PRIMARY KEY (`cat_id`),
  ADD KEY `fk_t_oeuvre_cat_t_exposant_exp1_idx` (`exp_id`);

ALTER TABLE `t_oeuvre_oeuv`
  ADD PRIMARY KEY (`oeuv_id`),
  ADD UNIQUE KEY `oeuvr_code_UNIQUE` (`oeuv_code`);

ALTER TABLE `t_presentation_pres`
  ADD PRIMARY KEY (`pres_id`,`cpt_id`),
  ADD KEY `fk_t_presentation_pres_t_compte_cpt1_idx` (`cpt_id`);

ALTER TABLE `t_profil_pfl`
  ADD PRIMARY KEY (`cpt_id`);

ALTER TABLE `t_reseau_res`
  ADD PRIMARY KEY (`res_id`),
  ADD KEY `fk_t_reseau_res_t_exposant_exp1_idx` (`exp_id`);

ALTER TABLE `t_ticket_tic`
  ADD PRIMARY KEY (`tic_id`),
  ADD UNIQUE KEY `tick_vis_matr_UNIQUE` (`tic_vis_matr`),
  ADD KEY `fk_t_ticket_tic_t_compte_cpt1_idx` (`cpt_id`),
  ADD KEY `fk_t_ticket_tic_t_visteur_vis1_idx` (`vis_id`);

ALTER TABLE `t_traduction`
  ADD PRIMARY KEY (`oeuv_id`,`lang_id`),
  ADD KEY `fk_t_oeuvre_oeuv_has_t_langue_lang_t_langue_lang1_idx` (`lang_id`),
  ADD KEY `fk_t_oeuvre_oeuv_has_t_langue_lang_t_oeuvre_oeuv1_idx` (`oeuv_id`);

ALTER TABLE `t_visiteur_vis`
  ADD PRIMARY KEY (`vis_id`),
  ADD UNIQUE KEY `vis_email` (`vis_email`);

ALTER TABLE `t_actualite_act`
  MODIFY `act_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_compte_cpt`
  MODIFY `cpt_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_exposant_exp`
  MODIFY `exp_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_langue_lang`
  MODIFY `lang_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_oeuvre_cat`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_oeuvre_oeuv`
  MODIFY `oeuv_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_profil_pfl`
  MODIFY `cpt_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_ticket_tic`
  MODIFY `tic_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_visiteur_vis`
  MODIFY `vis_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `t_actualite_act`
  ADD CONSTRAINT `fk_t_actualite_act_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_association`
  ADD CONSTRAINT `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_exposant_exp1` FOREIGN KEY (`exp_id`) REFERENCES `t_exposant_exp` (`exp_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_t_exposant_exp_has_t_oeuvre_oeuv_t_oeuvre_oeuv1` FOREIGN KEY (`oeuv_id`) REFERENCES `t_oeuvre_oeuv` (`oeuv_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_commentaire_com`
  ADD CONSTRAINT `fk_t_commentaire_com_t_ticket_tic1` FOREIGN KEY (`tic_id`) REFERENCES `t_ticket_tic` (`tic_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_exposant_exp`
  ADD CONSTRAINT `fk_t_exposant_exp_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_oeuvre_cat`
  ADD CONSTRAINT `fk_t_oeuvre_cat_t_exposant_exp1` FOREIGN KEY (`exp_id`) REFERENCES `t_exposant_exp` (`exp_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_presentation_pres`
  ADD CONSTRAINT `fk_t_presentation_pres_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_profil_pfl`
  ADD CONSTRAINT `fk_t_profil_pfl_t_compte_cpt` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_reseau_res`
  ADD CONSTRAINT `fk_t_reseau_res_t_exposant_exp1` FOREIGN KEY (`exp_id`) REFERENCES `t_exposant_exp` (`exp_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_ticket_tic`
  ADD CONSTRAINT `fk_t_ticket_tic_t_compte_cpt1` FOREIGN KEY (`cpt_id`) REFERENCES `t_compte_cpt` (`cpt_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_t_ticket_tic_t_visteur_vis1` FOREIGN KEY (`vis_id`) REFERENCES `t_visiteur_vis` (`vis_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `t_traduction`
  ADD CONSTRAINT `fk_t_oeuvre_oeuv_has_t_langue_lang_t_langue_lang1` FOREIGN KEY (`lang_id`) REFERENCES `t_langue_lang` (`lang_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_t_oeuvre_oeuv_has_t_langue_lang_t_oeuvre_oeuv1` FOREIGN KEY (`oeuv_id`) REFERENCES `t_oeuvre_oeuv` (`oeuv_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

CREATE VIEW vue_tickets AS
SELECT tic_id, tic_vis_matr, tic_mdp, tic_date, com_texte, vis_nom, vis_prenom, vis_email
FROM t_ticket_tic LEFT JOIN t_commentaire_com USING (tic_id)
LEFT JOIN t_visiteur_vis USING (vis_id);

-- La séquence ne réutilise pas les numéros des tickets supprimés.
CREATE SEQUENCE numero_ticket START WITH 1 MAXVALUE 99999 NOCYCLE NOCACHE;
DELIMITER $$
CREATE TRIGGER matricule_ticket BEFORE INSERT ON t_ticket_tic FOR EACH ROW
BEGIN
    SET NEW.tic_vis_matr = CONCAT('V', LPAD(NEXT VALUE FOR numero_ticket, 5, '0'));
END$$

CREATE FUNCTION nb_tick(id INT) RETURNS INT READS SQL DATA
BEGIN
    DECLARE visiteur INT DEFAULT NULL;
    SET visiteur = (SELECT vis_id FROM t_ticket_tic WHERE tic_id = id);
    IF visiteur IS NULL THEN RETURN -1; END IF;
    RETURN (SELECT COUNT(*) FROM t_ticket_tic WHERE vis_id = visiteur);
END$$

CREATE FUNCTION nom_exp(oev INT) RETURNS TEXT READS SQL DATA
BEGIN
    RETURN (SELECT GROUP_CONCAT(exp_nom) FROM t_exposant_exp JOIN t_association USING (exp_id)
            WHERE oeuv_id = oev);
END$$

CREATE PROCEDURE `del_ticket` (IN `p_tic_id` INT)   BEGIN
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

CREATE PROCEDURE `form_commentaire` (IN `p_matricule` CHAR(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, IN `p_mdp` CHAR(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, IN `p_commentaire` VARCHAR(500), IN `p_email` VARCHAR(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci, IN `p_prenom` VARCHAR(80), IN `p_nom` VARCHAR(80), IN `p_departement` CHAR(3), IN `pays` VARCHAR(100), OUT `res` INT)   BEGIN

    DECLARE v_tk_id INT DEFAULT NULL;
    DECLARE v_date_tk DATETIME DEFAULT NULL;
    DECLARE v_vis_id INT DEFAULT NULL;

    -- Recherche du ticket
    SELECT tic_id, tic_date
    INTO v_tk_id, v_date_tk
    FROM t_ticket_tic
    WHERE tic_vis_matr = p_matricule
      AND tic_mdp = p_mdp FOR UPDATE;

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
DELIMITER ;
