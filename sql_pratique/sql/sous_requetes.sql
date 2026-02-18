-- les sous requêtes :

-- on part sur la même recherche d'infos pour Rox, quelle est son espèce ?

SELECT * FROM animal WHERE nom = 'Rox';

SELECT * FROM espece WHERE id = 1;

-- il est possible d'utiliser le résultat d'une requête dans une autre :

SELECT espece_id FROM animal WHERE nom = 'Rox';

-- on injecte dans la requête des espèces :

SELECT * FROM espece
WHERE id = (SELECT espece_id FROM animal WHERE nom = 'Rox');

-- récupérer les enfants de Bouli est un excellent exemple de sous-requête :

SELECT
    nom,
    sexe,
    date_naissance
FROM animal
WHERE pere_id = (SELECT id FROM animal WHERE nom = 'Bouli');

-- récupérer l'animal le plus vieux est aussi un bon exemple :

SELECT * FROM  animal
ORDER BY date_naissance ASC
LIMIT 1;

SELECT MIN(date_naissance) FROM animal;

SELECT * 
FROM animal
WHERE date_naissance = (SELECT MIN(date_naissance) FROM animal);

-- avec plusieurs valeurs :
-- reprenons les chiens de bergers :

SELECT r.nom
FROM race AS r
JOIN espece AS e ON r.espece_id = e.id
WHERE e.nom_courant = 'chien' AND r.nom = '%berger%';

-- ANY et ALL


-- pour tester l'existance de données :

SELECT * FROM race
WHERE EXISTS (SELECT * FROM animal WHERE race.id = animal.race_id);

SELECT * FROM race
WHERE NOT EXISTS (SELECT * FROM animal WHERE race.id = animal.race_id);

-- modification avec sous requêtes :

/*

	nom = Yoda
    date_naissance = 2010-02-06
    sexe = M
    espece = chat
    race = Maine Coon
    
*/

INSERT INTO animal (nom, sexe, date_naissance, race_id, espece_id)
SELECT 'Yoda', 'M', '2010-02-06', id race_id, espece_id FROM race
WHERE nom = 'Maine Coon';

SELECT * FROM animal WHERE nom = 'Yoda';

-- pour modifier maintenant :
-- on insère une nouvelle race :

INSERT INTO Race (nom, espece_id, description)
VALUES ('Nebelung', 2, 'Chat bleu russe, mais avec des poils longs...');

-- ensuite on met à jour les données en prenant de la table d'origine :

UPDATE animal
SET race_id = (SELECT id FROM race WHERE nom = 'Nebelung')
WHERE nom = 'Filou';

SELECT * FROM animal WHERE nom = 'Filou';

-- on peut aussi utiliser les sous requêtes dans les SELECT :

SELECT nom, (SELECT nom FROM race r WHERE r.id = a.race_id)
FROM animal a;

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


-- les sous requetes :

-- on part sur la même recherche d'infos pour Rox, quelle est son espece ?

SELECT * FROM animal WHERE nom = 'Rox';

SELECT * FROM espece WHERE id = 1;

-- il est possible d'utiliser le résultat d'une requete dans une autre :

SELECT espece_id FROM animal WHERE nom = 'Rox';

-- on inject dans la requete des espece (ici sous requete scalaire) :

SELECT * FROM espece 
WHERE id = (SELECT espece_id FROM animal WHERE nom = 'Rox');

-- récupérer les enfants de Bouli est un excellent exemple de sous-requete :
-- (nom, sexe, date_naissance)

SELECT nom,sexe,date_naissance 
FROM animal 
WHERE pere_id = (SELECT id FROM animal WHERE nom = 'Bouli');

-- récupérer l'animal le plus vieux est aussi un bon exemple :

SELECT * FROM animal
WHERE DATE(date_naissance) = (SELECT DATE(MIN(date_naissance)) FROM animal);

-- avec plusieurs valeurs :
-- reprenons les chiens de bergers

SELECT * FROM animal
WHERE race_id IN (SELECT r.id
				FROM race AS r
				JOIN espece AS e ON r.espece_id = e.id
				WHERE e.nom_courant = 'chien' AND r.nom LIKE '%berger%');

-- ANY et ALL : pour comparer les valeurs dans leur ensemble ou une par une :

SELECT * FROM animal
WHERE race_id = ANY (SELECT r.id
				FROM race AS r
				JOIN espece AS e ON r.espece_id = e.id
				WHERE e.nom_courant = 'chien' AND r.nom LIKE '%berger%');
                
SELECT * FROM animal
WHERE race_id <= ALL (SELECT r.id
				FROM race AS r
				JOIN espece AS e ON r.espece_id = e.id
				WHERE e.nom_courant = 'chien' AND r.nom LIKE '%berger%');

-- pour tester l'existence de données :

SELECT * FROM race
WHERE EXISTS (SELECT * FROM animal WHERE race.id = animal.race_id);

SELECT * FROM race
WHERE NOT EXISTS (SELECT * FROM animal WHERE race.id = animal.race_id);

-- modification avec sous requetes :

/*
	nom = Yoda
    date_naissance = 2010-02-06
    sexe = M
    espece = chat
    race = Maine Coon
*/

INSERT INTO animal(nom,sexe,date_naissance,race_id,espece_id)
SELECT 'Yoda', 'M', '2010-02-06', id race_id, espece_id 
FROM race WHERE nom = 'Maine Coon';

SELECT * FROM animal WHERE nom = 'Yoda';

-- pour modifier maintenant :
-- on insère une nouvelle race :

INSERT INTO Race (nom, espece_id, description)
VALUES ('Nebelung', 2, 'Chat bleu russe, mais avec des poils longs...');

-- ensuite on met à jour les données en prenant de la table d'origine :

UPDATE animal
SET race_id = (SELECT id FROM race WHERE nom = 'Nebelung')
WHERE nom = 'Filou';

SELECT * FROM animal WHERE nom = 'Filou';

-- on peut aussi utiliser les sous requetes dans des SELECT :

SELECT nom, (SELECT nom FROM race r WHERE r.id = a.race_id)
FROM animal a;

-- les tables dérivées, les sous requetes après FROM :

SELECT * 
FROM (
		SELECT animal.nom, espece.nom_courant as espece, race.nom as race
		FROM animal
		JOIN espece ON animal.espece_id = espece.id 
		LEFT JOIN race ON animal.race_id = race.id
		WHERE espece.nom_courant IN ('chat','perroquet amazone')
	) as chaperro
WHERE nom LIKE 'c%';




