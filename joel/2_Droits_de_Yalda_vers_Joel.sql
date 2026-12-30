-- Projet : GUNTER - ABDD
-- Auteur : Joel (propose a Yalda)
-- Date   : 29/12/2026
-- But    : Donner a GUNTER_DEV2 l'acces a la table ADRESSE de Yalda
--          (une reservation a une adresse de depart et une d'arrivee)
-- Connexion : GUNTER_YALDA
-- Prerequis : 1_Compte_GUNTER_DEV2.sql, et 05f de Yalda (ID en NUMBER)
-- Reexecutable : un GRANT peut etre relance sans probleme

-- Lire les adresses via le rôle développeur de Joel.
GRANT SELECT ON ADRESSE TO ROLE_DEV_JOEL;

-- Permettre au compte de Joel de créer ses clés étrangères.
GRANT REFERENCES ON ADRESSE TO GUNTER_DEV2;


-- Attendu : ID_ADRESSE de type NUMBER. Si c'est CHAR : lancer d'abord le 05f.
SELECT table_name, column_name, data_type
FROM user_tab_columns
WHERE table_name = 'ADRESSE' AND column_name = 'ID_ADRESSE';
