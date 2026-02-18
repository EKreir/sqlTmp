-- les commandes du DML (Data Model Language) :
-- SELECT, INSERT, UPDATE, DELETE

USE elevage;

-- on insère des valeurs dans les champs

INSERT INTO animal
VALUES(1, 'chien', 'M', '2011-12-01T10:45:23', 'Rox', 'Aime bien les papouilles');

SELECT * FROM animal;

INSERT INTO animal(nom, espece, date_naissance, sexe)
VALUES ('Donatelo', 'tortue', '2007-03-23', 'M'),
	('Leo', 'tortue', '2007-03-23', 'F'),
    ('Raph', 'tortue', '2007-03-23', 'F'),
    ('Mickeylo', 'tortue', '2007-03-23', NULL),
    ('Splinter', 'rat', '2007-03-23', 'M');
    
SELECT * FROM animal;

-- insérer un fichier plat par ligne de commande :

/*

LOAD DATA INFILE "fichier"
INTO TABLE animal
FIELDS SEPARATOR ";"
LINES SEPARATOR "\r\n"

*/

SELECT * 		-- * = toutes les colonnes 
FROM animal;	-- la table source

SELECT nom, espece, sexe
FROM animal;

-- lorsqu'on filtre des données avec WHERE :

SELECT *
FROM animal
WHERE espece = 'chien';

SELECT *
FROM animal
WHERE nom > 'r';

SELECT *
FROM animal
WHERE date_naissance <= '2007-01-01';

SELECT *
FROM animal
WHERE sexe != 'M';

-- ou :

SELECT *
FROM animal
WHERE sexe <> 'M';

-- le cas du NULL :

SELECT *
FROM animal
WHERE sexe IS NULL;

SELECT *
FROM animal
WHERE sexe IS NOT NULL;

-- opérateurs logiques : AND, OR et NOT

SELECT *
FROM animal
WHERE espece = 'chien' AND sexe = 'F';

SELECT *
FROM animal
WHERE espece = 'tortue' OR espece = 'rat';

SELECT *
FROM animal
WHERE (espece = 'tortue' OR espece = 'rat') AND sexe = 'M';

-- il faut tous les animaux nés après 2009
-- et aussi tous les chats mâles
-- ainsi que les chats femelles nés avant juin 2007

SELECT *
FROM animal
WHERE 
    date_naissance > '2009-12-31'
    OR (
        espece = 'chat'
        AND sexe IS NOT NULL
        AND date_naissance < '2007-06-01'
    );
    
    -- v2 :
    
SELECT *
FROM animal
WHERE 
    date_naissance > '2009-12-31'
    OR (
        espece = 'chat'
        AND sexe = 'M'
    )
    OR (
        espece = 'chat'
        AND sexe = 'F'
        AND date_naissance < '2007-06-01'
    );

-- les outils supp du SELECT :

SELECT DISTINCT espece FROM animal; -- valeurs différentes

SELECT * FROM animal ORDER BY espece, date_naissance DESC; -- DESC = décroissant

SELECT * FROM animal LIMIT 10 OFFSET 5;

SELECT * FROM animal
WHERE id IN (1, 3, 4, 12, 23, 34, 42);

SELECT * FROM animal
WHERE date_naissance BETWEEN '2008-01-01' AND '2008-06-01';

-- la recherche approximative :

SELECT * FROM animal
WHERE nom LIKE '_o%'; -- % = n'importe quels caractères et '_' = une seule lettre

-- il me faut l'animal le plus vieux pour lequel le nom contient un 'u'

SELECT *
FROM animal
WHERE nom LIKE '%u%'
ORDER BY date_naissance ASC
LIMIT 1;

-- mise à jour des données

UPDATE animal
SET sexe = 'F', commentaires = 'Vérification non erreurs'
WHERE nom = 'Bubulle';

SELECT * FROM animal WHERE nom = 'Bubulle';

-- suppression des données

DELETE FROM animal
WHERE nom = 'Zoulou';

-- TRUNCATE TABLE animal;