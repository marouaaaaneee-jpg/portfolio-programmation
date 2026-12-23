"""Tests reproductibles des projets SQL et Python avec unittest."""
import sqlite3
import unittest
from pathlib import Path

from regression_python.regression_assurance import entrainer, generer_donnees

RACINE = Path(__file__).resolve().parents[1] / "inventaire-sql"


class TestInventaire(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.db.executescript((RACINE / "schema.sql").read_text(encoding="utf-8"))

    def tearDown(self):
        self.db.close()

    def test_seuil(self):
        lignes = self.db.execute("SELECT id FROM stock_a_renouveler").fetchall()
        self.assertEqual(lignes, [(2,)])

    def test_stock_negatif_refuse(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("UPDATE produit SET stock = -1 WHERE id = 1")

    def test_reference_invalide_refusee(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("INSERT INTO ligne_commande VALUES (1, 999, 1)")


class TestRegression(unittest.TestCase):
    def test_donnees_reproductibles(self):
        x, y = generer_donnees()
        x2, y2 = generer_donnees()
        self.assertEqual(x.shape, (500, 3))
        self.assertTrue((x == x2).all() and (y == y2).all())

    def test_evaluation(self):
        _, mesures = entrainer()
        self.assertEqual(set(mesures), {"MAE", "RMSE", "R²"})
        self.assertGreater(mesures["R²"], 0)


if __name__ == "__main__":
    unittest.main()
