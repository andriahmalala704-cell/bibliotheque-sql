SELECT *
FROM livre
WHERE annee_parrution > 2000
AND id_categorie = 3
ORDER BY annne_parution ASC;

SELECT *
FROM adherent
WHERE LOWER(email) LIKE('m%');

SELECT *
FROM emprunt
WHERE date_emprunt >= '2026-10-01'
AND date_emprunt < '2026-11-01'
ORDER BY date_emprunt ASC;
