-- les commandes de base du DDL (Data Definition Language) :
-- CREATE, ALTER et DROP

-- CREATE DATABASE test;

-- se déplacer dans la base de travail :

-- USE test;

CREATE TABLE num_entier(
	minus TINYINT,		-- 1 octet, valeurs de -128 à +127
    petit SMALLINT,		-- 2 octets, valeurs environ -23750 à +32750
    entier INT,			-- 4 octets, -2e9 à +2e9
    large BIGINT		-- 8 octets, -9e18 à +9e18
);

INSERT INTO num_entier
VALUES (-120, 32000, '1234456', 123456789.987);

SELECT * FROM num_entier;

-- les différents types décimaux
-- NUMERIC et DECIMAL fonctionent EXATCEMENT de la même manière

CREATE TABLE num_deci(
	decimaux DECIMAL(19,4), -- 19 chiffres en tout avec 4 chiffres après la virgule
    numerique NUMERIC (5), -- 5 chiffres sans chiffre après la virgule
    flottant FLOAT
);

-- différents types de chaines de caractères

CREATE TABLE chaines(
	fixe CHAR(10), -- limit 10 caractères, toujours 10 octets, plus rapide en écriture
    variable VARCHAR(20), -- limit ici de 20 caractères, 1 caractère = 1 octet
    volumineux TEXT -- pour les cahactères volumineux
);

-- différents types de date / heure

CREATE TABLE tempo(
	dates DATE,
    heures TIME,
    horodateur DATETIME
);

-- --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE DATABASE elevage;

USE elevage;

CREATE TABLE animal(
	id SMALLINT UNSIGNED AUTO_INCREMENT,
	espece VARCHAR(30),
    sexe CHAR(1),
    date_naissance DATETIME,
    nom VARCHAR(30),
    commentaires TEXT, -- (MySQL : 65536 max, SQLServer : 2 milliards max)
    PRIMARY KEY(id)
);

/*

	- NOT NULL
    - UNIQUE
    - INDEX

*/

-- on a crée, détruit maintenant on modifie :

USE test;

CREATE TABLE test_alter(
	id DATE,
    prenom INT
);

ALTER TABLE test_alter MODIFY id INT PRIMARY KEY AUTO_INCREMENT;

ALTER TABLE test_alter CHANGE prenom firstname VARCHAR(20);

ALTER TABLE test_alter ADD name VARCHAR(20) AFTER id;

ALTER TABLE test_alter DROP name;

DROP DATABASE test;