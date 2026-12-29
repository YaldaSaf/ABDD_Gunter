-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date : 18/12/2026 (ajoute dans GUNTER-FINAL le 22/12/2026)
-- But : Vues du SCHEMA COMMUN sur les tables de Joel (gestion des vehicules).
--       L'enonce demande que le schema commun ait des vues sur tous les objets
--       des schemas specifiques, avec la logique de l'application
--       (pas de "SELECT * FROM table").
-- Connexion : ADMIN_GUNTER
-- Prerequis : 09_Grant_Privileges_Joel.sql a donne a ADMIN_GUNTER
--             SELECT ... WITH GRANT OPTION sur mes 4 tables (droit donne
--             directement a l'utilisateur : une vue ne peut pas utiliser un
--             droit recu par un role). WITH GRANT OPTION permet ensuite au
--             schema commun de redonner la lecture de ses vues aux roles.
-- Reexecutable : CREATE OR REPLACE VIEW ; un GRANT peut etre relance.

-- Parc de vehicules : marque et modele reunis en un libelle lisible
CREATE OR REPLACE VIEW V_GUNTER_PARC_VEHICULES AS
SELECT v.ID_VEHICULE,
       v.MARQUE_VEHICULE || ' ' || v.MODELE_VEHICULE AS VEHICULE,
       v.NOIMMAT_VEHICULE                           AS IMMATRICULATION,
       v.ID_TYPEVEHICULE,
       v.ID_CATEGORIE
FROM GUNTER_DEV2.VEHICULE v;

-- Nombre de vehicules par marque (pour decider des achats et des ventes)
CREATE OR REPLACE VIEW V_GUNTER_VEHICULES_PAR_MARQUE AS
SELECT v.MARQUE_VEHICULE AS MARQUE,
       COUNT(*)          AS NB_VEHICULES
FROM GUNTER_DEV2.VEHICULE v
GROUP BY v.MARQUE_VEHICULE;

-- Reservations a venir qui ne sont pas annulees (planning des chauffeurs)
CREATE OR REPLACE VIEW V_GUNTER_RESERVATIONS_A_VENIR AS
SELECT r.ID_RESERVATION,
       r.ID_CLIENT,
       r.DATEPREVUETRAJET,
       r.STATUT_RESERVATION,
       r.ID_ADRESSE         AS ID_ADRESSE_DEPART,
       r.ID_ADRESSE_ARRIVEE,
       r.ID_TYPEVEHICULE,
       r.ID_CATEGORIE
FROM GUNTER_DEV2.RESERVATION r
WHERE r.DATEPREVUETRAJET >= TRUNC(SYSDATE)
  AND UPPER(r.STATUT_RESERVATION) <> 'ANNULEE';

-- Nombre de reservations par statut (suivi commercial)
CREATE OR REPLACE VIEW V_GUNTER_RESERVATIONS_STATUT AS
SELECT r.STATUT_RESERVATION AS STATUT,
       COUNT(*)             AS NB_RESERVATIONS
FROM GUNTER_DEV2.RESERVATION r
GROUP BY r.STATUT_RESERVATION;

-- Permis et permis qui les couvrent (ex. B couvert par C)
CREATE OR REPLACE VIEW V_GUNTER_PERMIS AS
SELECT p.CODE_TYPEPERMIS        AS CODE_PERMIS,
       p.DESCRIPTION_TYPEPERMIS AS DESCRIPTION,
       c.CODE_TYPEPERMIS        AS COUVERT_PAR
FROM GUNTER_DEV2.TYPEPERMIS p
LEFT JOIN GUNTER_DEV2.TYPEPERMIS c
       ON c.ID_TYPEPERMIS = p.ID_TYPEPERMIS_EST_COUVERT_PAR;

-- Liste des pays (utilisee par les adresses et les permis)
CREATE OR REPLACE VIEW V_GUNTER_PAYS AS
SELECT p.ID_PAYS, p.NOM_PAYS
FROM GUNTER_DEV2.PAYS p;

-- Les utilisateurs finaux lisent les vues du schema commun (lecture seule
-- pour les deux : les modifications se font sur les tables, role RW).
GRANT SELECT ON V_GUNTER_PARC_VEHICULES        TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_GUNTER_VEHICULES_PAR_MARQUE  TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_GUNTER_RESERVATIONS_A_VENIR  TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_GUNTER_RESERVATIONS_STATUT   TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_GUNTER_PERMIS                TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;
GRANT SELECT ON V_GUNTER_PAYS                  TO ROLE_GUNTER_LECTURE, ROLE_GUNTER_ECRITURE;

-- Verification : les 6 vues doivent etre VALID
SELECT OBJECT_NAME, STATUS FROM USER_OBJECTS
WHERE OBJECT_TYPE = 'VIEW' AND OBJECT_NAME LIKE 'V_GUNTER_%'
ORDER BY OBJECT_NAME;
