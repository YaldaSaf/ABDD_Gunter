-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 29/12/2026
-- But    : Creer le compte developpeur de Joel (GUNTER_DEV2) et son role
-- Connexion : DBA_GUNTER
-- Prerequis : scripts 01, 02, 03, 04a, 04d et 06 de Yalda deja passes
-- Mot de passe : demande a l'ecran, jamais ecrit dans ce fichier.
-- Reexecutable : rien n'est supprime ; si le compte existe deja, il est
--   garde tel quel (le mot de passe tape n'est alors pas utilise).

SET SERVEROUTPUT ON
SET DEFINE ON
SET VERIFY OFF

ACCEPT mdp_joel CHAR PROMPT 'Mot de passe a donner a GUNTER_DEV2 : ' HIDE

DECLARE
    v_existe NUMBER;
BEGIN
    -- Compte : tables dans TS_GUNTER, 50 Mo comme GUNTER_YALDA
    SELECT COUNT(*) INTO v_existe FROM dba_users WHERE username = 'GUNTER_DEV2';
    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[CREATE USER GUNTER_DEV2 IDENTIFIED BY "&mdp_joel" DEFAULT TABLESPACE TS_GUNTER QUOTA 50M ON TS_GUNTER]';
        DBMS_OUTPUT.PUT_LINE('Compte GUNTER_DEV2 cree.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Compte GUNTER_DEV2 deja present.');
    END IF;

    -- Role de Joel
    SELECT COUNT(*) INTO v_existe FROM dba_roles WHERE role = 'ROLE_DEV_JOEL';
    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE 'CREATE ROLE ROLE_DEV_JOEL';
        DBMS_OUTPUT.PUT_LINE('Role ROLE_DEV_JOEL cree.');
    END IF;
END;
/

UNDEFINE mdp_joel

-- CREATE VIEW en plus de Yalda : Joel a aussi des vues dans son schema
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SYNONYM TO ROLE_DEV_JOEL;
GRANT ROLE_DEV_JOEL TO GUNTER_DEV2;

-- Meme profil que les autres developpeurs (cree par 06_Profils_Gunter.sql)
ALTER USER GUNTER_DEV2 PROFILE PROFIL_GUNTER_DEV;

-- Attendu : 1 ligne, TS_GUNTER, PROFIL_GUNTER_DEV
SELECT username, default_tablespace, profile
FROM dba_users
WHERE username = 'GUNTER_DEV2';
