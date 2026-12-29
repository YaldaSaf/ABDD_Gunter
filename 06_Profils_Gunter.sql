-- Projet ABDD Gunter — Profils des développeurs et des utilisateurs finaux
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer les deux profils et les attribuer aux comptes présents.
-- À exécuter avec DBA_GUNTER après la création des comptes.

DECLARE
    v_existe NUMBER;
BEGIN
    -- Les durées de blocage sont exprimées en jours.
    SELECT COUNT(*) INTO v_existe
    FROM dba_profiles
    WHERE profile = 'PROFIL_GUNTER_DEV';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE 'CREATE PROFILE PROFIL_GUNTER_DEV LIMIT
            FAILED_LOGIN_ATTEMPTS 5
            PASSWORD_LOCK_TIME 1/48';
    END IF;

    SELECT COUNT(*) INTO v_existe
    FROM dba_profiles
    WHERE profile = 'PROFIL_GUNTER_FINAL';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE 'CREATE PROFILE PROFIL_GUNTER_FINAL LIMIT
            FAILED_LOGIN_ATTEMPTS 5
            PASSWORD_LOCK_TIME 1/24';
    END IF;
END;
/

ALTER USER GUNTER_YALDA PROFILE PROFIL_GUNTER_DEV;
ALTER USER GUNTER_READ_ONLY PROFILE PROFIL_GUNTER_FINAL;
ALTER USER GUNTER_READ_WRITE PROFILE PROFIL_GUNTER_FINAL;

SELECT username, profile
FROM dba_users
WHERE username IN ('GUNTER_YALDA', 'GUNTER_READ_ONLY', 'GUNTER_READ_WRITE')
ORDER BY username;