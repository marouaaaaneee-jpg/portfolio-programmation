-- Inventaire par catégorie
SELECT p.nom, c.nom AS categorie, p.stock
FROM produit p JOIN categorie c ON c.id = p.categorie_id
ORDER BY c.nom, p.nom;

-- Produits sous leur seuil de réapprovisionnement
SELECT * FROM stock_a_renouveler ORDER BY stock, nom;

-- Quantités commandées par commande
SELECT c.id, c.statut, COALESCE(SUM(l.quantite), 0) AS quantite_totale
FROM commande c LEFT JOIN ligne_commande l ON l.commande_id = c.id
GROUP BY c.id, c.statut
ORDER BY c.id;
