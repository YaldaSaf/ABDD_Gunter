-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (modifie le 18/12/2026)
-- But    : Cles etrangeres de RESERVATION vers ADRESSE de Yalda (GUNTER_YALDA)
--          (adresse de depart et adresse d'arrivee)
-- Connexion : GUNTER_DEV2
-- Prerequis : Yalda a cree ADRESSE et a fait
--             GRANT REFERENCES ON ADRESSE TO GUNTER_DEV2;
-- Reexecutable SANS erreur : chaque contrainte n'est creee que si elle
--   n'existe pas encore. Si ADRESSE manque (ou le droit REFERENCES),
--   un message ATTENTION est affiche.

SET SERVEROUTPUT ON

DECLARE
    -- Cree une cle etrangere seulement si elle n'existe pas
    PROCEDURE ajouter_fk (p_nom IN VARCHAR2, p_ddl IN VARCHAR2) IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM USER_CONSTRAINTS
        WHERE CONSTRAINT_NAME = p_nom;

        IF v_count = 0 THEN
            EXECUTE IMMEDIATE p_ddl;
            DBMS_OUTPUT.PUT_LINE(p_nom || ' creee.');
        ELSE
            DBMS_OUTPUT.PUT_LINE(p_nom || ' deja presente.');
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('ATTENTION ' || p_nom || ' non creee : ' || SQLERRM);
    END ajouter_fk;
BEGIN
    -- Adresse de depart de la reservation
    ajouter_fk('FK_RESERVATION_ADRESSE', '
        ALTER TABLE RESERVATION ADD CONSTRAINT FK_RESERVATION_ADRESSE
            FOREIGN KEY (ID_ADRESSE)
            REFERENCES GUNTER_YALDA.ADRESSE (ID_ADRESSE)');

    -- Adresse d'arrivee de la reservation
    ajouter_fk('FK_RESERVATION_ADRESSE_ARR', '
        ALTER TABLE RESERVATION ADD CONSTRAINT FK_RESERVATION_ADRESSE_ARR
            FOREIGN KEY (ID_ADRESSE_ARRIVEE)
            REFERENCES GUNTER_YALDA.ADRESSE (ID_ADRESSE)');
END;
/
