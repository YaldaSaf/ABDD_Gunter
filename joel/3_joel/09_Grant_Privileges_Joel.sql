-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (adapte le 29/12/2026 aux noms du depot de Yalda)
-- But    : Attribution des privileges objets sur les tables de Joel
-- Connexion : GUNTER_DEV2
-- Reexecutable : un GRANT deja donne peut etre relance sans probleme
-- Andrea : a ajouter quand son compte existera dans cette base.

-- Yalda : lecture, et droit de creer des cles etrangeres vers mes tables
-- ADRESSE, OBTENTION -> PAYS
GRANT SELECT, REFERENCES ON PAYS        TO GUNTER_YALDA;
-- OBTENTION -> TYPEPERMIS
GRANT SELECT, REFERENCES ON TYPEPERMIS  TO GUNTER_YALDA;
-- TRAJET -> VEHICULE
GRANT SELECT, REFERENCES ON VEHICULE    TO GUNTER_YALDA;
-- TRAJET -> RESERVATION
GRANT SELECT, REFERENCES ON RESERVATION TO GUNTER_YALDA;

-- Schema commun : lecture + droit de redonner l'acces (pour ses vues)
-- (donne directement a l'utilisateur : une vue ne peut pas utiliser
--  un droit recu par un role)
GRANT SELECT ON PAYS        TO ADMIN_GUNTER WITH GRANT OPTION;
GRANT SELECT ON TYPEPERMIS  TO ADMIN_GUNTER WITH GRANT OPTION;
GRANT SELECT ON VEHICULE    TO ADMIN_GUNTER WITH GRANT OPTION;
GRANT SELECT ON RESERVATION TO ADMIN_GUNTER WITH GRANT OPTION;

-- Utilisateur final en lecture seule
GRANT SELECT ON PAYS        TO ROLE_GUNTER_LECTURE;
GRANT SELECT ON TYPEPERMIS  TO ROLE_GUNTER_LECTURE;
GRANT SELECT ON VEHICULE    TO ROLE_GUNTER_LECTURE;
GRANT SELECT ON RESERVATION TO ROLE_GUNTER_LECTURE;

-- Utilisateur final en lecture/ecriture
GRANT SELECT ON PAYS        TO ROLE_GUNTER_ECRITURE;
GRANT SELECT ON TYPEPERMIS  TO ROLE_GUNTER_ECRITURE;
GRANT SELECT, INSERT, UPDATE, DELETE ON VEHICULE    TO ROLE_GUNTER_ECRITURE;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESERVATION TO ROLE_GUNTER_ECRITURE;
