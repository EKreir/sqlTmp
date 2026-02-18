-- les fonctions d'agrégations

SELECT MIN(date_naissance),
MAX(nom)
FROM animal;

SELECT SUM(prix), AVG(prix), SUM(prix)/(SELECT COUNT(prix) FROM race)
FROM race;

SELECT COUNT(*)
FROM race;

SELECT GROUP_CONCAT(nom_courant SEPARATOR ' - ') AS liste -- (STR_AGG)
FROM espece;

SELECT COUNT(*) AS nb_animaux, COUNT(race_id) AS nb_races_connues, COUNT(DISTINCT race_id) AS nb_race_diff
FROM animal;

-- le regroupement :

SELECT espece_id, COUNT(*) AS nb_animaux
FROM animal
GROUP BY espece_id;

-- avec un petit sous total :

SELECT espece_id, COUNT(*) AS nb_animaux
FROM animal
GROUP BY espece_id WITH ROLLUP;

-- on complète avec une jointure :

SELECT e.nom_courant, COUNT(*) AS nb_animaux
FROM animal a
JOIN espece e ON a.espece_id = e.id
GROUP BY espece_id;

-- avec plusieurs critères :

SELECT e.nom_courant espece, sexe, COUNT(*) AS nb_animaux
FROM animal a
JOIN espece e ON a.espece_id = e.id
GROUP BY e.nom_courant, sexe;

-- filtrer sur les données agréguées :

SELECT e.nom_courant espece, sexe, COUNT(*) AS nb_animaux
FROM animal a
JOIN espece e ON a.espece_id = e.id
GROUP BY e.nom_courant, sexe
HAVING COUNT(*) < 4;



-- 1. De combien de chiens connaissons-nous le père ?

SELECT 
    COUNT(a.pere_id) AS nb_chiens_avec_pere
FROM animal a
JOIN espece e ON a.espece_id = e.id
WHERE e.nom_courant = 'chien';


SELECT COUNT(*) AS nb_chiens_avec_pere
FROM animal a
JOIN espece e ON a.espece_id = e.id
WHERE e.nom_courant = 'chien'
AND a.pere_id IS NOT NULL;


-- 2. En moyenne, quel est le prix d'un chien ou d'un chat de race, par espèce, et en général ?

SELECT 
    e.nom_courant AS espece,
    AVG(r.prix) AS prix_moyen
FROM race r
JOIN espece e ON r.espece_id = e.id
WHERE e.nom_courant IN ('chien', 'chat')
GROUP BY e.nom_courant WITH ROLLUP;


SELECT 
    e.nom_courant AS espece,
    AVG(r.prix) AS prix_moyen
FROM race r
JOIN espece e ON r.espece_id = e.id
WHERE e.nom_courant IN ('chien', 'chat')
GROUP BY e.nom_courant WITH ROLLUP;

-- variante rollup :

SELECT 
    e.nom_courant AS espece,
    AVG(r.prix) AS prix_moyen
FROM race r
JOIN espece e ON r.espece_id = e.id
WHERE e.nom_courant IN ('chien', 'chat')
GROUP BY e.nom_courant WITH ROLLUP;


-- 3. Combien avons-nous de perroquets mâles et femelles, 
-- et quels sont leurs noms (en une seule requête, bien sûr) ?

SELECT 
    a.sexe,
    COUNT(*) AS nb_perroquets,
    GROUP_CONCAT(a.nom ORDER BY a.nom SEPARATOR ', ') AS noms
FROM animal a
JOIN espece e ON a.espece_id = e.id
WHERE e.nom_courant = 'perroquet amazone'
GROUP BY a.sexe;


SELECT 
    a.sexe,
    COUNT(*) AS nb_perroquets,
    GROUP_CONCAT(a.nom ORDER BY a.nom SEPARATOR ', ') AS noms
FROM animal a
JOIN espece e ON a.espece_id = e.id
WHERE e.nom_courant = 'perroquet amazone'
GROUP BY a.sexe;


-- 4. Quelles sont les espèces (triées par ordre alphabétique du nom latin) 
-- dont nous possédons moins de cinq mâles ?

SELECT 
    e.nom_latin,
    COUNT(*) AS nb_males
FROM animal a
JOIN espece e ON a.espece_id = e.id
WHERE a.sexe = 'M'
GROUP BY e.nom_latin
HAVING COUNT(*) < 5
ORDER BY e.nom_latin;


SELECT 
    e.nom_latin,
    COUNT(*) AS nb_males
FROM animal a
JOIN espece e ON a.espece_id = e.id
WHERE a.sexe = 'M'
GROUP BY e.nom_latin
HAVING COUNT(*) < 5
ORDER BY e.nom_latin ASC;


-- Bonus :
-- Quel serait le coût, par espèce et au total, de l'adoption de
-- Parlotte, Spoutnik, Caribou, Cartouche, Cali, Canaille, Yoda, Zambo et Lulla ?
-- COALESCE()
 

SELECT 
    e.nom_courant AS espece,
    SUM(COALESCE(r.prix, e.prix)) AS cout_adoption
FROM animal a
JOIN espece e ON a.espece_id = e.id
LEFT JOIN race r ON a.race_id = r.id
WHERE a.nom IN (
    'Parlotte', 'Spoutnik', 'Caribou', 'Cartouche',
    'Cali', 'Canaille', 'Yoda', 'Zambo', 'Lulla'
)
GROUP BY e.nom_courant WITH ROLLUP;

/*

LEFT JOIN (toutes les races ne sont pas connues)
COALESCE() utilisé à bon escient
SUM() + GROUP BY
ROLLUP pour le total
Requête réaliste (logique métier)

*/
