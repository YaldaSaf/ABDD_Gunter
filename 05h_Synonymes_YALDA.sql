-- Projet ABDD Gunter - Synonymes privés de Yalda
-- Date : 30.12.2026
-- Auteure : Yalda Safazada
-- But : accéder aux tables de Joel par leur nom court.
-- À exécuter avec GUNTER_YALDA après les droits de lecture.

CREATE OR REPLACE SYNONYM PAYS        FOR GUNTER_DEV2.PAYS;
CREATE OR REPLACE SYNONYM TYPEPERMIS  FOR GUNTER_DEV2.TYPEPERMIS;
CREATE OR REPLACE SYNONYM RESERVATION FOR GUNTER_DEV2.RESERVATION;
CREATE OR REPLACE SYNONYM VEHICULE    FOR GUNTER_DEV2.VEHICULE;

-- Vérifier les quatre synonymes et leur schéma cible.
SELECT synonym_name, table_owner, table_name
FROM user_synonyms
WHERE synonym_name IN ('PAYS', 'TYPEPERMIS', 'RESERVATION', 'VEHICULE')
ORDER BY synonym_name;

-- Tester la lecture via le synonyme.
SELECT ID_PAYS, NOM_PAYS FROM PAYS ORDER BY ID_PAYS;