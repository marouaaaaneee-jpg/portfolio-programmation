public final class Principale {
    public static void main(String[] args) {
        RegistreEtudiants registre = new RegistreEtudiants();
        registre.ajouter(new Etudiant("E001", "Alex Exemple"));
        registre.ajouter(new Etudiant("E002", "Sam Exemple"));
        registre.lister().forEach(System.out::println);
        System.out.println("Recherche E001 : " +
            registre.chercher("E001").map(Etudiant::getNom).orElse("absent"));
    }
}
