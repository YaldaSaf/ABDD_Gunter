-- Projet ABDD Gunter — Point 4 : utilisateur final en lecture seule
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer GUNTER_READ_ONLY et lui attribuer le rôle de lecture.
-- À exécuter avec DBA_GUNTER.

SET DEFINE ON
SET VERIFY OFF

DECLARE
    v_existe NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_existe
    FROM dba_users
    WHERE username = 'GUNTER_READ_ONLY';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE USER GUNTER_READ_ONLY
                IDENTIFIED BY "Esig01"
                DEFAULT TABLESPACE TS_GUNTER
        ]';
    END IF;
END;
/

GRANT ROLE_GUNTER_LECTURE TO GUNTER_READ_ONLY;