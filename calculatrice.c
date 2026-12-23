#include <errno.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Calculatrice en ligne de commande : calculatrice + 12 3 */
static int lire_nombre(const char *texte, double *valeur) {
    char *fin;
    errno = 0;
    *valeur = strtod(texte, &fin);
    return fin != texte && *fin == '\0' && errno != ERANGE && isfinite(*valeur);
}

int main(int argc, char **argv) {
    double a, b, resultat;
    if (argc != 4 || strlen(argv[1]) != 1 ||
        !lire_nombre(argv[2], &a) || !lire_nombre(argv[3], &b)) {
        fprintf(stderr, "Usage : %s {+|-|*|/} nombre nombre\n", argv[0]);
        return 2;
    }
    switch (argv[1][0]) {
        case '+': resultat = a + b; break;
        case '-': resultat = a - b; break;
        case '*': resultat = a * b; break;
        case '/':
            if (b == 0) { fputs("Division par zéro impossible.\n", stderr); return 1; }
            resultat = a / b;
            break;
        default: fputs("Opérateur inconnu.\n", stderr); return 2;
    }
    if (!isfinite(resultat)) { fputs("Résultat hors plage.\n", stderr); return 1; }
    printf("%.12g\n", resultat);
    return 0;
}
