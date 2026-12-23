"""Illustration pédagogique d’une régression linéaire sur données fictives."""

import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
from sklearn.model_selection import train_test_split


def main():
    rng = np.random.default_rng(42)
    age = rng.integers(18, 66, 500)
    imc = rng.uniform(18, 40, 500)
    tabac = rng.binomial(1, 0.2, 500)
    variables = np.column_stack((age, imc, tabac))
    # Coûts entièrement simulés pour cet exercice.
    couts = 1200 + 110 * age + 45 * imc + 3200 * tabac + rng.normal(0, 900, 500)
    x_train, x_test, y_train, y_test = train_test_split(
        variables, couts, test_size=0.25, random_state=42
    )
    modele = LinearRegression().fit(x_train, y_train)
    predictions = modele.predict(x_test)
    print(f"MAE : {mean_absolute_error(y_test, predictions):.2f}")
    print(f"RMSE : {np.sqrt(mean_squared_error(y_test, predictions)):.2f}")
    print(f"R² : {r2_score(y_test, predictions):.3f}")
    print("Coefficients (âge, IMC, tabac) :", modele.coef_.round(2))


if __name__ == "__main__":
    main()
