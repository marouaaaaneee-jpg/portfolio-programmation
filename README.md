# Portfolio de programmation et de données

Quatre projets pédagogiques adaptés et documentés pour illustrer la programmation, la modélisation relationnelle et l’analyse de données.

| Projet | Technologies | Fonctionnalités |
|---|---|---|
| Calculatrice en ligne de commande | C11 | Opérations, validation des arguments et gestion des erreurs |
| Registre d’étudiants | Java | Ajout, recherche, liste et retrait en mémoire, avec tests |
| Inventaire de pharmacie | SQL · SQLite | Modèle relationnel, contraintes, vue de réapprovisionnement et rapports |
| Régression linéaire | Python · scikit-learn | Données simulées, entraînement reproductible et métriques |

## Calculatrice en C

Compiler avec un compilateur C11 et transmettre l’opérateur et les deux nombres. Les opérateurs spéciaux doivent être placés entre guillemets dans le terminal.

```sh
cc -std=c11 -Wall -Wextra calculatrice.c -o calculatrice
./calculatrice "+" 12 3
./calculatrice "/" 12 3
```

Le programme renvoie un code non nul pour un argument invalide ou une division par zéro.

## Registre d’étudiants en Java

Le registre conserve des identifiants uniques en mémoire. Les noms des exemples sont fictifs. Aucune persistance n’est prévue.

```sh
javac -encoding UTF-8 -d out Etudiant.java RegistreEtudiants.java Principale.java TestEtudiants.java
java -cp out Principale
java -cp out TestEtudiants
```

## Inventaire SQL

Le schéma relie catégories, fournisseurs, produits et commandes. La vue `stock_a_renouveler` liste les produits sous leur seuil. Les données fournies sont fictives.

```sh
sqlite3 pharmacie.db < schema.sql
sqlite3 pharmacie.db < queries.sql
```

## Régression linéaire en Python

Le script génère des observations fictives avec une graine fixe, sépare les ensembles d’entraînement et de test, puis calcule MAE, RMSE et R². Le modèle sert à illustrer la méthode et ne convient pas à une décision d’assurance réelle.

```sh
python -m pip install -r requirements.txt
python regression_assurance.py
python -m unittest -v test_projets
```

Les tests Python couvrent la reproductibilité, les métriques et les contraintes SQL.
