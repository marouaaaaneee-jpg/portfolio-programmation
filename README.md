# Portfolio de programmation

Sélection de projets pédagogiques adaptés pour être faciles à lire et à exécuter.

| Projet | Technologie | Fichiers |
|---|---|---|
| Calculatrice interactive | C | [calculatrice.c](calculatrice.c) |
| Gestion d’étudiants | Java | [Etudiant.java](Etudiant.java), [Principale.java](Principale.java) |
| Régression linéaire | Python / scikit-learn | [regression_assurance.py](regression_assurance.py), [requirements.txt](requirements.txt) |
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

## Régression linéaire en Python

Adaptation pédagogique d’un exercice de prédiction des coûts d’assurance. Le script génère des données fictives, sépare les ensembles d’entraînement et de test, puis affiche les erreurs MAE et RMSE ainsi que le score R². Il ne convient pas à des décisions réelles d’assurance.

```sh
python -m pip install -r requirements.txt
python regression_assurance.py
```
