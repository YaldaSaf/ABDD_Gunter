-- Projet : GUNTER - ABDD
-- Auteur : Joel
-- Date   : 09/12/2026 (modifie le 18/12/2026)
-- But    : Donnees de test dans PAYS, TYPEPERMIS, VEHICULE et RESERVATION
-- Connexion : GUNTER_DEV2
--
-- Reexecutable SANS erreur : on utilise MERGE (insere la ligne si elle
--   n'existe pas, sinon la met a jour). Plus de DELETE : un DELETE sur PAYS
--   echouerait (ORA-02292) des que Yalda a des ADRESSE qui pointent dessus.
-- Les colonnes vers Andrea / Yalda (client, type, categorie, adresses)
--   restent vides (NULL) : une cle etrangere accepte NULL, le script
--   marche donc meme si leurs tables sont vides.

-- Pays ------------------------------------------------------------------
MERGE INTO PAYS t
USING (SELECT 1 AS ID, 'Suisse'    AS NOM FROM DUAL UNION ALL
       SELECT 2,       'France'           FROM DUAL UNION ALL
       SELECT 3,       'Allemagne'        FROM DUAL UNION ALL
       SELECT 4,       'Italie'           FROM DUAL) s
ON (t.ID_PAYS = s.ID)
WHEN MATCHED     THEN UPDATE SET t.NOM_PAYS = s.NOM
WHEN NOT MATCHED THEN INSERT (ID_PAYS, NOM_PAYS) VALUES (s.ID, s.NOM);

-- Types de permis ---------------------------------------------------------
MERGE INTO TYPEPERMIS t
USING (SELECT 1 AS ID, 'B' AS CODE, 'Voiture' AS DESCR FROM DUAL UNION ALL
       SELECT 2,       'A',         'Moto'             FROM DUAL UNION ALL
       SELECT 3,       'C',         'Camion'           FROM DUAL UNION ALL
       SELECT 4,       'D',         'Autobus'          FROM DUAL) s
ON (t.ID_TYPEPERMIS = s.ID)
WHEN MATCHED     THEN UPDATE SET t.CODE_TYPEPERMIS = s.CODE,
                                 t.DESCRIPTION_TYPEPERMIS = s.DESCR
WHEN NOT MATCHED THEN INSERT (ID_TYPEPERMIS, CODE_TYPEPERMIS, DESCRIPTION_TYPEPERMIS)
                      VALUES (s.ID, s.CODE, s.DESCR);

-- Cle etrangere interne : le permis B (voiture) est couvert par le C (camion)
-- (illustre la vue V_EQUIVALENCES_PERMIS)
UPDATE TYPEPERMIS SET ID_TYPEPERMIS_EST_COUVERT_PAR = 3 WHERE ID_TYPEPERMIS = 1;

-- Vehicules ---------------------------------------------------------------
MERGE INTO VEHICULE t
USING (SELECT 1 AS ID, 'Toyota'  AS MARQUE, 'Prius'    AS MODELE, 'GE 123456' AS IMMAT FROM DUAL UNION ALL
       SELECT 2,       'Mercedes',          'Classe E',           'GE 654321'          FROM DUAL UNION ALL
       SELECT 3,       'Tesla',             'Model 3',            'VD 111222'          FROM DUAL UNION ALL
       SELECT 4,       'Volkswagen',        'Transporter',        'GE 999888'          FROM DUAL) s
ON (t.ID_VEHICULE = s.ID)
WHEN MATCHED     THEN UPDATE SET t.MARQUE_VEHICULE = s.MARQUE,
                                 t.MODELE_VEHICULE = s.MODELE,
                                 t.NOIMMAT_VEHICULE = s.IMMAT
WHEN NOT MATCHED THEN INSERT (ID_VEHICULE, MARQUE_VEHICULE, MODELE_VEHICULE, NOIMMAT_VEHICULE)
                      VALUES (s.ID, s.MARQUE, s.MODELE, s.IMMAT);

-- Reservations (dates relatives a aujourd'hui pour que la vue de suivi
-- montre des trajets passes et a venir) -----------------------------------
MERGE INTO RESERVATION t
USING (SELECT 1 AS ID, TRUNC(SYSDATE) - 10 AS DRES, TRUNC(SYSDATE) - 5 AS DTRAJ, 'TERMINEE'  AS STATUT FROM DUAL UNION ALL
       SELECT 2,       TRUNC(SYSDATE) - 2,          TRUNC(SYSDATE) + 3,          'CONFIRMEE'           FROM DUAL UNION ALL
       SELECT 3,       TRUNC(SYSDATE) - 1,          TRUNC(SYSDATE) + 7,          'EN ATTENTE'          FROM DUAL UNION ALL
       SELECT 4,       TRUNC(SYSDATE) - 3,          TRUNC(SYSDATE) + 1,          'ANNULEE'             FROM DUAL) s
ON (t.ID_RESERVATION = s.ID)
WHEN MATCHED     THEN UPDATE SET t.DATE_RESERVATION = s.DRES,
                                 t.DATEPREVUETRAJET = s.DTRAJ,
                                 t.STATUT_RESERVATION = s.STATUT
WHEN NOT MATCHED THEN INSERT (ID_RESERVATION, DATE_RESERVATION, DATEPREVUETRAJET, STATUT_RESERVATION)
                      VALUES (s.ID, s.DRES, s.DTRAJ, s.STATUT);

-- Validation
COMMIT;
