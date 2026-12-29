-- Projet ABDD Gunter — Point 1 : création du tablespace permanent
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer TS_GUNTER pour stocker les données des schémas du projet.
-- À exécuter avec le compte SYSTEM sur XEPDB1.

DROP TABLESPACE TS_GUNTER;
CREATE TABLESPACE TS_GUNTER 
    DATAFILE '/opt/oracle/oradata/XE/XEPDB1/GUNTER_TS' SIZE 100M REUSE
    AUTOEXTEND ON NEXT 50M MAXSIZE 1G 
    SEGMENT SPACE MANAGEMENT AUTO 
    EXTENT MANAGEMENT LOCAL AUTOALLOCATE;   
    