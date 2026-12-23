#include <stdio.h>
#include <string.h>

int main(void) {
    char ligne[128];
    int choix;
    double a, b, resultat;
    for (;;) {
        puts("\n=== Calculatrice ===");
        puts("1. Addition\n2. Soustraction\n3. Multiplication\n4. Division\n5. Quitter");
        printf("Votre choix : ");
        if (!fgets(ligne, sizeof ligne, stdin)) return 0;
        if (sscanf(ligne, "%d", &choix) != 1 || choix < 1 || choix > 5) {
            puts("Choix invalide.");
            continue;
        }
        if (choix == 5) break;
        printf("Premier nombre : ");
        if (!fgets(ligne, sizeof ligne, stdin)) return 0;
        if (sscanf(ligne, "%lf", &a) != 1) { puts("Nombre invalide."); continue; }
        printf("Deuxième nombre : ");
        if (!fgets(ligne, sizeof ligne, stdin)) return 0;
        if (sscanf(ligne, "%lf", &b) != 1) { puts("Nombre invalide."); continue; }
        if (choix == 1) resultat = a + b;
        else if (choix == 2) resultat = a - b;
        else if (choix == 3) resultat = a * b;
        else {
            if (b == 0) { puts("Division par zéro impossible."); continue; }
            resultat = a / b;
        }
        printf("Résultat : %.2f\n", resultat);
    }
    return 0;
}
