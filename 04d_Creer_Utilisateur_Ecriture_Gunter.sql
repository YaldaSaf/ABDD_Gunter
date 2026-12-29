-- Projet ABDD Gunter — Point 4 : utilisateur final en lecture-écriture
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer le compte de saisie des trajets et lui attribuer son rôle.
-- À exécuter avec DBA_GUNTER.

SET DEFINE ON
SET VERIFY OFF

DECLARE
    v_existe NUMBER;
BEGIN
    -- Créer le rôle seulement s'il est absent.
    SELECT COUNT(*) INTO v_existe
    FROM dba_roles
    WHERE role = 'ROLE_GUNTER_ECRITURE';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE 'CREATE ROLE ROLE_GUNTER_ECRITURE';
    END IF;

    -- Vérifier séparément si le compte existe déjà.
    SELECT COUNT(*) INTO v_existe
    FROM dba_users
    WHERE username = 'GUNTER_READ_WRITE';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            CREATE USER GUNTER_READ_WRITE
                IDENTIFIED BY "Esig01"
                DEFAULT TABLESPACE TS_GUNTER
        ]';
    END IF;
END;
/

-- Autoriser la connexion et attribuer le rôle au compte.
GRANT CREATE SESSION TO ROLE_GUNTER_ECRITURE;
GRANT ROLE_GUNTER_ECRITURE TO GUNTER_READ_WRITE;

SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'GUNTER_READ_WRITE'
  AND granted_role = 'ROLE_GUNTER_ECRITURE';