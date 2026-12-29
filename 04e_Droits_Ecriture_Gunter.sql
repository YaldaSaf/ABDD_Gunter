-- Projet ABDD Gunter — Point 4 : droits de lecture et d'écriture
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : permettre à ROLE_GUNTER_ECRITURE de lire la vue de saisie
--       et de modifier l'heure de départ et la distance parcourue.
-- À exécuter avec ADMIN_GUNTER après la création de V_SAISIE_TRAJETS.

GRANT SELECT ON V_SAISIE_TRAJETS TO ROLE_GUNTER_ECRITURE;

GRANT UPDATE (HEURE_TRAJET, DISTANCE_TRAJET)
ON V_SAISIE_TRAJETS TO ROLE_GUNTER_ECRITURE;
