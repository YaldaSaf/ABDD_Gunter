-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (modifie le 18/12/2026)
-- But    : Cle etrangere interne : un type de permis peut etre couvert
--          par un autre type de permis (TYPEPERMIS -> TYPEPERMIS)
-- Connexion : GUNTER_DEV2
-- Reexecutable SANS erreur : la contrainte n'est creee que si elle
--   n'existe pas encore (test dans USER_CONSTRAINTS). Plus de DROP.

SET SERVEROUTPUT ON

DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM USER_CONSTRAINTS
    WHERE CONSTRAINT_NAME = 'FK_TYPEPERMIS_TYPEPERMIS';

    IF v_count = 0 THEN
        EXECUTE IMMEDIATE '
            ALTER TABLE TYPEPERMIS ADD CONSTRAINT FK_TYPEPERMIS_TYPEPERMIS
                FOREIGN KEY (ID_TYPEPERMIS_EST_COUVERT_PAR)
                REFERENCES TYPEPERMIS (ID_TYPEPERMIS)';
        DBMS_OUTPUT.PUT_LINE('FK_TYPEPERMIS_TYPEPERMIS creee.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FK_TYPEPERMIS_TYPEPERMIS deja presente.');
    END IF;
END;
/
