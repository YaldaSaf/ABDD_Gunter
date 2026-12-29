-- Projet ABDD Gunter — Point 3b : droits du schéma commun
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : autoriser ADMIN_GUNTER à lire TRAJET pour créer une vue commune.
-- À exécuter avec le compte GUNTER_YALDA.

GRANT SELECT ON TRAJET TO ADMIN_GUNTER WITH GRANT OPTION;

SELECT grantee, table_name, privilege, grantable
FROM user_tab_privs_made
WHERE grantee = 'ADMIN_GUNTER'
  AND table_name = 'TRAJET'
  AND privilege = 'SELECT';