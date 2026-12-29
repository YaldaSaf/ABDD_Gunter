-- Projet ABDD Gunter - Harmonisation des identifiants sur la VM de test
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : passer les onze colonnes ID_* en NUMBER sur le schema deja cree.
--       Le trajet de demonstration DEMO_TRAJET_001 devient 900001.
-- A executer avec GUNTER_YALDA dans SQL Developer (F5).
-- Cas pris en charge : autres identifiants a convertir vides, et TRAJET vide
-- ou contenant uniquement le trajet de demonstration connu.

SET SERVEROUTPUT ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    v_nb_colonnes     PLS_INTEGER;
    v_nb_a_convertir  PLS_INTEGER;
    v_nb_dependances  PLS_INTEGER;
    v_nb_trajets      PLS_INTEGER;
    v_nb_lignes       PLS_INTEGER;
    v_type_trajet     VARCHAR2(30);

    CURSOR c_identifiants IS
        SELECT table_name, column_name, data_type
        FROM user_tab_columns
        WHERE (table_name, column_name) IN (
            ('NOTE', 'ID_NOTE'),
            ('ADRESSE', 'ID_ADRESSE'), ('ADRESSE', 'ID_PAYS'),
            ('OBTENTION', 'ID_CHAUFFEUR'), ('OBTENTION', 'ID_TYPEPERMIS'),
            ('OBTENTION', 'ID_PAYS'),
            ('TRAJET', 'ID_TRAJET'), ('TRAJET', 'ID_NOTE'),
            ('TRAJET', 'ID_CHAUFFEUR'), ('TRAJET', 'ID_RESERVATION'),
            ('TRAJET', 'ID_VEHICULE')
        )
        ORDER BY table_name, column_name;

    FUNCTION type_colonne(p_table VARCHAR2, p_colonne VARCHAR2) RETURN VARCHAR2 IS
        v_type VARCHAR2(30);
    BEGIN
        SELECT data_type INTO v_type
        FROM user_tab_columns
        WHERE table_name = p_table AND column_name = p_colonne;

        RETURN v_type;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION contrainte_existe(p_table VARCHAR2, p_contrainte VARCHAR2)
        RETURN BOOLEAN IS
        v_nb PLS_INTEGER;
    BEGIN
        SELECT COUNT(*) INTO v_nb
        FROM user_constraints
        WHERE table_name = p_table AND constraint_name = p_contrainte;

        RETURN v_nb > 0;
    END;
