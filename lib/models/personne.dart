//class abstraite personne
abstract class Personne {
  final String nom;
  final String prenom;
  final String matricule;

  Personne({required this.nom, required this.prenom, required this.matricule});

  String getPrenom();
  String getNom();
  String getMatricule(){
    return this.matricule;
  }
}
