-- Projet ABDD Gunter — Point 5 : clés étrangères de Yalda
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : relier les tables de la partie Gestion des trajets.
-- À exécuter avec le compte GUNTER_YALDA après le script 05c.

DECLARE
    v_existe NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_existe
    FROM user_constraints
    WHERE table_name = 'TRAJET'
      AND constraint_name = 'FK_TRAJET_NOTE';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE q'[
            ALTER TABLE TRAJET
            ADD CONSTRAINT FK_TRAJET_NOTE
            FOREIGN KEY (ID_NOTE)
            REFERENCES NOTE (ID_NOTE)
        ]';
    END IF;
END;
/

SELECT table_name, constraint_name, r_constraint_name, status
FROM user_constraints
WHERE constraint_name = 'FK_TRAJET_NOTE';