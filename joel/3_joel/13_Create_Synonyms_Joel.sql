-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (adapte le 29/12/2026 aux noms du depot de Yalda)
-- But    : Synonyme prive vers la table ADRESSE de Yalda
--          (pas de synonyme public)
-- Connexion : GUNTER_DEV2
-- Reexecutable : CREATE OR REPLACE remplace le synonyme s'il existe
-- Andrea : ses synonymes seront ajoutes quand son compte existera ici.

CREATE OR REPLACE SYNONYM ADRESSE FOR GUNTER_YALDA.ADRESSE;

-- Attendu : un nombre, sans erreur (0 si la table est vide)
SELECT COUNT(*) AS NB_ADRESSES FROM ADRESSE;
