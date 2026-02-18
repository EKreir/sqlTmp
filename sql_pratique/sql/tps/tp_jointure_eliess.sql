USE elevage;

SELECT * FROM espece
WHERE espece.nom_courant = 'perroquet amazone';

-- exo 1 : liste des races de chiens qui sont des bergers

SELECT r.nom
FROM race AS r
JOIN espece AS e ON r.espece_id = e.id
WHERE e.nom_courant = 'chien'
AND r.nom LIKE '%berger%';

-- exo 2 : liste des animaux qui n'ont pas de description sur leur pelage

SELECT a.nom, a.date_naissance, r.nom AS race
FROM animal AS a
LEFT JOIN race AS r ON a.race_id = r.id
WHERE r.description IS NULL;

-- exo 3 : liste des chats et perroquets amazones avec sexe, espèce (latin) et race s'il y a

SELECT 
    a.nom,
    a.sexe,
    e.nom_latin AS espece,
    r.nom AS race
FROM animal AS a
JOIN espece AS e ON a.espece_id = e.id
LEFT JOIN race AS r ON a.race_id = r.id
WHERE e.nom_courant IN ('chat', 'perroquet amazone')
ORDER BY e.nom_courant, r.nom ASC;



-- exo 4 : liste des chiennes avec leurs races et âge de procréer (nées avant juillet (07) 2010)

SELECT a.nom, a.date_naissance, r.nom AS race
FROM animal AS a
JOIN race AS r ON a.race_id = r.id
JOIN espece AS e ON a.espece_id = e.id
WHERE e.nom_courant = 'chien'
AND a.sexe = 'F'
AND a.date_naissance < '2010-07-01'
ORDER BY a.date_naissance ASC;

-- TP JOINTURES :
USE elevage;

-- 1) Vous devez obtenir la liste des races de chiens
-- qui sont des chiens de berger. (afficher nom des race)
-- Quelles tables ? Quelles jointures ? Quels filtres ?

-- 2) Vous devez obtenir la liste des animaux
-- (leur nom, date de naissance et race) 
-- pour lesquels nous n'avons aucune information sur leur pelage.

-- 3) Vous devez obtenir la liste des chats et des perroquets amazones,
-- avec leur sexe, leur espèce (nom latin) et leur race s'ils en ont une.
-- Regroupez les chats ensemble, les perroquets ensemble et,
-- au sein de l'espèce, regroupez les races.

-- 4) Vous devez obtenir la liste des chiennes dont on connaît la race,
-- et qui sont en âge de procréer (c'est-à-dire nées avant juillet 2010).
-- Affichez leurs nom, date de naissance et race.

-- Pour les énervés de la jointure :
-- 1) Vous devez obtenir la liste des chats dont on connaît les parents,
-- ainsi que le nom de ces parents.

SELECT
    chat.nom        AS nom_chat,
    pere.nom        AS nom_pere,
    mere.nom        AS nom_mere
FROM animal AS chat
JOIN animal AS pere ON chat.pere_id = pere.id
JOIN animal AS mere ON chat.mere_id = mere.id
JOIN espece AS e    ON chat.espece_id = e.id
WHERE e.nom_courant = 'chat';

/*

Contraintes :

espèce = chat
père ET mère connus
afficher le nom du chat + nom du père + nom de la mère

Logique

auto-jointures sur animal
JOIN (pas LEFT JOIN) -> parents obligatoires
alias clairs : chat, pere, mere


JOIN = exclusion immédiate des chats sans parents
pas de sous-requête inutile
index exploitables sur pere_id, mere_id, espece_id

*/


-- 2) Vous devez maintenant obtenir la liste des enfants de Bouli
-- (nom, sexe et date de naissance).

SELECT
    enfant.nom,
    enfant.sexe,
    enfant.date_naissance
FROM animal AS enfant
JOIN animal AS parent ON parent.nom = 'Bouli'
WHERE enfant.pere_id = parent.id
   OR enfant.mere_id = parent.id
ORDER BY enfant.date_naissance ASC;

/*

Ici, Bouli est un parent.
On ne suppose pas son sexe -> il peut être père ou mère.

Logique

une jointure pour identifier Bouli
condition OR sur pere_id / mere_id
une seule lecture de animal

pas de sous-requête corrélée
alias sémantiques (enfant, parent)
fonctionne quel que soit le sexe de Bouli

*/

-- Pour la suivante, bon courage :)
-- 3) Vous devez obtenir la liste des animaux
-- dont on connaît le père, la mère, la race,
-- la race du père, la race de la mère.
-- Affichez le nom et la race de l'animal et de ses parents,
-- ainsi que l'espèce de l'animal (pas des parents).

SELECT
    a.nom        AS nom_animal,
    r_a.nom      AS race_animal,
    e.nom_latin  AS espece_animal,

    p.nom        AS nom_pere,
    r_p.nom      AS race_pere,

    m.nom        AS nom_mere,
    r_m.nom      AS race_mere
FROM animal AS a

JOIN animal AS p ON a.pere_id = p.id
JOIN animal AS m ON a.mere_id = m.id

JOIN race AS r_a ON a.race_id = r_a.id
JOIN race AS r_p ON p.race_id = r_p.id
JOIN race AS r_m ON m.race_id = r_m.id

JOIN espece AS e ON a.espece_id = e.id;

/*

Animaux dont on connaît :

le père
la mère
la race
la race du père
la race de la mère

afficher :

nom + race de l’animal
nom + race du père
nom + race de la mère
espèce de l’animal uniquement

Logique globale

animal principal -> a
père -> p
mère -> m
races distinctes -> r_a, r_p, r_m
tous les éléments sont obligatoires -> JOIN partout

aucune ambiguïté d’alias
aucune colonne superflue
aucun LEFT JOIN inutile
lisible même pour quelqu’un qui découvre le schéma
parfaitement index-friendly

*/
