import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/** Registre en mémoire, ordonné par ajout. */
public final class RegistreEtudiants {
    private final Map<String, Etudiant> etudiants = new LinkedHashMap<>();

    public void ajouter(Etudiant etudiant) {
        if (etudiants.putIfAbsent(etudiant.getIdentifiant(), etudiant) != null) {
            throw new IllegalArgumentException("Identifiant déjà présent");
        }
    }

    public Optional<Etudiant> chercher(String identifiant) {
        return Optional.ofNullable(etudiants.get(identifiant));
    }

    public boolean retirer(String identifiant) {
        return etudiants.remove(identifiant) != null;
    }

    public List<Etudiant> lister() {
        return new ArrayList<>(etudiants.values());
    }
}
