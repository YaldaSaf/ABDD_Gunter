-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (modifie le 18/12/2026)
-- But    : Creation des 4 tables de Joel (schema GUNTER_DEV2) :
--          PAYS, TYPEPERMIS, VEHICULE, RESERVATION
-- Connexion : GUNTER_DEV2
--
-- Reexecutable SANS erreur :
--   on ne supprime plus les tables (plus de DROP). Chaque table n'est creee
--   que si elle n'existe pas encore (test dans USER_TABLES).
--   Avantages : 1) aucune erreur "table inexistante" au 1er lancement,
--               2) les cles etrangeres d'Andrea et Yalda vers mes tables
--                  ne bloquent plus le script (pas d'ORA-02449),
--               3) les donnees deja chargees sont conservees.
--   Pas de CASCADE CONSTRAINTS (interdit par l'enonce).
-- Tablespace : toutes les tables vont dans TS_GUNTER (cree par 01).

SET SERVEROUTPUT ON

DECLARE
    -- Petite procedure locale : cree la table seulement si elle n'existe pas
    PROCEDURE creer_si_absente (p_table IN VARCHAR2, p_ddl IN VARCHAR2) IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM USER_TABLES
        WHERE TABLE_NAME = p_table;

        IF v_count = 0 THEN
            EXECUTE IMMEDIATE p_ddl;
            DBMS_OUTPUT.PUT_LINE('Table ' || p_table || ' creee.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Table ' || p_table || ' deja presente : conservee.');
        END IF;
    END creer_si_absente;
BEGIN
    -- Table des pays (referencee par ADRESSE et OBTENTION de Yalda)
    creer_si_absente('PAYS', '
        CREATE TABLE PAYS (
            ID_PAYS  NUMBER        CONSTRAINT PK_PAYS PRIMARY KEY,
            NOM_PAYS VARCHAR2(100)
        ) TABLESPACE TS_GUNTER');

    -- Table des types de permis
    -- ID_TYPEPERMIS_EST_COUVERT_PAR : cle etrangere vers la meme table (10)
    creer_si_absente('TYPEPERMIS', '
        CREATE TABLE TYPEPERMIS (
            ID_TYPEPERMIS                 NUMBER CONSTRAINT PK_TYPEPERMIS PRIMARY KEY,
            CODE_TYPEPERMIS               VARCHAR2(10),
            DESCRIPTION_TYPEPERMIS        VARCHAR2(255),
            ID_TYPEPERMIS_EST_COUVERT_PAR NUMBER
        ) TABLESPACE TS_GUNTER');

    -- Table des vehicules
    -- ID_TYPEVEHICULE et ID_CATEGORIE : cles etrangeres vers Andrea (11)
    creer_si_absente('VEHICULE', '
        CREATE TABLE VEHICULE (
            ID_VEHICULE      NUMBER        CONSTRAINT PK_VEHICULE PRIMARY KEY,
            MODELE_VEHICULE  VARCHAR2(100),
            MARQUE_VEHICULE  VARCHAR2(100),
            NOIMMAT_VEHICULE VARCHAR2(20),
            ID_TYPEVEHICULE  NUMBER,
            ID_CATEGORIE     NUMBER
        ) TABLESPACE TS_GUNTER');

    -- Table des reservations
    -- ID_CLIENT, ID_CATEGORIE, ID_TYPEVEHICULE : vers Andrea (11)
    -- ID_ADRESSE, ID_ADRESSE_ARRIVEE           : vers Yalda  (12)
    creer_si_absente('RESERVATION', '
        CREATE TABLE RESERVATION (
            ID_RESERVATION     NUMBER       CONSTRAINT PK_RESERVATION PRIMARY KEY,
            DATE_RESERVATION   DATE,
            HEURE_RESERVATION  DATE,
            STATUT_RESERVATION VARCHAR2(30),
            DATEPREVUETRAJET   DATE,
            HEUREPREVUETRAJET  DATE,
            ID_ADRESSE         NUMBER,
            ID_ADRESSE_ARRIVEE NUMBER,
            ID_CLIENT          NUMBER,
            ID_CATEGORIE       NUMBER,
            ID_TYPEVEHICULE    NUMBER
        ) TABLESPACE TS_GUNTER');
END;
/

-- Commentaires du dictionnaire (COMMENT ON peut etre relance sans erreur)
COMMENT ON TABLE PAYS        IS 'Pays (adresses et obtention des permis)';
COMMENT ON TABLE TYPEPERMIS  IS 'Types de permis de conduire (A, B, C, D...)';
COMMENT ON TABLE VEHICULE    IS 'Vehicules de la flotte GUNTER';
COMMENT ON TABLE RESERVATION IS 'Reservations de trajets faites par les clients';
COMMENT ON COLUMN TYPEPERMIS.ID_TYPEPERMIS_EST_COUVERT_PAR IS 'Permis qui couvre aussi celui-ci';
COMMENT ON COLUMN RESERVATION.ID_ADRESSE_ARRIVEE IS 'Adresse d''arrivee (table ADRESSE de Yalda)';
