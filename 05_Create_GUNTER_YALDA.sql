-- Projet ABDD Gunter — Point 5 : création du schéma spécifique de Yalda
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer le compte développeuse GUNTER_YALDA pour la gestion des trajets,
--       avec TS_GUNTER comme tablespace par défaut et un quota de 50 Mo.
-- À exécuter avec le compte DBA_GUNTER.
SET DEFINE ON
SET VERIFY OFF

DECLARE
    v_existe NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_existe
    FROM dba_users
    WHERE username = 'GUNTER_YALDA';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE USER GUNTER_YALDA
                IDENTIFIED BY "Esig01"
                DEFAULT TABLESPACE TS_GUNTER
                QUOTA 50M ON TS_GUNTER
        ]';
    END IF;
END;
/