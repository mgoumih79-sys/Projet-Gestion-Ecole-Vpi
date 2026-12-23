-- ============================================================
-- Gestion d'école VPI : création de la base et données de test
-- Données fictives (noms, téléphones, e-mails inventés)
--
-- Mot de passe de TOUS les comptes : vpi2026
--   Admin       admin@vpi.test
--   Secrétaire  secretaire@vpi.test
--   Professeur  youssef.elamrani@vpi.test
--   Étudiant    1001   (numéro d'étudiant)
--
-- ATTENTION : ce script supprime puis recrée la base gestion_ecole.
-- ============================================================

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS gestion_ecole;
CREATE DATABASE gestion_ecole CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestion_ecole;

-- ============================================================
-- PARTIE 1 : CRÉATION DES TABLES
-- ============================================================

-- 1. Filières
CREATE TABLE filiere (
    id_filiere      INT AUTO_INCREMENT PRIMARY KEY,
    nom_filiere     VARCHAR(50) NOT NULL UNIQUE,
    duree_formation INT NOT NULL CHECK (duree_formation > 0)   -- en mois
) ENGINE=InnoDB;

-- 2. Classes
CREATE TABLE classe (
    id_classe     INT AUTO_INCREMENT PRIMARY KEY,
    nom_classe    VARCHAR(30) NOT NULL,
    niveau_etudes VARCHAR(30) NOT NULL,
    capacite_max  INT NOT NULL CHECK (capacite_max > 0),
    id_filiere    INT NOT NULL,
    FOREIGN KEY (id_filiere) REFERENCES filiere(id_filiere) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 3. Professeurs
CREATE TABLE professeur (
    id_professeur     INT AUTO_INCREMENT PRIMARY KEY,
    nom_professeur    VARCHAR(50) NOT NULL,
    prenom_professeur VARCHAR(50) NOT NULL,
    sexe_professeur   ENUM('Homme','Femme') NOT NULL,
    tel_professeur    VARCHAR(15) NULL,
    email_professeur  VARCHAR(100) NOT NULL UNIQUE,
    specialite        VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- 4. Modules (id_professeur est NULL tant que le module n'est pas affecté)
CREATE TABLE module (
    id_module      INT AUTO_INCREMENT PRIMARY KEY,
    nom_module     VARCHAR(50) NOT NULL,
    description    VARCHAR(255) NULL,
    volume_horaire INT NOT NULL CHECK (volume_horaire > 0),    -- en heures
    coefficient    DECIMAL(4,2) NOT NULL CHECK (coefficient > 0),
    id_filiere     INT NOT NULL,
    id_professeur  INT NULL,
    FOREIGN KEY (id_filiere) REFERENCES filiere(id_filiere) ON DELETE RESTRICT,
    FOREIGN KEY (id_professeur) REFERENCES professeur(id_professeur) ON DELETE SET NULL
) ENGINE=InnoDB;

-- 5. Étudiants (la numérotation commence à 1001)
CREATE TABLE etudiant (
    id_etudiant      INT AUTO_INCREMENT PRIMARY KEY,
    nom_etudiant     VARCHAR(50) NOT NULL,
    prenom_etudiant  VARCHAR(50) NOT NULL,
    sexe_etudiant    ENUM('Homme','Femme') NOT NULL,
    tel_etudiant     VARCHAR(15) NULL,
    email_etudiant   VARCHAR(100) NULL UNIQUE,
    adresse_etudiant VARCHAR(150) NULL,
    date_naissance   DATE NOT NULL,
    lieu_naissance   VARCHAR(50) NULL,
    id_classe        INT NOT NULL,
    FOREIGN KEY (id_classe) REFERENCES classe(id_classe) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=1001;

-- 6. Évaluations
CREATE TABLE evaluation (
    id_evaluation   INT AUTO_INCREMENT PRIMARY KEY,
    type_evaluation ENUM('Contrôle continu','Examen final') NOT NULL,
    date_evaluation DATE NOT NULL,
    id_module       INT NOT NULL,
    id_classe       INT NOT NULL,
    FOREIGN KEY (id_module) REFERENCES module(id_module) ON DELETE RESTRICT,
    FOREIGN KEY (id_classe) REFERENCES classe(id_classe) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 7. Notes (clé primaire composée : une seule note par étudiant et par évaluation)
CREATE TABLE note (
    id_evaluation INT NOT NULL,
    id_etudiant   INT NOT NULL,
    valeur        DECIMAL(4,2) NOT NULL CHECK (valeur BETWEEN 0 AND 20),
    PRIMARY KEY (id_evaluation, id_etudiant),
    FOREIGN KEY (id_evaluation) REFERENCES evaluation(id_evaluation) ON DELETE CASCADE,
    FOREIGN KEY (id_etudiant) REFERENCES etudiant(id_etudiant) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 8. Absences
CREATE TABLE absence (
    id_absence           INT AUTO_INCREMENT PRIMARY KEY,
    date_absence         DATE NOT NULL,
    duree_absence        DECIMAL(4,2) NOT NULL CHECK (duree_absence > 0),   -- en heures
    motif                VARCHAR(255) NULL,
    statut_justification ENUM('Non justifiée','En attente','Justifiée') NOT NULL DEFAULT 'Non justifiée',
    id_etudiant          INT NOT NULL,
    FOREIGN KEY (id_etudiant) REFERENCES etudiant(id_etudiant) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 9. Utilisateurs (comptes de connexion)
CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    identifiant    VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe   VARCHAR(255) NOT NULL,                      -- password_hash()
    role           ENUM('admin','secretaire','professeur','etudiant') NOT NULL,
    actif          TINYINT(1) NOT NULL DEFAULT 1,
    id_etudiant    INT NULL UNIQUE,
    id_professeur  INT NULL UNIQUE,
    FOREIGN KEY (id_etudiant) REFERENCES etudiant(id_etudiant) ON DELETE CASCADE,
    FOREIGN KEY (id_professeur) REFERENCES professeur(id_professeur) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- PARTIE 2 : DONNÉES DE TEST
-- ============================================================

-- Filières (5)
INSERT INTO filiere
    (id_filiere, nom_filiere, duree_formation)
VALUES
    (1, 'Développement Digital', 24),
    (2, 'Infrastructure Digitale', 24),
    (3, 'Gestion des Entreprises', 24),
    (4, 'Marketing Digital', 12),
    (5, 'Design Graphique', 12);

-- Classes : MD101 est pleine, DD102 est vide (7)
INSERT INTO classe
    (id_classe, nom_classe, niveau_etudes, capacite_max, id_filiere)
VALUES
    (1, 'DD101', '1ère année', 25, 1),
    (2, 'DD201', '2ème année', 25, 1),
    (3, 'ID101', '1ère année', 20, 2),
    (4, 'GE101', '1ère année', 30, 3),
    (5, 'GE201', '2ème année', 30, 3),
    (6, 'MD101', '1ère année', 5, 4),
    (7, 'DD102', '1ère année', 25, 1);

-- Professeurs (16)
INSERT INTO professeur
    (id_professeur, nom_professeur, prenom_professeur, sexe_professeur, tel_professeur, email_professeur, specialite)
VALUES
    (1, 'El Amrani', 'Youssef', 'Homme', '0600000101', 'youssef.elamrani@vpi.test', 'Développement PHP'),
    (2, 'Bennani', 'Salma', 'Femme', '0600000102', 'salma.bennani@vpi.test', 'Développement front-end'),
    (3, 'Tazi', 'Karim', 'Homme', '0600000103', 'karim.tazi@vpi.test', 'Bases de données'),
    (4, 'Alaoui', 'Nadia', 'Femme', '0600000104', 'nadia.alaoui@vpi.test', 'Algorithmique'),
    (5, 'Chraibi', 'Omar', 'Homme', '0600000105', 'omar.chraibi@vpi.test', 'Réseaux informatiques'),
    (6, 'Idrissi', 'Hanane', 'Femme', '0600000106', 'hanane.idrissi@vpi.test', 'Systèmes Linux'),
    (7, 'Berrada', 'Mehdi', 'Homme', '0600000107', 'mehdi.berrada@vpi.test', 'Cybersécurité'),
    (8, 'Fassi', 'Laila', 'Femme', '0600000108', 'laila.fassi@vpi.test', 'Comptabilité'),
    (9, 'Lahlou', 'Rachid', 'Homme', '0600000109', 'rachid.lahlou@vpi.test', 'Droit des affaires'),
    (10, 'Ouazzani', 'Samira', 'Femme', '0600000110', 'samira.ouazzani@vpi.test', 'Management'),
    (11, 'Benjelloun', 'Hicham', 'Homme', '0600000111', 'hicham.benjelloun@vpi.test', 'Statistiques'),
    (12, 'Kettani', 'Imane', 'Femme', '0600000112', 'imane.kettani@vpi.test', 'Marketing digital'),
    (13, 'Sefrioui', 'Anas', 'Homme', '0600000113', 'anas.sefrioui@vpi.test', 'Référencement web'),
    (14, 'El Mansouri', 'Fatima Zahra', 'Femme', '0600000114', 'fatimazahra.elmansouri@vpi.test', 'Communication'),
    (15, 'Naciri', 'Abdellah', 'Homme', '0600000115', 'abdellah.naciri@vpi.test', 'Anglais professionnel'),
    (16, 'Ziani', 'Houda', 'Femme', '0600000116', 'houda.ziani@vpi.test', 'Gestion de projet');

-- Modules : les deux derniers ne sont pas encore affectés (18)
INSERT INTO module
    (id_module, nom_module, description, volume_horaire, coefficient, id_filiere, id_professeur)
VALUES
    (1, 'Programmation PHP et PDO', 'Sites dynamiques avec PHP et MySQL', 120, 3, 1, 1),
    (2, 'HTML, CSS et Bootstrap', 'Création d''interfaces web responsives', 90, 2, 1, 2),
    (3, 'Bases de données MySQL', 'Modélisation et langage SQL', 80, 3, 1, 3),
    (4, 'Algorithmique', 'Bases de la programmation', 100, 2.5, 1, 4),
    (5, 'Gestion de projet agile', 'Méthode Scrum et outils de suivi', 40, 1.5, 1, 16),
    (6, 'Réseaux informatiques', 'Adressage IP, routage et commutation', 110, 3, 2, 5),
    (7, 'Administration Linux', 'Installation et gestion d''un serveur', 90, 2.5, 2, 6),
    (8, 'Sécurité informatique', 'Protection des systèmes et des données', 70, 2, 2, 7),
    (9, 'Anglais technique', 'Vocabulaire de l''informatique', 40, 1, 2, 15),
    (10, 'Comptabilité générale', 'Journal, grand livre et bilan', 120, 3, 3, 8),
    (11, 'Droit des affaires', 'Contrats et sociétés au Maroc', 60, 2, 3, 9),
    (12, 'Management', 'Organisation et gestion d''équipe', 60, 2, 3, 10),
    (13, 'Statistiques', 'Statistiques descriptives', 50, 1.5, 3, 11),
    (14, 'Marketing digital', 'Stratégie et réseaux sociaux', 90, 3, 4, 12),
    (15, 'Référencement web', 'SEO et analyse d''audience', 60, 2, 4, 13),
    (16, 'Communication', 'Communication écrite et orale', 40, 1.5, 4, 14),
    (17, 'Bureautique', 'Word, Excel et PowerPoint', 40, 1, 3, NULL),
    (18, 'Photoshop', 'Retouche et création visuelle', 80, 3, 5, NULL);

-- Étudiants (45)
INSERT INTO etudiant
    (id_etudiant, nom_etudiant, prenom_etudiant, sexe_etudiant, tel_etudiant, email_etudiant, adresse_etudiant, date_naissance, lieu_naissance, id_classe)
VALUES
    (1001, 'Hamdaoui', 'Khalid', 'Homme', '0600000201', 'khalid.hamdaoui@vpi.test', '141 quartier Al Amal, Casablanca', '2008-11-10', 'Kénitra', 1),
    (1002, 'Guerraoui', 'Zineb', 'Femme', '0600000202', 'zineb.guerraoui@vpi.test', '76 avenue des FAR, Casablanca', '2008-07-07', 'El Jadida', 1),
    (1003, 'Zerouali', 'Walid', 'Homme', '0600000203', 'walid.zerouali@vpi.test', '153 quartier Al Amal, Casablanca', '2005-03-21', 'Casablanca', 1),
    (1004, 'Haddad', 'Rania', 'Femme', '0600000204', 'rania.haddad@vpi.test', '67 quartier Al Amal, Casablanca', '2008-06-07', 'El Jadida', 1),
    (1005, 'Khalfi', 'Amine', 'Homme', '0600000205', 'amine.khalfi@vpi.test', '170 rue Al Massira, Casablanca', '2008-07-18', 'Oujda', 1),
    (1006, 'El Fadili', 'Meryem', 'Femme', '0600000206', 'meryem.elfadili@vpi.test', '26 quartier Al Amal, Casablanca', '2007-06-15', 'Safi', 1),
    (1007, 'Baali', 'Achraf', 'Homme', '0600000207', 'achraf.baali@vpi.test', '109 quartier Al Amal, Casablanca', '2007-08-06', 'Béni Mellal', 1),
    (1008, 'Kabbaj', 'Soukaina', 'Femme', '0600000208', 'soukaina.kabbaj@vpi.test', '25 rue Ibn Sina, Casablanca', '2007-08-12', 'Rabat', 1),
    (1009, 'Belhaj', 'Hamza', 'Homme', '0600000209', 'hamza.belhaj@vpi.test', '4 avenue Hassan II, Casablanca', '2008-03-15', 'Béni Mellal', 1),
    (1010, 'Akhrif', 'Lamiae', 'Femme', '0600000210', 'lamiae.akhrif@vpi.test', '22 rue Ibn Sina, Casablanca', '2008-10-18', 'Casablanca', 1),
    (1011, 'Wahbi', 'Zakaria', 'Homme', '0600000211', 'zakaria.wahbi@vpi.test', '140 avenue des FAR, Casablanca', '2005-10-02', 'Marrakech', 1),
    (1012, 'El Khattabi', 'Oumaima', 'Femme', '0600000212', 'oumaima.elkhattabi@vpi.test', '81 quartier Al Amal, Casablanca', '2005-03-01', 'Salé', 2),
    (1013, 'Filali', 'Ilyas', 'Homme', '0600000213', 'ilyas.filali@vpi.test', '122 boulevard Mohammed V, Casablanca', '2004-09-08', 'Béni Mellal', 2),
    (1014, 'Laaroussi', 'Ikram', 'Femme', '0600000214', 'ikram.laaroussi@vpi.test', '172 boulevard Mohammed V, Casablanca', '2005-02-14', 'Tétouan', 2),
    (1015, 'El Malki', 'Bilal', 'Homme', '0600000215', 'bilal.elmalki@vpi.test', '130 rue Oued Sebou, Casablanca', '2004-10-10', 'Nador', 2),
    (1016, 'El Idrissi', 'Asmae', 'Femme', '0600000216', 'asmae.elidrissi@vpi.test', '51 rue Oued Sebou, Casablanca', '2004-09-26', 'Meknès', 2),
    (1017, 'Chafik', 'Taha', 'Homme', '0600000217', 'taha.chafik@vpi.test', '14 rue Al Qods, Casablanca', '2004-07-03', 'Casablanca', 2),
    (1018, 'Bouazza', 'Sara', 'Femme', '0600000218', 'sara.bouazza@vpi.test', '131 quartier Al Amal, Casablanca', '2005-01-01', 'Salé', 2),
    (1019, 'Daoudi', 'Badr', 'Homme', '0600000219', 'badr.daoudi@vpi.test', '32 quartier Al Amal, Casablanca', '2005-08-11', 'Agadir', 2),
    (1020, 'Sebti', 'Safae', 'Femme', '0600000220', 'safae.sebti@vpi.test', '134 rue Ibn Sina, Casablanca', '2006-03-19', 'Oujda', 3),
    (1021, 'Boukili', 'Reda', 'Homme', '0600000221', 'reda.boukili@vpi.test', '60 avenue Hassan II, Casablanca', '2007-08-20', 'Meknès', 3),
    (1022, 'Skalli', 'Doha', 'Femme', '0600000222', 'doha.skalli@vpi.test', '166 boulevard Mohammed V, Casablanca', '2008-01-07', 'Kénitra', 3),
    (1023, 'Fikri', 'Soufiane', 'Homme', '0600000223', 'soufiane.fikri@vpi.test', '165 rue Ibn Sina, Casablanca', '2005-08-28', 'Casablanca', 3),
    (1024, 'Mouline', 'Yousra', 'Femme', '0600000224', 'yousra.mouline@vpi.test', '136 rue Ibn Sina, Casablanca', '2005-03-21', 'Oujda', 3),
    (1025, 'Sabri', 'Anouar', 'Homme', '0600000225', 'anouar.sabri@vpi.test', '48 rue Oued Sebou, Casablanca', '2006-03-22', 'El Jadida', 3),
    (1026, 'Mekouar', 'Kawtar', 'Femme', '0600000226', 'kawtar.mekouar@vpi.test', '21 rue Oued Sebou, Casablanca', '2008-09-14', 'Tanger', 3),
    (1027, 'Ouahbi', 'Othmane', 'Homme', '0600000227', 'othmane.ouahbi@vpi.test', '68 quartier Al Amal, Casablanca', '2006-06-06', 'Tanger', 3),
    (1028, 'Bouchta', 'Malak', 'Femme', '0600000228', 'malak.bouchta@vpi.test', '46 rue Al Qods, Casablanca', '2008-05-15', 'Oujda', 4),
    (1029, 'Azzouzi', 'Ayoub', 'Homme', '0600000229', 'ayoub.azzouzi@vpi.test', '135 avenue des FAR, Casablanca', '2008-08-04', 'Kénitra', 4),
    (1030, 'Amzil', 'Nouhaila', 'Femme', '0600000230', 'nouhaila.amzil@vpi.test', '2 avenue Hassan II, Casablanca', '2005-04-08', 'Safi', 4),
    (1031, 'El Ouafi', 'Nabil', 'Homme', '0600000231', 'nabil.elouafi@vpi.test', '105 boulevard Mohammed V, Casablanca', '2008-11-11', 'Nador', 4),
    (1032, 'Aït Ali', 'Ghita', 'Femme', '0600000232', 'ghita.aitali@vpi.test', '144 rue Ibn Sina, Casablanca', '2007-03-12', 'Casablanca', 4),
    (1033, 'El Harti', 'Marouane', 'Homme', '0600000233', 'marouane.elharti@vpi.test', '146 rue Ibn Sina, Casablanca', '2007-09-25', 'Rabat', 4),
    (1034, 'Karimi', 'Chaimae', 'Femme', '0600000234', 'chaimae.karimi@vpi.test', '172 boulevard Mohammed V, Casablanca', '2007-10-09', 'Tétouan', 4),
    (1035, 'Lamrani', 'Oussama', 'Homme', '0600000235', 'oussama.lamrani@vpi.test', '44 avenue Hassan II, Casablanca', '2005-02-14', 'Rabat', 5),
    (1036, 'Qadiri', 'Hajar', 'Femme', '0600000236', 'hajar.qadiri@vpi.test', '48 avenue Hassan II, Casablanca', '2004-06-24', 'Salé', 5),
    (1037, 'Jabri', 'Ismail', 'Homme', '0600000237', 'ismail.jabri@vpi.test', '17 avenue des FAR, Casablanca', '2005-05-19', 'Kénitra', 5),
    (1038, 'Najib', 'Khadija', 'Femme', '0600000238', 'khadija.najib@vpi.test', '66 avenue Hassan II, Casablanca', '2005-03-09', 'Nador', 5),
    (1039, 'Rahmouni', 'Adam', 'Homme', '0600000239', 'adam.rahmouni@vpi.test', '4 rue Al Massira, Casablanca', '2005-05-14', 'Casablanca', 5),
    (1040, 'El Ghazi', 'Wiam', 'Femme', '0600000240', 'wiam.elghazi@vpi.test', '32 avenue Hassan II, Casablanca', '2004-01-10', 'Rabat', 5),
    (1041, 'Benali', 'Yassine', 'Homme', '0600000241', 'yassine.benali@vpi.test', '117 rue Al Massira, Casablanca', '2007-06-25', 'Salé', 6),
    (1042, 'Tahiri', 'Aya', 'Femme', '0600000242', 'aya.tahiri@vpi.test', '56 quartier Al Amal, Casablanca', '2008-06-20', 'Nador', 6),
    (1043, 'Mahfoudi', 'Saad', 'Homme', '0600000243', 'saad.mahfoudi@vpi.test', '129 avenue des FAR, Casablanca', '2005-11-12', 'Meknès', 6),
    (1044, 'Essaidi', 'Hiba', 'Femme', '0600000244', 'hiba.essaidi@vpi.test', '112 rue Al Massira, Casablanca', '2007-06-02', 'Meknès', 6),
    (1045, 'Benmoussa', 'Jawad', 'Homme', '0600000245', 'jawad.benmoussa@vpi.test', '32 avenue des FAR, Casablanca', '2007-05-24', 'Tanger', 6);

-- Évaluations : la dernière n'a pas encore de notes (28)
INSERT INTO evaluation
    (id_evaluation, type_evaluation, date_evaluation, id_module, id_classe)
VALUES
    (1, 'Contrôle continu', '2026-10-14', 1, 1),
    (2, 'Contrôle continu', '2026-11-18', 1, 1),
    (3, 'Examen final', '2026-12-16', 1, 1),
    (4, 'Contrôle continu', '2026-10-21', 2, 1),
    (5, 'Examen final', '2026-12-10', 2, 1),
    (6, 'Contrôle continu', '2026-11-04', 3, 1),
    (7, 'Contrôle continu', '2026-11-25', 4, 1),
    (8, 'Contrôle continu', '2026-10-15', 1, 2),
    (9, 'Examen final', '2026-12-15', 1, 2),
    (10, 'Contrôle continu', '2026-11-12', 3, 2),
    (11, 'Contrôle continu', '2026-11-26', 5, 2),
    (12, 'Contrôle continu', '2026-10-20', 6, 3),
    (13, 'Examen final', '2026-12-14', 6, 3),
    (14, 'Contrôle continu', '2026-11-10', 7, 3),
    (15, 'Contrôle continu', '2026-11-24', 8, 3),
    (16, 'Contrôle continu', '2026-12-01', 9, 3),
    (17, 'Contrôle continu', '2026-10-22', 10, 4),
    (18, 'Examen final', '2026-12-17', 10, 4),
    (19, 'Contrôle continu', '2026-11-05', 11, 4),
    (20, 'Contrôle continu', '2026-11-19', 12, 4),
    (21, 'Contrôle continu', '2026-10-23', 10, 5),
    (22, 'Contrôle continu', '2026-11-13', 13, 5),
    (23, 'Contrôle continu', '2026-12-03', 12, 5),
    (24, 'Contrôle continu', '2026-10-27', 14, 6),
    (25, 'Examen final', '2026-12-11', 14, 6),
    (26, 'Contrôle continu', '2026-11-17', 15, 6),
    (27, 'Contrôle continu', '2026-12-02', 16, 6),
    (28, 'Contrôle continu', '2026-12-22', 3, 1);

-- Notes (215)
INSERT INTO note
    (id_evaluation, id_etudiant, valeur)
VALUES
    (1, 1001, 15.5),
    (1, 1002, 15.75),
    (1, 1003, 15.5),
    (1, 1004, 5.5),
    (1, 1005, 11.75),
    (1, 1006, 13.5),
    (1, 1007, 8.75),
    (1, 1008, 15.25),
    (1, 1009, 9.75),
    (1, 1010, 7.25),
    (1, 1011, 17.5),
    (2, 1001, 14.25),
    (2, 1002, 10.0),
    (2, 1003, 16.0),
    (2, 1004, 9.0),
    (2, 1005, 11.25),
    (2, 1006, 17.0),
    (2, 1007, 10.75),
    (2, 1008, 9.5),
    (2, 1009, 8.0),
    (2, 1010, 12.25),
    (2, 1011, 13.0),
    (3, 1001, 12.0),
    (3, 1002, 9.5),
    (3, 1003, 14.25),
    (3, 1004, 14.5),
    (3, 1005, 7.75),
    (3, 1006, 16.75),
    (3, 1007, 8.75),
    (3, 1008, 10.25),
    (3, 1009, 8.25),
    (3, 1010, 11.0),
    (3, 1011, 13.5),
    (4, 1001, 10.5),
    (4, 1002, 12.75),
    (4, 1003, 17.25),
    (4, 1004, 13.25),
    (4, 1005, 11.0),
    (4, 1006, 15.25),
    (4, 1007, 13.0),
    (4, 1008, 15.0),
    (4, 1009, 9.25),
    (4, 1010, 10.25),
    (4, 1011, 16.0),
    (5, 1001, 12.25),
    (5, 1002, 12.75),
    (5, 1003, 14.5),
    (5, 1004, 10.0),
    (5, 1005, 9.75),
    (5, 1006, 14.25),
    (5, 1007, 12.25),
    (5, 1008, 11.0),
    (5, 1009, 9.75),
    (5, 1010, 11.5),
    (5, 1011, 14.75),
    (6, 1001, 9.75),
    (6, 1002, 8.5),
    (6, 1003, 16.0),
    (6, 1004, 12.25),
    (6, 1005, 9.0),
    (6, 1006, 14.75),
    (6, 1007, 13.5),
    (6, 1008, 11.0),
    (6, 1009, 11.5),
    (6, 1010, 11.25),
    (6, 1011, 12.25),
    (7, 1001, 11.25),
    (7, 1002, 7.0),
    (7, 1003, 16.75),
    (7, 1004, 15.25),
    (7, 1005, 7.5),
    (7, 1006, 16.5),
    (7, 1007, 12.25),
    (7, 1008, 10.0),
    (7, 1009, 11.5),
    (7, 1010, 10.5),
    (7, 1011, 13.75),
    (8, 1012, 16.0),
    (8, 1013, 8.75),
    (8, 1014, 11.75),
    (8, 1015, 13.75),
    (8, 1016, 15.0),
    (8, 1017, 11.0),
    (8, 1018, 13.5),
    (8, 1019, 13.75),
    (9, 1012, 15.75),
    (9, 1013, 12.5),
    (9, 1014, 13.75),
    (9, 1015, 19.5),
    (9, 1016, 9.0),
    (9, 1017, 11.25),
    (9, 1018, 14.25),
    (9, 1019, 10.75),
    (10, 1012, 12.0),
    (10, 1013, 8.5),
    (10, 1014, 7.0),
    (10, 1015, 19.25),
    (10, 1016, 14.75),
    (10, 1017, 12.75),
    (10, 1018, 15.75),
    (10, 1019, 10.0),
    (11, 1012, 11.5),
    (11, 1013, 11.0),
    (11, 1014, 12.5),
    (11, 1015, 17.5),
    (11, 1016, 15.0),
    (11, 1017, 12.25),
    (11, 1018, 13.25),
    (11, 1019, 15.75),
    (12, 1020, 15.25),
    (12, 1021, 14.5),
    (12, 1022, 12.0),
    (12, 1023, 9.0),
    (12, 1024, 14.25),
    (12, 1025, 14.25),
    (12, 1026, 12.25),
    (12, 1027, 9.5),
    (13, 1020, 16.75),
    (13, 1021, 16.0),
    (13, 1022, 14.25),
    (13, 1023, 12.0),
    (13, 1024, 9.5),
    (13, 1025, 18.75),
    (13, 1026, 8.0),
    (13, 1027, 13.0),
    (14, 1020, 14.25),
    (14, 1021, 13.5),
    (14, 1022, 13.75),
    (14, 1023, 6.0),
    (14, 1024, 12.5),
    (14, 1025, 17.0),
    (14, 1026, 12.0),
    (14, 1027, 9.5),
    (15, 1020, 16.25),
    (15, 1021, 11.0),
    (15, 1022, 15.5),
    (15, 1023, 11.25),
    (15, 1024, 12.0),
    (15, 1025, 19.5),
    (15, 1026, 10.0),
    (15, 1027, 10.5),
    (16, 1020, 14.5),
    (16, 1021, 15.0),
    (16, 1022, 13.5),
    (16, 1023, 9.25),
    (16, 1024, 11.0),
    (16, 1025, 13.0),
    (16, 1026, 9.5),
    (16, 1027, 13.5),
    (17, 1028, 17.5),
    (17, 1029, 10.75),
    (17, 1030, 15.75),
    (17, 1031, 8.0),
    (17, 1032, 14.0),
    (17, 1033, 10.25),
    (17, 1034, 15.25),
    (18, 1028, 15.5),
    (18, 1029, 10.75),
    (18, 1030, 17.0),
    (18, 1031, 12.0),
    (18, 1032, 15.0),
    (18, 1033, 11.0),
    (18, 1034, 14.0),
    (19, 1028, 12.25),
    (19, 1029, 15.25),
    (19, 1030, 10.0),
    (19, 1031, 13.75),
    (19, 1032, 11.25),
    (19, 1033, 13.0),
    (19, 1034, 14.25),
    (20, 1028, 14.25),
    (20, 1029, 13.0),
    (20, 1030, 14.0),
    (20, 1031, 13.0),
    (20, 1032, 14.0),
    (20, 1033, 13.75),
    (20, 1034, 14.75),
    (21, 1035, 14.0),
    (21, 1036, 11.75),
    (21, 1037, 13.75),
    (21, 1038, 9.25),
    (21, 1039, 8.0),
    (21, 1040, 5.0),
    (22, 1035, 16.5),
    (22, 1036, 11.5),
    (22, 1037, 13.5),
    (22, 1038, 11.0),
    (22, 1039, 6.0),
    (22, 1040, 8.0),
    (23, 1035, 16.5),
    (23, 1036, 12.75),
    (23, 1037, 11.25),
    (23, 1038, 8.5),
    (23, 1039, 7.75),
    (23, 1040, 5.0),
    (24, 1041, 11.75),
    (24, 1042, 13.25),
    (24, 1043, 8.5),
    (24, 1044, 10.0),
    (24, 1045, 10.5),
    (25, 1041, 4.5),
    (25, 1042, 16.75),
    (25, 1043, 9.25),
    (25, 1044, 8.5),
    (25, 1045, 9.5),
    (26, 1041, 9.0),
    (26, 1042, 14.5),
    (26, 1043, 9.5),
    (26, 1044, 13.5),
    (26, 1045, 11.25),
    (27, 1041, 10.0),
    (27, 1042, 12.0),
    (27, 1043, 9.75),
    (27, 1044, 10.0),
    (27, 1045, 9.5);

-- Absences (30)
INSERT INTO absence
    (id_absence, date_absence, duree_absence, motif, statut_justification, id_etudiant)
VALUES
    (1, '2026-10-12', 3, 'Convocation administrative', 'En attente', 1021),
    (2, '2026-10-15', 2.5, NULL, 'Non justifiée', 1018),
    (3, '2026-10-15', 3, 'Certificat médical remis', 'Justifiée', 1045),
    (4, '2026-10-20', 1.5, 'Certificat médical remis', 'Justifiée', 1012),
    (5, '2026-10-20', 1.5, NULL, 'Non justifiée', 1012),
    (6, '2026-10-22', 1.5, 'Convocation administrative', 'Justifiée', 1016),
    (7, '2026-10-22', 5, 'Certificat médical remis', 'En attente', 1034),
    (8, '2026-10-30', 2.5, 'Certificat médical remis', 'En attente', 1004),
    (9, '2026-10-30', 2.5, NULL, 'Non justifiée', 1033),
    (10, '2026-11-04', 2.5, 'Convocation administrative', 'En attente', 1011),
    (11, '2026-11-05', 3, 'Certificat médical remis', 'Justifiée', 1026),
    (12, '2026-11-05', 1.5, 'Convocation administrative', 'Justifiée', 1044),
    (13, '2026-11-09', 1.5, NULL, 'Non justifiée', 1039),
    (14, '2026-11-10', 2.5, NULL, 'Non justifiée', 1010),
    (15, '2026-11-30', 2.5, 'Problème de transport', 'Justifiée', 1009),
    (16, '2026-12-01', 5, 'Certificat médical remis', 'En attente', 1002),
    (17, '2026-12-04', 3, NULL, 'Non justifiée', 1024),
    (18, '2026-12-07', 3, 'Raison familiale', 'En attente', 1042),
    (19, '2026-12-07', 2.5, 'Convocation administrative', 'Justifiée', 1042),
    (20, '2026-12-10', 3, 'Convocation administrative', 'Justifiée', 1040),
    (21, '2026-12-11', 5, 'Problème de transport', 'En attente', 1021),
    (22, '2026-12-14', 5, NULL, 'Non justifiée', 1013),
    (23, '2026-12-14', 3, 'Certificat médical remis', 'En attente', 1034),
    (24, '2026-12-15', 5, 'Problème de transport', 'Justifiée', 1036),
    (25, '2026-12-16', 3, NULL, 'Non justifiée', 1012),
    (26, '2026-12-17', 1.5, 'Rendez-vous médical', 'En attente', 1018),
    (27, '2026-12-18', 5, NULL, 'Non justifiée', 1005),
    (28, '2026-12-23', 2.5, NULL, 'Non justifiée', 1003),
    (29, '2026-12-23', 2.5, NULL, 'Non justifiée', 1014),
    (30, '2026-12-23', 2.5, NULL, 'Non justifiée', 1030);

-- Comptes : mot de passe vpi2026 pour tous (63)
INSERT INTO utilisateur
    (id_utilisateur, identifiant, mot_de_passe, role, actif, id_etudiant, id_professeur)
VALUES
    (1, 'admin@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'admin', 1, NULL, NULL),
    (2, 'secretaire@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'secretaire', 1, NULL, NULL),
    (3, 'youssef.elamrani@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 1),
    (4, 'salma.bennani@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 2),
    (5, 'karim.tazi@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 3),
    (6, 'nadia.alaoui@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 4),
    (7, 'omar.chraibi@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 5),
    (8, 'hanane.idrissi@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 6),
    (9, 'mehdi.berrada@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 7),
    (10, 'laila.fassi@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 8),
    (11, 'rachid.lahlou@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 9),
    (12, 'samira.ouazzani@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 10),
    (13, 'hicham.benjelloun@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 11),
    (14, 'imane.kettani@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 12),
    (15, 'anas.sefrioui@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 13),
    (16, 'fatimazahra.elmansouri@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 14),
    (17, 'abdellah.naciri@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 15),
    (18, 'houda.ziani@vpi.test', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'professeur', 1, NULL, 16),
    (19, '1001', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1001, NULL),
    (20, '1002', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1002, NULL),
    (21, '1003', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1003, NULL),
    (22, '1004', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1004, NULL),
    (23, '1005', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1005, NULL),
    (24, '1006', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1006, NULL),
    (25, '1007', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1007, NULL),
    (26, '1008', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1008, NULL),
    (27, '1009', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1009, NULL),
    (28, '1010', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1010, NULL),
    (29, '1011', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1011, NULL),
    (30, '1012', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1012, NULL),
    (31, '1013', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1013, NULL),
    (32, '1014', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1014, NULL),
    (33, '1015', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1015, NULL),
    (34, '1016', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1016, NULL),
    (35, '1017', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1017, NULL),
    (36, '1018', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1018, NULL),
    (37, '1019', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1019, NULL),
    (38, '1020', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1020, NULL),
    (39, '1021', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1021, NULL),
    (40, '1022', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1022, NULL),
    (41, '1023', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1023, NULL),
    (42, '1024', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1024, NULL),
    (43, '1025', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1025, NULL),
    (44, '1026', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1026, NULL),
    (45, '1027', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1027, NULL),
    (46, '1028', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1028, NULL),
    (47, '1029', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1029, NULL),
    (48, '1030', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1030, NULL),
    (49, '1031', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1031, NULL),
    (50, '1032', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1032, NULL),
    (51, '1033', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1033, NULL),
    (52, '1034', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1034, NULL),
    (53, '1035', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1035, NULL),
    (54, '1036', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1036, NULL),
    (55, '1037', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1037, NULL),
    (56, '1038', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1038, NULL),
    (57, '1039', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1039, NULL),
    (58, '1040', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1040, NULL),
    (59, '1041', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1041, NULL),
    (60, '1042', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1042, NULL),
    (61, '1043', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1043, NULL),
    (62, '1044', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1044, NULL),
    (63, '1045', '$2y$10$moCfjI3SxgylxBphpcrINeQw6ltSYGBFuue7C6NzxkioLx8/epv6i', 'etudiant', 1, 1045, NULL);
