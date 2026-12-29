-- Projet ABDD Gunter — Point 2 : création du DBA du projet
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer DBA_GUNTER pour gérer les utilisateurs, les rôles,
--       les profils et les droits communs du projet.
-- À exécuter avec le compte SYSTEM sur XEPDB1.

DROP USER DBA_GUNTER;
CREATE USER DBA_GUNTER IDENTIFIED BY Esig01
    DEFAULT TABLESPACE TS_GUNTER;

GRANT CREATE SESSION TO DBA_GUNTER;
GRANT DBA TO DBA_GUNTER;
