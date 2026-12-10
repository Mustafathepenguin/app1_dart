//Elle va herité de la classe Personne
import 'personne.dart';

class Enseignant extends Personne {
  final String matiere;

  Enseignant({
    required super.nom,
    required super.prenom,
    required super.matricule,
    required this.matiere,
  });

  @override
  String getNom() {
    return this.nom;
  }

  @override
  String getPrenom() {
    return this.prenom;
  }
}
