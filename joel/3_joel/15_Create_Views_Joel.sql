-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (modifie le 18/12/2026)
-- But    : Creation des vues metier sur les tables de Joel
--          (logique de l'application, jamais de SELECT *)
-- Connexion : GUNTER_DEV2
-- Reexecutable : CREATE OR REPLACE remplace la vue si elle existe deja
-- Modifie le 18/12/2026 : colonnes calculees (libelle, delai, etat)
--   et droits de lecture aux roles RO / RW.

-- Vue du parc automobile : un libelle lisible par vehicule
CREATE OR REPLACE VIEW V_PARC_VEHICULES AS
SELECT
    ID_VEHICULE,
    MARQUE_VEHICULE || ' ' || MODELE_VEHICULE AS LIBELLE_VEHICULE,
    UPPER(NOIMMAT_VEHICULE)                   AS IMMATRICULATION,
    ID_TYPEVEHICULE,
    ID_CATEGORIE
FROM VEHICULE;

-- Vue de suivi des reservations : delai avant le trajet et etat du trajet
CREATE OR REPLACE VIEW V_SUIVI_RESERVATIONS AS
SELECT
    ID_RESERVATION,
    ID_CLIENT,
    DATE_RESERVATION,
    DATEPREVUETRAJET,
    STATUT_RESERVATION,
    TRUNC(DATEPREVUETRAJET) - TRUNC(SYSDATE) AS JOURS_AVANT_TRAJET,
    CASE
        WHEN STATUT_RESERVATION = 'ANNULEE'          THEN 'Annulee'
        WHEN DATEPREVUETRAJET < TRUNC(SYSDATE)       THEN 'Passee'
        ELSE 'A venir'
    END AS ETAT_TRAJET
FROM RESERVATION;

-- Vue des equivalences de permis (auto-jointure sur la FK interne)
CREATE OR REPLACE VIEW V_EQUIVALENCES_PERMIS AS
SELECT
    p.CODE_TYPEPERMIS        AS CODE_PERMIS,
    p.DESCRIPTION_TYPEPERMIS AS DESCRIPTION,
    c.CODE_TYPEPERMIS        AS COUVERT_PAR
FROM TYPEPERMIS p
LEFT JOIN TYPEPERMIS c
ON p.ID_TYPEPERMIS_EST_COUVERT_PAR = c.ID_TYPEPERMIS;

-- Droits de lecture pour le schema commun (WITH GRANT OPTION : il pourra
-- construire ses propres vues dessus et les redonner aux utilisateurs finaux)
GRANT SELECT ON V_PARC_VEHICULES      TO ADMIN_GUNTER WITH GRANT OPTION;
GRANT SELECT ON V_SUIVI_RESERVATIONS  TO ADMIN_GUNTER WITH GRANT OPTION;
GRANT SELECT ON V_EQUIVALENCES_PERMIS TO ADMIN_GUNTER WITH GRANT OPTION;

-- Droits de lecture pour les utilisateurs finaux (par les roles)
GRANT SELECT ON V_PARC_VEHICULES      TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_SUIVI_RESERVATIONS  TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_EQUIVALENCES_PERMIS TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
