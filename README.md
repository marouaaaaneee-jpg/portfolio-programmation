# Portfolio de programmation

Sélection de projets pédagogiques adaptés pour être faciles à lire et à exécuter.

| Projet | Technologie | Fichiers |
|---|---|---|
| Calculatrice interactive | C | [calculatrice.c](calculatrice.c) |
| Gestion d’étudiants | Java | [Etudiant.java](Etudiant.java), [Principale.java](Principale.java) |
| Inventaire de pharmacie | SQL / SQLite | [schema.sql](schema.sql), [queries.sql](queries.sql) |

## Calculatrice en C

Menu pour les quatre opérations arithmétiques, avec gestion de la division par zéro.

```sh
cc -std=c11 -Wall -Wextra calculatrice.c -o calculatrice
./calculatrice
```

## Gestion d’étudiants en Java

Exemple de classes et de constructeurs avec des données fictives.

```sh
javac -d out Etudiant.java Principale.java
java -cp out Principale
```

## Inventaire SQL

Modèle simplifié des catégories, fournisseurs, produits et commandes. Toutes les données d’exemple sont fictives.

```sh
sqlite3 pharmacie.db < schema.sql
sqlite3 pharmacie.db < queries.sql
```
