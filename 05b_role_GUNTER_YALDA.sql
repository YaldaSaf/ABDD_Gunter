-- Projet ABDD Gunter — Point 5 : rôle de la développeuse
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer le rôle de GUNTER_YALDA et lui attribuer ses privilèges.
-- À exécuter avec le compte DBA_GUNTER.

DECLARE
    v_existe NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_existe
    FROM dba_roles
    WHERE role = 'ROLE_DEV_YALDA';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE 'CREATE ROLE ROLE_DEV_YALDA';
    END IF;
END;
/

GRANT CREATE SESSION, CREATE TABLE, CREATE SYNONYM TO ROLE_DEV_YALDA;
GRANT ROLE_DEV_YALDA TO GUNTER_YALDA;