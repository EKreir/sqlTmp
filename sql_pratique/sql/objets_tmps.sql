-- objets temporaires :

-- les tables dérivées, les sous requêtes après FROM :

SELECT *
FROM
(SELECT animal.nom, espece.nom_courant  AS espece, race.nom AS race
FROM animal
JOIN espece ON animal.espece_id = espece.id
LEFT JOIN race ON animal.race_id = race.id
WHERE espece.nom_courant IN ('chat', 'perroquet amazone'))
AS chaperro
WHERE nom LIKE 'c%';

-- les CTE (Common Table Expression) :

WITH cte_chaperro AS
(SELECT animal.nom, espece.nom_courant  AS espece, race.nom AS race
FROM animal
JOIN espece ON animal.espece_id = espece.id
LEFT JOIN race ON animal.race_id = race.id
WHERE espece.nom_courant IN ('chat', 'perroquet amazone'))

SELECT * FROM cte_chaperro WHERE date_naissance < '2007-01-01';

-- une requête enregistrée, les vues :

CREATE VIEW v_chaperro AS
(SELECT animal.nom, sexe, date_naissance, espece.nom_courant  AS espece, race.nom AS race
FROM animal
JOIN espece ON animal.espece_id = espece.id
LEFT JOIN race ON animal.race_id = race.id
WHERE espece.nom_courant IN ('chat', 'perroquet amazone'));

SELECT * FROM v_chaperro;

-- la table temporaire :

CREATE TEMPORARY TABLE tmp_chaperro AS
(SELECT animal.nom, sexe, date_naissance, espece.nom_courant  AS espece, race.nom AS race
FROM animal
JOIN espece ON animal.espece_id = espece.id
LEFT JOIN race ON animal.race_id = race.id
WHERE espece.nom_courant IN ('chat', 'perroquet amazone'));

SELECT * FROM tmp_chaperro;