-- les opérateurs d'ensembles :

SELECT nom_courant, 'espece' AS origine FROM espece
UNION
SELECT nom, 'race' FROM race;

-- les opérateurs intersect et except :

SELECT race_id FROM animal
UNION ALL -- afficher les doublons
SELECT id FROM race;

-- avec INTERSECT, on récupère les valeurs communes :

SELECT race_id FROM animal
INTERSECT
SELECT id FROM race;

-- avec EXCEPT, on récupère les valeurs présentes dans la 1ere requête :
-- mais absente dans la 2eme

SELECT race_id FROM animal
EXCEPT
SELECT id FROM race;

SELECT id FROM race
EXCEPT
SELECT race_id FROM animal;

SELECT * FROM race
WHERE id IN (SELECT id FROM race
	EXCEPT
	SELECT race_id FROM animal);