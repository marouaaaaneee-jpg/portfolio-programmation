public final class TestEtudiants {
    private static void verifier(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) {
        RegistreEtudiants registre = new RegistreEtudiants();
        registre.ajouter(new Etudiant("E001", "Alex Exemple"));
        verifier(registre.lister().size() == 1, "Ajout");
        verifier(registre.chercher("E001").isPresent(), "Recherche");
        try {
            registre.ajouter(new Etudiant("E001", "Sam Exemple"));
            throw new AssertionError("Doublon accepté");
        } catch (IllegalArgumentException attendu) {
            verifier(registre.lister().size() == 1, "Doublon");
        }
        verifier(registre.retirer("E001"), "Suppression");
        verifier(!registre.chercher("E001").isPresent(), "Absence");
        System.out.println("Tests du registre réussis.");
    }
}
