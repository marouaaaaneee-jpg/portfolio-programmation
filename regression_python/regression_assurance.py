"""Régression linéaire reproductible sur un jeu entièrement simulé."""
import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
from sklearn.model_selection import train_test_split


def generer_donnees(n=500, seed=42):
    if n < 4:
        raise ValueError("Au moins quatre observations sont nécessaires")
    rng = np.random.default_rng(seed)
    age = rng.integers(18, 66, n)
    imc = rng.uniform(18, 40, n)
    tabac = rng.binomial(1, 0.2, n)
    variables = np.column_stack((age, imc, tabac))
    couts = 1200 + 110 * age + 45 * imc + 3200 * tabac + rng.normal(0, 900, n)
    return variables, couts


def evaluer(y, predictions):
    return {
        "MAE": float(mean_absolute_error(y, predictions)),
        "RMSE": float(np.sqrt(mean_squared_error(y, predictions))),
        "R²": float(r2_score(y, predictions)),
    }


def entrainer():
    variables, couts = generer_donnees()
    x_train, x_test, y_train, y_test = train_test_split(
        variables, couts, test_size=0.25, random_state=42
    )
    modele = LinearRegression().fit(x_train, y_train)
    return modele, evaluer(y_test, modele.predict(x_test))


if __name__ == "__main__":
    _, mesures = entrainer()
    for nom, valeur in mesures.items():
        print(f"{nom} : {valeur:.3f}")
