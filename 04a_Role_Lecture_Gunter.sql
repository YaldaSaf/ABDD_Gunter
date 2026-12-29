-- Projet ABDD Gunter — Point 4 : rôle de lecture
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer le rôle de l'utilisateur final en lecture seule.
-- À exécuter avec DBA_GUNTER.

DECLARE
    v_existe NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_existe
    FROM dba_roles
    WHERE role = 'ROLE_GUNTER_LECTURE';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE 'CREATE ROLE ROLE_GUNTER_LECTURE';
    END IF;
END;
/

GRANT CREATE SESSION TO ROLE_GUNTER_LECTURE;