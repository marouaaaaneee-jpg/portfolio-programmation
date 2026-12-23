import java.util.Objects;

/** Étudiant identifié par un numéro interne fictif. */
public final class Etudiant {
    private final String identifiant;
    private final String nom;

    public Etudiant(String identifiant, String nom) {
        this.identifiant = texteRequis(identifiant);
        this.nom = texteRequis(nom);
    }

    private static String texteRequis(String valeur) {
        String texte = Objects.requireNonNull(valeur).trim();
        if (texte.isEmpty()) throw new IllegalArgumentException("Champ vide");
        return texte;
    }

    public String getIdentifiant() { return identifiant; }
    public String getNom() { return nom; }

    @Override
    public String toString() { return identifiant + " — " + nom; }
}
