-- Projet : GUNTER - ABDD 
-- Auteure : Yalda Safazada
-- Date :  31.12.2026
-- Vérification des privilèges des rôles
-- 4 rôles différents minimum pour toute l'équipe 
-- avec au moins un privilège système (CREATE TABLE, SESSION) et un privilège sur un object dans chacun
-- A exécuter avec DBA_GUNTER_ESIGLOCA

SELECT r.role,
       (SELECT COUNT(*) FROM dba_sys_privs s
        WHERE s.grantee = r.role) AS droits_systeme,
       (SELECT COUNT(*) FROM dba_tab_privs t
        WHERE t.grantee = r.role)
       + (SELECT COUNT(*) FROM dba_col_privs c
          WHERE c.grantee = r.role) AS droits_objets
FROM dba_roles r
WHERE r.role IN (
    'ROLE_DEV_YALDA',
    'ROLE_DEV_JOEL',
    'ROLE_GUNTER_LECTURE',
    'ROLE_GUNTER_ECRITURE'
)
ORDER BY r.role;
