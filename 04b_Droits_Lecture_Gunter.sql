-- Projet ABDD Gunter — Point 4 : accès aux vues en lecture
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : permettre au rôle de lecture de consulter les trajets à facturer.
-- À exécuter avec ADMIN_GUNTER.

GRANT SELECT ON V_TRAJETS_A_FACTURER TO ROLE_GUNTER_LECTURE;