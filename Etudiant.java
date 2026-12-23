public class Etudiant {
    private final String nom;
    private final int age;

    public Etudiant(String nom, int age) {
        this.nom = nom;
        this.age = age;
    }

    public void afficher() {
        System.out.printf("Nom : %s, âge : %d%n", nom, age);
    }
}
