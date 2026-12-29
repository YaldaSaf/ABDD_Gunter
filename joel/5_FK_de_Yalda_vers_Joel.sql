-- Projet : GUNTER - ABDD
-- Auteur : Joel (propose a Yalda)
-- Date   : 29/12/2026
-- But    : Relier les tables de Yalda a celles de Joel (tables en commun)
-- Connexion : GUNTER_YALDA
-- Prerequis : 05f de Yalda (ID en NUMBER), puis etapes 1 a 4
-- Reexecutable : une cle etrangere n'est creee que si elle n'existe pas.
--   Si une cle ne peut pas etre creee, un message ATTENTION dit pourquoi.

SET SERVEROUTPUT ON

DECLARE
    PROCEDURE ajouter_fk (p_table VARCHAR2, p_nom VARCHAR2,
                          p_colonne VARCHAR2, p_cible VARCHAR2) IS
        v_existe NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_existe
        FROM user_constraints
        WHERE constraint_name = p_nom;

        IF v_existe = 0 THEN
            EXECUTE IMMEDIATE 'ALTER TABLE ' || p_table
                || ' ADD CONSTRAINT ' || p_nom
                || ' FOREIGN KEY (' || p_colonne || ')'
                || ' REFERENCES GUNTER_DEV2.' || p_cible;
            DBMS_OUTPUT.PUT_LINE(p_nom || ' creee.');
        ELSE
            DBMS_OUTPUT.PUT_LINE(p_nom || ' deja presente.');
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('ATTENTION ' || p_nom || ' non creee : ' || SQLERRM);
    END ajouter_fk;
BEGIN
    ajouter_fk('ADRESSE',   'FK_ADRESSE_PAYS',         'ID_PAYS',        'PAYS (ID_PAYS)');
    ajouter_fk('OBTENTION', 'FK_OBTENTION_PAYS',       'ID_PAYS',        'PAYS (ID_PAYS)');
    ajouter_fk('OBTENTION', 'FK_OBTENTION_TYPEPERMIS', 'ID_TYPEPERMIS',  'TYPEPERMIS (ID_TYPEPERMIS)');
    ajouter_fk('TRAJET',    'FK_TRAJET_VEHICULE',      'ID_VEHICULE',    'VEHICULE (ID_VEHICULE)');
    ajouter_fk('TRAJET',    'FK_TRAJET_RESERVATION',   'ID_RESERVATION', 'RESERVATION (ID_RESERVATION)');
END;
/

-- Attendu : 5 lignes ENABLED
SELECT table_name, constraint_name, status
FROM user_constraints
WHERE constraint_name IN ('FK_ADRESSE_PAYS', 'FK_OBTENTION_PAYS',
                          'FK_OBTENTION_TYPEPERMIS', 'FK_TRAJET_VEHICULE',
                          'FK_TRAJET_RESERVATION')
ORDER BY table_name, constraint_name;
