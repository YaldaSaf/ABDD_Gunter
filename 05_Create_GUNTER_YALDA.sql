-- Projet ABDD Gunter — Point 5 : création du schéma spécifique de Yalda
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : créer le compte développeuse GUNTER_YALDA pour la gestion des trajets,
--       avec TS_GUNTER comme tablespace par défaut et un quota de 50 Mo.
-- À exécuter avec le compte DBA_GUNTER.

CREATE USER GUNTER_YALDA
    IDENTIFIED BY "Esig01"
    DEFAULT TABLESPACE TS_GUNTER
    QUOTA 50M ON TS_GUNTER;