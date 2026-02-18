USE assoc;

SELECT * FROM activite;
SELECT *FROM adherent;
SELECT *FROM animateur;
SELECT *FROM atelier;
SELECT *FROM inscription;


-- ATELIER 1
-- Question 1 : Liste des ateliers science
-- Intitulé, Genre, Nom animateur, Prénom animateur

SELECT 
    a.INTITULE,
    a.GENRE,
    an.NOM,
    an.PRENOM
FROM atelier a
JOIN animateur an ON a.NO_ANIM = an.NO_ANIM
WHERE a.GENRE = 'SCIENCES';

-- Question 2 inscription pour la ville de Nantes
-- Intitulé, Jour, Nom adhérent, Prénom adhérent, Date inscription

SELECT 
    at.INTITULE,
    i.JOUR,
    ad.NOM,
    ad.PRENOM,
    i.DATE_INSCRIPTION
FROM inscription i
JOIN adherent ad ON i.NO_ADHER = ad.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
WHERE ad.VILLE = 'NANTES';

-- Question 3 : Moyenne des notes par atelier
-- Intitulé, Note moyenne

SELECT 
    at.INTITULE,
    AVG(i.NOTE) AS note_moyenne
FROM inscription i
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
GROUP BY at.INTITULE;

-- Question 4 : Nombre des inscriptions par ville et par atelier
-- ville, genre, Inscrits

SELECT 
    ad.VILLE,
    at.GENRE,
    COUNT(*) AS inscrits
FROM inscription i
JOIN adherent ad ON i.NO_ADHER = ad.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
GROUP BY ad.VILLE, at.GENRE;

-- Question 5 : La liste des animateurs sans ateliers
-- Nom, Prénom, Téléphone

SELECT 
    an.NOM,
    an.PRENOM,
    an.TEL
FROM animateur an
LEFT JOIN atelier at ON an.NO_ANIM = at.NO_ANIM
WHERE at.NO_ATEL IS NULL;

-- Question 6 : liste des adhérents inscrits en science et en TNIC
-- Nom, Prénom, Ville

SELECT DISTINCT ad.NOM, ad.PRENOM, ad.VILLE
FROM adherent ad
JOIN inscription i ON ad.NO_ADHER = i.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
WHERE at.GENRE IN ('SCIENCES', 'TNIC')
GROUP BY ad.NO_ADHER
HAVING COUNT(DISTINCT at.GENRE) = 2;

-- Question 7 : la liste des adhérents poterie, peinture ou les deux
-- Nom, Prénom, Intitulé

SELECT 
    ad.NOM,
    ad.PRENOM,
    at.INTITULE
FROM inscription i
JOIN adherent ad ON i.NO_ADHER = ad.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
WHERE at.INTITULE IN ('POTERIE', 'PEINTURE');

-- Question 8 : La liste des ateliers de plus de deux inscrits
-- No_atel, Intitule, Genre

SELECT 
    at.NO_ATEL,
    at.INTITULE,
    at.GENRE
FROM inscription i
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
GROUP BY at.NO_ATEL, at.INTITULE, at.GENRE
HAVING COUNT(*) > 2;

-- Question 9 : la liste des ateliers dont l'age moyen est supérieur à 32 ans
-- No_atel, Intitule, Age moyen

SELECT 
    at.NO_ATEL,
    at.INTITULE,
    AVG(TIMESTAMPDIFF(YEAR, ad.DATE_NAISSANCE, NOW())) AS age_moyen
FROM inscription i
JOIN adherent ad ON i.NO_ADHER = ad.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
GROUP BY at.NO_ATEL, at.INTITULE
HAVING age_moyen > 32;

-- ATELIER 2
-- Question 1 : Le plus jeune des adhérents en SPORT
-- No_adher, Nom, Prénom, Date_Naissance

SELECT ad.NO_ADHER, ad.NOM, ad.PRENOM, ad.DATE_NAISSANCE
FROM adherent ad
JOIN inscription i ON ad.NO_ADHER = i.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
WHERE at.GENRE = 'SPORT'
ORDER BY ad.DATE_NAISSANCE DESC
LIMIT 1;

-- Question 2 : Liste des personnes dans la meme ville que M. Germain
-- Nom, Prénom, Ville

SELECT NOM, PRENOM, VILLE
FROM adherent
WHERE VILLE = (
    SELECT VILLE
    FROM adherent
    WHERE NOM = 'GERMAIN'
    LIMIT 1
);

-- Question 3 : Liste des adhérents qui ont le même animateur : M. POIRIER
-- No_adher, Nom, Prénom

SELECT DISTINCT ad.NO_ADHER, ad.NOM, ad.PRENOM
FROM adherent ad
JOIN inscription i ON ad.NO_ADHER = i.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
JOIN animateur an ON at.NO_ANIM = an.NO_ANIM
WHERE an.NOM = 'POIRIER';

-- Question 4 : La liste des adhérents les plus agées de chaque ville 
-- Nom, Prénom, Ville, Date_naissance

SELECT ad.NOM, ad.PRENOM, ad.VILLE, ad.DATE_NAISSANCE
FROM adherent ad
JOIN (
    SELECT VILLE, MIN(DATE_NAISSANCE) AS date_min
    FROM adherent
    GROUP BY VILLE
) AS sub ON ad.VILLE = sub.VILLE AND ad.DATE_NAISSANCE = sub.date_min;

-- Question 5 : La liste de la meilleur note pour chaque atelier
-- No_adher, Nom, Prénom, Note intitule

SELECT 
    ad.NO_ADHER,
    ad.NOM,
    ad.PRENOM,
    i.NOTE,
    at.INTITULE
FROM inscription i
JOIN adherent ad ON i.NO_ADHER = ad.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
WHERE (i.NO_ATEL, i.NOTE) IN (
    SELECT NO_ATEL, MAX(NOTE)
    FROM inscription
    GROUP BY NO_ATEL
)
ORDER BY at.INTITULE;

-- Question 6 : Pourcentage des adhérents de chaque ville
-- Ville, %adhérent/ville

SELECT VILLE, ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM adherent), 2) AS pourcentage
FROM adherent
GROUP BY VILLE;

-- Question 8 : sélectionner l'animateur qui a la meilleur moyenne
-- No_anim, Nom, Prénom, Note moyenne

SELECT 
    an.NO_ANIM,
    an.NOM,
    an.PRENOM,
    AVG(i.NOTE) AS note_moyenne
FROM animateur an
JOIN atelier at ON an.NO_ANIM = at.NO_ANIM
JOIN inscription i ON at.NO_ATEL = i.NO_ATEL
GROUP BY an.NO_ANIM, an.NOM, an.PRENOM
ORDER BY note_moyenne DESC
LIMIT 1;

-- pour finir :
-- Question 7 : Facture pour l'adhérent n°6
-- No_adher, nom, prenom, rue, cp, ville, intitule, jour, duree, Vente_heure, montant total

SELECT 
    ad.NO_ADHER,
    ad.NOM,
    ad.PRENOM,
    ad.RUE,
    ad.CP,
    ad.VILLE,
    at.INTITULE,
    i.JOUR,
    ac.DUREE,
    at.VENTE_HEURE,
    (ac.DUREE * at.VENTE_HEURE) AS montant_total
FROM adherent ad
JOIN inscription i ON ad.NO_ADHER = i.NO_ADHER
JOIN atelier at ON i.NO_ATEL = at.NO_ATEL
JOIN activite ac ON at.NO_ATEL = ac.NO_ATEL AND i.JOUR = ac.JOUR
WHERE ad.NO_ADHER = 6;
