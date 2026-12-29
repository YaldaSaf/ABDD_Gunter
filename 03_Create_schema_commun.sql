-- Projet ABDD Gunter — Point 3 : création du schéma commun
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer ADMIN_GUNTER et lui donner les droits de connexion
--       et de création des vues communes.
-- À exécuter avec le compte DBA_GUNTER.

DROP USER ADMIN_GUNTER;

-- USER SQL
CREATE USER "ADMIN_GUNTER" IDENTIFIED BY "Esig01"  
DEFAULT TABLESPACE "TS_GUNTER";

-- QUOTAS
ALTER USER "ADMIN_GUNTER" QUOTA UNLIMITED ON "TS_GUNTER";

-- ROLES

-- SYSTEM PRIVILEGES
GRANT CREATE VIEW TO "ADMIN_GUNTER" ;
GRANT CREATE SESSION TO "ADMIN_GUNTER" ;

