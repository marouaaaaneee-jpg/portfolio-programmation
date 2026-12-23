SELECT p.nom, c.nom AS categorie, p.stock
FROM produit p JOIN categorie c ON c.id = p.categorie_id
ORDER BY c.nom, p.nom;

SELECT nom, stock FROM produit WHERE stock < 5;

SELECT c.id, SUM(l.quantite) AS quantite_totale
FROM commande c JOIN ligne_commande l ON l.commande_id = c.id
GROUP BY c.id;
