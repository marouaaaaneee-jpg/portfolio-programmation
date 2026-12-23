PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;
CREATE TABLE categorie (
    id INTEGER PRIMARY KEY,
    nom TEXT NOT NULL UNIQUE CHECK (length(trim(nom)) > 0)
);
CREATE TABLE fournisseur (
    id INTEGER PRIMARY KEY,
    nom TEXT NOT NULL UNIQUE CHECK (length(trim(nom)) > 0)
);
CREATE TABLE produit (
    id INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    categorie_id INTEGER NOT NULL REFERENCES categorie(id),
    fournisseur_id INTEGER NOT NULL REFERENCES fournisseur(id),
    stock INTEGER NOT NULL CHECK (stock >= 0),
    seuil INTEGER NOT NULL DEFAULT 5 CHECK (seuil >= 0)
);
CREATE TABLE commande (
    id INTEGER PRIMARY KEY,
    date_commande TEXT NOT NULL,
    statut TEXT NOT NULL CHECK (statut IN ('brouillon', 'validee', 'livree'))
);
CREATE TABLE ligne_commande (
    commande_id INTEGER NOT NULL REFERENCES commande(id),
    produit_id INTEGER NOT NULL REFERENCES produit(id),
    quantite INTEGER NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (commande_id, produit_id)
);
CREATE INDEX idx_produit_categorie ON produit(categorie_id);
CREATE INDEX idx_ligne_produit ON ligne_commande(produit_id);
CREATE VIEW stock_a_renouveler AS
    SELECT p.id, p.nom, c.nom AS categorie, p.stock, p.seuil
    FROM produit p JOIN categorie c ON c.id = p.categorie_id
    WHERE p.stock < p.seuil;
INSERT INTO categorie VALUES (1, 'Hygiène'), (2, 'Matériel');
INSERT INTO fournisseur VALUES (1, 'Fournisseur fictif');
INSERT INTO produit VALUES
    (1, 'Savon exemple', 1, 1, 12, 5),
    (2, 'Thermomètre exemple', 2, 1, 4, 5);
INSERT INTO commande VALUES (1, '2026-01-10', 'validee');
INSERT INTO ligne_commande VALUES (1, 2, 3);
COMMIT;
