-- Projet ABDD Gunter — Point 5 : tables du schéma de Yalda
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer les tables de la partie Gestion des trajets.
-- À exécuter avec le compte GUNTER_YALDA.

DECLARE
    v_existe NUMBER;
BEGIN
    -- USER_TABLES contient les tables du compte connecté.
    
    --Verifier si la table NOTE existe déjà
    SELECT COUNT(*) INTO v_existe
    FROM user_tables
    WHERE table_name = 'NOTE';

    -- Créer NOTE uniquement si elle n'existe pas encore.
    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE TABLE NOTE (
                ID_NOTE   CHAR(32) NOT NULL,
                DESC_NOTE CHAR(32),
                CONSTRAINT PK_NOTE PRIMARY KEY (ID_NOTE)
            )
        ]';
    END IF;
    
     -- Vérifier si PARAMETRES existe déjà.
    SELECT COUNT(*) INTO v_existe
    FROM user_tables
    WHERE table_name = 'PARAMETRES';
    
    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE TABLE PARAMETRES (
                SITEWEBGUNTER        CHAR(32),
                TELCONTACT           CHAR(32),
                EMAILCONTACT         CHAR(32),
                PRIX_AU_KM           CHAR(32),
                DELAIRESERVATION     CHAR(32),
                DELAIPAIEMENTACOMPTE CHAR(32),
                SOMMEACOMPTE         CHAR(32),
                DELAIPAIEMENTFACTURE CHAR(32),
                TAUX_TVA             CHAR(32)
            )
        ]';
    END IF;
    
    -- Vérifier si ADRESSE existe déjà.
    SELECT COUNT(*) INTO v_existe
    FROM user_tables
    WHERE table_name = 'ADRESSE';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE TABLE ADRESSE (
                ID_ADRESSE           CHAR(32) NOT NULL,
                ID_PAYS              CHAR(32),
                RUE_ADRESSE          CHAR(32),
                NO_ADRESSE           CHAR(32),
                CP_ADRESSE           CHAR(32),
                LOCALITE_ADRESSE     CHAR(32),
                COORDONNEES_ADRESSE  CHAR(32),
                CONSTRAINT PK_ADRESSE PRIMARY KEY (ID_ADRESSE)
            )
        ]';
    END IF;
    
    -- Vérifier si OBTENTION existe déjà.
    SELECT COUNT(*) INTO v_existe
    FROM user_tables
    WHERE table_name = 'OBTENTION';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE TABLE OBTENTION (
                ID_CHAUFFEUR  CHAR(32) NOT NULL,
                ID_TYPEPERMIS CHAR(32) NOT NULL,
                ID_PAYS       CHAR(32) NOT NULL,
                DATEOBTENTION CHAR(32),
                CONSTRAINT PK_OBTENTION PRIMARY KEY (
                    ID_CHAUFFEUR, ID_TYPEPERMIS, ID_PAYS
                )
            )
        ]';
    END IF;
    
    -- Vérifier si TRAJET existe déjà.
    SELECT COUNT(*) INTO v_existe
    FROM user_tables
    WHERE table_name = 'TRAJET';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE TABLE TRAJET (
                ID_TRAJET              CHAR(32) NOT NULL,
                ID_NOTE                CHAR(32),
                ID_CHAUFFEUR           CHAR(32),
                ID_RESERVATION         CHAR(32),
                ID_VEHICULE            CHAR(32),
                HEURE_TRAJET           CHAR(32),
                DISTANCE_TRAJET        CHAR(32),
                DATEFACTURATION_TRAJET CHAR(32),
                CONSTRAINT PK_TRAJET PRIMARY KEY (ID_TRAJET)
            )
        ]';
    END IF;
    
END;
/

SELECT table_name
FROM user_tables
WHERE table_name IN ('ADRESSE','NOTE','OBTENTION', 'PARAMETRES','TRAJET')
ORDER BY table_name;