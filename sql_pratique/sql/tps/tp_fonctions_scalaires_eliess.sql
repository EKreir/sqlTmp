-- Scalaire
-- Partie 1 :
-- 1. Afficher une phrase donnant le prix de l'espèce, pour chaque espèce

SELECT CONCAT('Un(e) ', nom_courant, ' coûte ', prix, ' euros.') AS phrase_prix
FROM espece;

/*

 Référence SQL.sh : La fonction CONCAT() permet de concaténer
 les valeurs de plusieurs colonnes pour ne former qu'une seule chaîne de caractère
 Combine du texte fixe avec des colonnes
Résultat : "Un(e) chat coûte 150 euros."
 
*/

-- 2. Afficher les chats dont la deuxième lettre du nom est un "a"

SELECT *
FROM animal
WHERE espece_id = 2
AND SUBSTRING(nom, 2, 1) = 'a';
-- ou avec LIKE :
-- AND nom LIKE '_a%';

/*

 Référence SQL.sh : SUBSTRING() permet d'extraire une sous-chaîne d'une chaîne
 Position 2 = deuxième lettre
Longueur 1 = un seul caractère
Alternative avec LIKE : nom LIKE '_a%' (le _ représente 1 caractère)

*/

-- Partie 2 :
-- 1. Sélectionner tous les animaux nés en juin.

SELECT *
FROM animal
WHERE MONTH(date_naissance) = 6;

/*

 MONTH() permet d'extraire le numéro du mois à partir d'une date

*/

-- 5. Sélectionner tous les animaux nés en avril, mais pas un 24 avril, triés par heure de naissance décroissante (heure dans le sens commun du terme, donc heures, minutes, secondes) et afficher leur date de naissance au même format que dans l'exemple
-- Format : 8 janvier, à 6h30PM, en l'an 2010 après J.-C.

SELECT 
    nom,
    DATE_FORMAT(date_naissance, '%e %M, à %l:%i%p, en l\'an %Y après J.-C.') AS date_formatee
FROM animal
WHERE MONTH(date_naissance) = 4
AND DAY(date_naissance) != 24
ORDER BY TIME(date_naissance) DESC;

/*

Référence SQL.sh : DATE_FORMAT() permet de formater une date dans un autre format
Codes de format principaux :
%e = jour sans zéro (1, 2, ..., 31)
%M = mois en lettres (January, February...)
%l = heure 12h (1-12)
%i = minutes (00-59)
%p = AM/PM
%Y = année 4 chiffres
Résultat : "8 janvier, à 6:30PM, en l'an 2010 après J.-C."

*/

-- Partie 3 :
-- 1. Moka était censé naître le 27 février 2008. Calculer le nombre de jours de retard de sa naissance.

SELECT 
    nom,
    date_naissance,
    DATEDIFF(date_naissance, '2008-02-27') AS jours_retard
FROM animal
WHERE nom = 'Moka';

/*

 Référence SQL.sh :
 La fonction DATEDIFF() permet de déterminer l'intervalle entre 2 dates spécifiées
 Retourne la différence EN JOURS
Si date1 > date2 -> résultat positif
Si date1 < date2 -> résultat négatif
Si Moka est né le 2008-03-05, résultat = 7 jours de retard

*/

-- 4. Après douze semaines, un chaton est sevré (sauf exception, bien sûr). Afficher la date à partir de laquelle les chats (espece_id = 2) de l'élevage peuvent être adoptés (qu'il s'agisse d'une date dans le passé ou dans le futur).

SELECT 
    nom,
    date_naissance,
    DATE_ADD(date_naissance, INTERVAL 12 WEEK) AS date_adoption
FROM animal
WHERE espece_id = 2
ORDER BY date_adoption ASC;

/*

Référence SQL.sh : DATE_ADD() permet d'ajouter une valeur au format TIME à une date

Ajoute 12 semaines à la date de naissance
Unités possibles : WEEK, DAY, MONTH, YEAR, HOUR...


TIME() permet d'extraire l'heure/minutes/secondes au format HH:MM:SS à partir d'une date

Trie uniquement sur la partie heure (ignore la date)

*/

-- Bonus :
-- Rouquine, Zira, Bouli et Balou (id 13, 18, 20 et 22 respectivement) font partie de la même portée. 
-- Calculer combien de temps, en minutes, s'est écoulé entre le premier né et le dernier
-- né de la portée.

SELECT 
MIN(date_naissance) as debut, 
MAX(date_naissance) as fin, 
MAX(MINUTE(date_naissance)) - MIN(MINUTE(date_naissance)) 
FROM (SELECT * FROM animal WHERE id in (13, 18, 20 , 22)) as portee;
