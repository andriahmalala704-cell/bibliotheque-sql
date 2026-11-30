SELECT a.nom,a.prenom,COUNT(e.id_livre) AS nombre_livres
FROM auteur a
JOIN ecrire e ON a.id_auteur = e.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(e.id_livre) >= 2
ORDER BY nombre_livres DESC;

SELECT l.titre,COUNT(em.id_emprunt) AS nombre_emprunts
FROM livre l
JOIN exemplaire ex ON l.id_livre = ex.id_livre
JOIN emprunt em
ON ex.id_exemplaire = em.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nombre_emprunts DESC LIMIT 5;

SELECT a.nom,a.prenom,COUNT(em.id_emprunt) AS nombre_retards
FROM adherent a
LEFT JOIN emprunt em
ON a.id_adherent = em.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY nombre_retards DESC;

SELECT p.nom,p.prenom,COUNT(f.id_adherent) AS nombre_filleuls
FROM adherent p
JOIN adherent f ON p.id_adherent = f.id_parrain
GROUP BY p.id_adherent, p.nom, p.prenom
ORDER BY nombre_filleuls DESC;

