-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 29/12/2026
-- But    : Lancer tous les scripts de Joel dans le bon ordre
-- Connexion : GUNTER_DEV2
-- Reexecutable : aucun DROP, tout peut etre relance

SET SERVEROUTPUT ON

PROMPT === 08 : tables ===
@@08_Create_Tables_Joel.sql
PROMPT === 09 : droits ===
@@09_Grant_Privileges_Joel.sql
PROMPT === 10 : cle etrangere interne ===
@@10_Create_FK_Interne_Joel.sql
PROMPT === 12 : cles etrangeres vers ADRESSE de Yalda ===
@@12_Create_FK_Yalda_Joel.sql
PROMPT === 13 : synonyme ===
@@13_Create_Synonyms_Joel.sql
PROMPT === 14 : donnees de test ===
@@14_Insert_Data_Joel.sql
PROMPT === 15 : vues ===
@@15_Create_Views_Joel.sql
PROMPT === 16 : verification ===
@@16_Verification_Joel.sql
