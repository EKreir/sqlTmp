-- les fonctions et leur utilisation :

ALTER TABLE Race 
ADD COLUMN prix DECIMAL(7,2) UNSIGNED;
 
ALTER TABLE Espece 
ADD COLUMN prix DECIMAL(7,2) UNSIGNED;
 
-- Remplissage des colonnes "prix"
UPDATE Espece SET prix = 200 WHERE id = 1;
UPDATE Espece SET prix = 150 WHERE id = 2;
UPDATE Espece SET prix = 140 WHERE id = 3;
UPDATE Espece SET prix = 700 WHERE id = 4;
UPDATE Espece SET prix = 10 WHERE id = 5;
UPDATE Espece SET prix = 75 WHERE id = 6;
 
UPDATE Race SET prix = 450 WHERE id = 1;
UPDATE Race SET prix = 900 WHERE id = 2;
UPDATE Race SET prix = 950 WHERE id = 3;
UPDATE Race SET prix = 800 WHERE id = 4;
UPDATE Race SET prix = 700 WHERE id = 5;
UPDATE Race SET prix = 1200 WHERE id = 7;
UPDATE Race SET prix = 950 WHERE id = 8;
UPDATE Race SET prix = 600 WHERE id = 9;

SELECT * FROM animal;
SELECT * FROM espece;
SELECT * FROM race;

-- les opérations arithmétiques :

SELECT nom, prix, prix - 20, prix + 30, prix * 2, prix / 2, prix + prix * 0.2
FROM race;

SELECT nom, LENGTH(nom), OCTET_LENGTH(nom) -- scalaires
FROM animal;

SELECT MIN(date_naissance) -- agrégation
FROM animal;

SELECT CURRENT_TIMESTAMP();

SELECT REPLACE('bla bla bla', 'bla', 'oh');

-- fonctions mathématiques :

SELECT FLOOR(3.56), FLOOR(3.16); -- arrondi inf
SELECT CEILING(3.56), CEILING(3.16); -- arrondi sup

SELECT ROUND(6859123.25472, 3), ROUND(6859123.25472), ROUND(6859123.25472, -2);

SELECT RAND(); -- aléa entre 0 et 1

SELECT * FROM animal
ORDER BY RAND()
LIMIT 10;

-- fonctions de chaines de caractères :

SELECT REPEAT('bla ', 3);

SELECT '            bla bla bla               ',
TRIM('            bla bla bla               '),
TRIM('123' FROM '123 bla bla bla 123321');

SELECT REPLACE('           bla bla bla            ', ' ', '');

SELECT LEFT('123456789', 3),
RIGHT('123456789', 3);

SELECT SUBSTRING('dans cette chaine', 6, 5); -- chaine, pos_départ, nb caractères

SELECT LOCATE('la', 'blablabla', 3);

SELECT UPPER('tEst SUr cECi HAhahA'),
LOWER('tEst SUr cECi HAhahA');

SELECT CONCAT('Je m''appelle', nom, 'et né le', date_naissance),
CONCAT_WS(' ','Je m''appelle', nom, 'et né le', date_naissance)
FROM animal;

-- quelques fonctions exotiques :

SELECT USER();
SELECT CAST('20240226' AS DATE),
CAST('123456.789211' AS DECIMAL(8,2));

SELECT * FROM animal WHERE id = '62';

SELECT LAST_INSERT_ID();

INSERT INTO Race (nom, espece_id, description, prix)
VALUES ('Rottweiller', 1, 'Chien d''apparence solide, bien musclé, à la robe noire avec des taches feu bien délimitées.', 600.00);
 
INSERT INTO Animal (sexe, date_naissance, nom, espece_id, race_id)
VALUES ('M', '2010-11-05', 'Pipo', 1, LAST_INSERT_ID());

-- date et heures :

SELECT CURRENT_TIMESTAMP(), NOW();

SELECT date_naissance, YEAR(date_naissance), MONTH(date_naissance), DAY(date_naissance)
FROM animal;

SELECT QUARTER(date_naissance), WEEK(date_naissance), WEEKDAY(date_naissance)
FROM animal;

SELECT DAYNAME(date_naissance), MONTHNAME(date_naissance)
FROM animal;

SELECT DATE(date_naissance), TIME(date_naissance)
FROM animal;

SELECT HOUR(date_naissance), SECOND(date_naissance)
FROM animal;

-- date format :

SELECT nom, DATE_FORMAT(date_naissance, '%W %d %M %Y')
FROM animal;

SELECT LAST_DAY('2020-02-20')
FROM animal;

-- calcul de durée et d'interval :

SELECT TIMESTAMPDIFF(YEAR, date_naissance, NOW()) age
FROM animal;

SELECT TIMESTAMPDIFF(DAY, date_naissance, NOW()) age
FROM animal;

SELECT NOW() - INTERVAL 5 YEAR,
NOW() + INTERVAL 3 WEEK;