BEGIN
    IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'GUNTER_YALDA'
       OR SYS_CONTEXT('USERENV', 'CURRENT_SCHEMA') <> 'GUNTER_YALDA' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Utiliser la connexion GUNTER_YALDA.');
    END IF;

    -- Verifier les colonnes et leurs valeurs avant toute modification.
    v_nb_colonnes := 0;
    v_nb_a_convertir := 0;
    FOR c IN c_identifiants LOOP
        v_nb_colonnes := v_nb_colonnes + 1;

        IF c.data_type NOT IN ('CHAR', 'NUMBER') THEN
            RAISE_APPLICATION_ERROR(-20002,
                'Type inattendu pour ' || c.table_name || '.' || c.column_name);
        END IF;

        IF c.data_type = 'CHAR' THEN
            v_nb_a_convertir := v_nb_a_convertir + 1;

            IF c.table_name <> 'TRAJET' OR c.column_name <> 'ID_TRAJET' THEN
                EXECUTE IMMEDIATE 'SELECT COUNT(' || c.column_name || ') FROM '
                    || c.table_name INTO v_nb_lignes;

                IF v_nb_lignes > 0 THEN
                    RAISE_APPLICATION_ERROR(-20003,
                        'Conversion a preparer pour les valeurs de '
                        || c.table_name || '.' || c.column_name);
                END IF;
            END IF;
        END IF;
    END LOOP;

    IF v_nb_colonnes <> 11 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Les onze colonnes attendues sont requises.');
    END IF;

    v_type_trajet := type_colonne('TRAJET', 'ID_TRAJET');
    IF v_type_trajet = 'CHAR' THEN
        EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM TRAJET' INTO v_nb_trajets;

        -- Autoriser la reprise si la valeur numerique est deja dans la colonne temporaire.
        IF type_colonne('TRAJET', 'ID_TRAJET_TMP_NUM') = 'NUMBER' THEN
            EXECUTE IMMEDIATE q'[
                SELECT COUNT(*) FROM TRAJET
                WHERE (TRIM(ID_TRAJET) = 'DEMO_TRAJET_001'
                       AND (ID_TRAJET_TMP_NUM IS NULL OR ID_TRAJET_TMP_NUM = 900001))
                   OR (ID_TRAJET IS NULL AND ID_TRAJET_TMP_NUM = 900001)
            ]' INTO v_nb_lignes;
        ELSE
            EXECUTE IMMEDIATE q'[
                SELECT COUNT(*) FROM TRAJET
                WHERE TRIM(ID_TRAJET) = 'DEMO_TRAJET_001'
            ]' INTO v_nb_lignes;
        END IF;

        IF v_nb_trajets > 1 OR v_nb_lignes <> v_nb_trajets THEN
            RAISE_APPLICATION_ERROR(-20005,
                'TRAJET contient des identifiants a migrer separement.');
        END IF;
    END IF;

    IF v_nb_a_convertir > 0 THEN
        -- Prendre en compte les liens externes visibles dans cette connexion.
        SELECT COUNT(*) INTO v_nb_dependances
        FROM all_constraints
        WHERE constraint_type = 'R'
          AND ((owner = 'GUNTER_YALDA'
                AND table_name IN ('ADRESSE', 'NOTE', 'OBTENTION', 'TRAJET'))
               OR (r_owner = 'GUNTER_YALDA'
                   AND r_constraint_name IN ('PK_ADRESSE', 'PK_NOTE',
                                             'PK_OBTENTION', 'PK_TRAJET')))
          AND NOT (owner = 'GUNTER_YALDA' AND constraint_name = 'FK_TRAJET_NOTE');

        IF v_nb_dependances > 0 THEN
            RAISE_APPLICATION_ERROR(-20006,
                'Des cles etrangeres externes existent deja. Coordonner la migration.');
        END IF;
    END IF;

    -- Retirer la FK interne pendant la conversion des deux colonnes ID_NOTE.
    IF (type_colonne('NOTE', 'ID_NOTE') = 'CHAR'
        OR type_colonne('TRAJET', 'ID_NOTE') = 'CHAR')
       AND contrainte_existe('TRAJET', 'FK_TRAJET_NOTE') THEN
        EXECUTE IMMEDIATE 'ALTER TABLE TRAJET DROP CONSTRAINT FK_TRAJET_NOTE';
    END IF;

    FOR c IN c_identifiants LOOP
        IF c.data_type = 'CHAR'
           AND (c.table_name <> 'TRAJET' OR c.column_name <> 'ID_TRAJET') THEN
            EXECUTE IMMEDIATE 'ALTER TABLE ' || c.table_name
                || ' MODIFY (' || c.column_name || ' NUMBER)';
        END IF;
    END LOOP;

    IF v_type_trajet = 'CHAR' THEN
        IF v_nb_trajets > 0 THEN
            -- Conserver la nouvelle cle avant de modifier le type de l'ancienne.
            IF type_colonne('TRAJET', 'ID_TRAJET_TMP_NUM') IS NULL THEN
                EXECUTE IMMEDIATE 'ALTER TABLE TRAJET ADD (ID_TRAJET_TMP_NUM NUMBER)';
            END IF;

            EXECUTE IMMEDIATE q'[
                UPDATE TRAJET SET ID_TRAJET_TMP_NUM = 900001
                WHERE TRIM(ID_TRAJET) = 'DEMO_TRAJET_001'
            ]';

            IF contrainte_existe('TRAJET', 'PK_TRAJET') THEN
                EXECUTE IMMEDIATE 'ALTER TABLE TRAJET DROP CONSTRAINT PK_TRAJET';
            END IF;

            SELECT COUNT(*) INTO v_nb_lignes
            FROM user_tab_columns
            WHERE table_name = 'TRAJET' AND column_name = 'ID_TRAJET'
              AND nullable = 'N';

            IF v_nb_lignes > 0 THEN
                EXECUTE IMMEDIATE 'ALTER TABLE TRAJET MODIFY (ID_TRAJET NULL)';
            END IF;

            EXECUTE IMMEDIATE q'[
                UPDATE TRAJET SET ID_TRAJET = NULL
                WHERE TRIM(ID_TRAJET) = 'DEMO_TRAJET_001'
                  AND ID_TRAJET_TMP_NUM = 900001
            ]';
        END IF;

        EXECUTE IMMEDIATE 'ALTER TABLE TRAJET MODIFY (ID_TRAJET NUMBER)';
    END IF;

    IF type_colonne('TRAJET', 'ID_TRAJET_TMP_NUM') = 'NUMBER' THEN
        -- Restaurer la cle numerique, y compris apres une execution interrompue.
        EXECUTE IMMEDIATE '
            SELECT COUNT(*) FROM TRAJET
            WHERE (ID_TRAJET_TMP_NUM IS NULL OR ID_TRAJET_TMP_NUM <> 900001)
               OR (ID_TRAJET IS NOT NULL AND ID_TRAJET <> ID_TRAJET_TMP_NUM)
        ' INTO v_nb_lignes;

        IF v_nb_lignes > 0 THEN
            RAISE_APPLICATION_ERROR(-20007, 'Verifier les valeurs temporaires de TRAJET.');
        END IF;

        EXECUTE IMMEDIATE '
            UPDATE TRAJET SET ID_TRAJET = ID_TRAJET_TMP_NUM
            WHERE ID_TRAJET IS NULL
        ';

        IF NOT contrainte_existe('TRAJET', 'PK_TRAJET') THEN
            EXECUTE IMMEDIATE '
                ALTER TABLE TRAJET ADD CONSTRAINT PK_TRAJET PRIMARY KEY (ID_TRAJET)
            ';
        END IF;

        EXECUTE IMMEDIATE 'ALTER TABLE TRAJET DROP COLUMN ID_TRAJET_TMP_NUM';
    END IF;

    IF NOT contrainte_existe('TRAJET', 'FK_TRAJET_NOTE') THEN
        EXECUTE IMMEDIATE '
            ALTER TABLE TRAJET ADD CONSTRAINT FK_TRAJET_NOTE
            FOREIGN KEY (ID_NOTE) REFERENCES NOTE (ID_NOTE)
        ';
    END IF;

    DBMS_OUTPUT.PUT_LINE('Identifiants harmonises. Identifiant de demonstration : 900001.');
END;
/

-- Les onze colonnes doivent etre de type NUMBER.
SELECT table_name, column_name, data_type
FROM user_tab_columns
WHERE table_name IN ('NOTE', 'ADRESSE', 'OBTENTION', 'TRAJET')
  AND SUBSTR(column_name, 1, 3) = 'ID_'
ORDER BY table_name, column_id;

-- La PK de TRAJET et la FK interne doivent etre actives.
SELECT table_name, constraint_name, status
FROM user_constraints
WHERE constraint_name IN ('PK_TRAJET', 'FK_TRAJET_NOTE')
ORDER BY constraint_name;

-- Ce resultat permet de verifier que l'heure et la distance sont conservees.
SELECT ID_TRAJET, HEURE_TRAJET, DISTANCE_TRAJET
FROM TRAJET
WHERE ID_TRAJET = 900001;
