SELECT a.id_adherent, a.nom, a.prenom, COUNT(*) AS nb_emprunts_en_cours
FROM Adherent a
JOIN Emprunt e ON a.id_adherent = e.id_adherent
WHERE e.date_retour IS NULL
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(*) > 1;

SELECT c.libelle AS categorie, COUNT(DISTINCT l.id_livre) AS nb_livres,COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires, COUNT(em.id_emprunt) AS nb_emprunts
FROM Categorie c
LEFT JOIN Livre l ON c.id_categorie = l.id_categorie
LEFT JOIN Exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN Emprunt em ON ex.id_exemplaire = em.id_exemplaire
GROUP BY c.id_categorie, c.libelle;

