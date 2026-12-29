-- Projet ABDD Gunter — Point 3a : vues du schéma commun
-- Date : 29.12.2026
-- Auteure : Yalda Safazada
-- But : lister les trajets à traiter par le service facturation.
-- À exécuter avec ADMIN_GUNTER après le droit de lecture sur TRAJET.

CREATE OR REPLACE VIEW V_TRAJETS_A_FACTURER AS
SELECT ID_TRAJET,
       ID_RESERVATION,
       ID_CHAUFFEUR,
       ID_VEHICULE,
       DISTANCE_TRAJET
FROM GUNTER_YALDA.TRAJET
WHERE TRIM(DISTANCE_TRAJET) IS NOT NULL
  AND TRIM(DATEFACTURATION_TRAJET) IS NULL;


CREATE OR REPLACE VIEW V_EVALUATIONS_TRAJETS AS
SELECT t.ID_TRAJET,
       t.ID_CHAUFFEUR,
       n.ID_NOTE,
       n.DESC_NOTE
FROM GUNTER_YALDA.TRAJET t 
JOIN GUNTER_YALDA.NOTE n 
    ON n.ID_NOTE = t.ID_NOTE;

-- Préparer l'affichage des adresses et conserver leurs coordonnées.
CREATE OR REPLACE VIEW V_ADRESSES_AFFICHAGE AS
SELECT ID_ADRESSE,
       TRIM(TRIM(RUE_ADRESSE) || ' ' || TRIM(NO_ADRESSE)) AS LIGNE_RUE,
       TRIM(TRIM(CP_ADRESSE) || ' ' || TRIM(LOCALITE_ADRESSE)) AS LIGNE_LOCALITE,
       ID_PAYS,
       TRIM(COORDONNEES_ADRESSE) AS COORDONNEES
FROM GUNTER_YALDA.ADRESSE;

-- Vérifier que la vue existe et qu'elle est valide.
SELECT object_name, status
FROM user_objects
WHERE object_type = 'VIEW'
  AND object_name IN('V_TRAJETS_A_FACTURER','V_EVALUATIONS_TRAJETS','V_ADRESSES_AFFICHAGE')
ORDER BY object_name;