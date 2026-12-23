PRAGMA foreign_keys = ON;
CREATE TABLE categorie (id INTEGER PRIMARY KEY, nom TEXT NOT NULL);
CREATE TABLE fournisseur (id INTEGER PRIMARY KEY, nom TEXT NOT NULL);
CREATE TABLE produit (
    id INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    categorie_id INTEGER NOT NULL REFERENCES categorie(id),
    fournisseur_id INTEGER NOT NULL REFERENCES fournisseur(id),
    stock INTEGER NOT NULL CHECK (stock >= 0)
);
CREATE TABLE commande (id INTEGER PRIMARY KEY, date_commande TEXT NOT NULL);
CREATE TABLE ligne_commande (
    commande_id INTEGER NOT NULL REFERENCES commande(id),
    produit_id INTEGER NOT NULL REFERENCES produit(id),
    quantite INTEGER NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (commande_id, produit_id)
);
INSERT INTO categorie VALUES (1, 'Hygiène'), (2, 'Matériel');
INSERT INTO fournisseur VALUES (1, 'Fournisseur fictif');
INSERT INTO produit VALUES (1, 'Savon exemple', 1, 1, 12), (2, 'Thermomètre exemple', 2, 1, 4);
INSERT INTO commande VALUES (1, '2026-01-10');
INSERT INTO ligne_commande VALUES (1, 2, 3);
