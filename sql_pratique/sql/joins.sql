-- les index :

SELECT * FROM animal
WHERE espece = 'perroquet';

CREATE INDEX in_esp ON animal(espece);

-- les jointures :

SELECT * FROM animal;
SELECT * FROM espece;

SELECT animal.nom, espece.nom_courant
AS espece
FROM animal
JOIN espece
ON animal.espece_id = espece.id
WHERE nom = 'Rox';

-- quelle est la race de Rox ?

SELECT espece.nom_courant
FROM animal
JOIN espece
ON animal.espece_id = espece.id
WHERE animal.nom = 'Rox';

-- v2 (correction) :

SELECT r.nom
FROM animal
AS a 
JOIN race
AS r
ON a.race_id = r.id
WHERE a.nom = 'Rox';

--

SELECT animal.nom, race.nom AS race
FROM animal LEFT JOIN race
ON animal.race_id= race.id;

SELECT animal.nom, race.nom AS race
FROM animal RIGHT JOIN race
ON animal.race_id= race.id;

SELECT animal.nom, espece.nom_courant AS espece, race.nom AS race
FROM animal
JOIN espece
ON animal.espece_id= espece.id
LEFT JOIN race
ON animal.race_id = race.id;

-- on peut aussi utiliser des alias :

SELECT a.nom, e.nom_courant AS espece, r.nom AS race
FROM animal AS a
JOIN espece AS e
ON a.espece_id= e.id
LEFT JOIN race AS r
ON a.race_id = r.id;

-- les index :

SELECT * FROM animal WHERE espece = 'perroquet';

CREATE INDEX ix_esp ON animal(espece);

CREATE INDEX ix_nom ON animal(nom);

-- les jointures :

SELECT * FROM animal;
SELECT * FROM espece;

SELECT animal.nom, espece.nom_courant as espece
FROM animal
JOIN espece ON animal.espece_id = espece.id 
WHERE animal.nom = 'rox';

-- quel est la race de rox ?

SELECT animal.nom as nom_animal, race.nom as nom_race
FROM animal
JOIN race ON animal.race_id = race.id
WHERE animal.nom = 'rox';

-- mais que se passe t'il pour les autres animaux :

SELECT animal.nom as nom_animal, race.nom as nom_race
FROM animal
JOIN race ON animal.race_id = race.id;

-- à cause de la jointure interne, on retire les valeurs sans associations (JOIN = INNER JOIN)
-- si on veut garder les valeurs sans associations, jointures externes :

SELECT animal.nom, race.nom as race
FROM animal LEFT JOIN race 					-- LEFT pour garder les données de la table de gauche
	ON animal.race_id = race.id;

SELECT animal.nom, race.nom as race
FROM animal RIGHT JOIN race 				-- RIGHT pour garder les données de la table de droite
	ON animal.race_id = race.id;

-- plusieurs jointures :

SELECT animal.nom, espece.nom_courant as espece, race.nom as race
FROM animal
JOIN espece ON animal.espece_id = espece.id 
LEFT JOIN race ON animal.race_id = race.id;

-- on peut aussi utiliser des alias :

SELECT 
    a.nom, e.nom_courant AS espece, r.nom AS race
FROM
    animal AS a
        JOIN
    espece AS e ON a.espece_id = e.id
        LEFT JOIN
    race AS r ON a.race_id = r.id;
