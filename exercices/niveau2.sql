SELECT e.code_barre,l.titre,c.libelle
FROM exemplaire e
JOIN livre l ON e.id_livre = l.id_livre
JOIN categorie c ON l.id_livre = c.id_categorie
WHERE e.etat = 'mauvais';

SELECT l.titre, c.libelle
FROM auteur a
JOIN ecrire e ON a.id_auteur = e.id_auteur
JOIN livre l ON e.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Camus'
AND a.prenom = 'Albert';

SELECT em.date_emprunt, l.titre, em.date_retour
FROM adherent a
JOIN emprunt em ON a.id_adherent = em.id_adherent
JOIN exemplaire ex ON em.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
WHERE a.nom = 'Rasoanaivo'
AND a.prenom = 'Lova'
ORDER BY date_emprunt DESC;

SELECT f.nom, f.prenom
FROM adherent a
JOIN adherent f ON a.id_adherent = f.id_parrain
WHERE a.nom = 'Rakotomalala'
AND a.prenom = 'Andrianina';

SELECT l.id_livre,l FROM livre l
WHERE NOT EXISTS (SELECT 1
FROM exemplaire ex
JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
WHERE ex.id_livre = l.id_livre
);