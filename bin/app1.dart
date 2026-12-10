import 'package:app1/models/etudiant.dart';
import 'package:app1/models/services/api_services.dart';
import 'package:app1/models/enseignant.dart';
Future<void> main() async {
  //Etudiant e = new Etudiant("Ali", "TOURE", "123456", 15.5);
  // en utilisant les arguments nommés :
  Etudiant e = Etudiant(
    moyenne: 17.5,
    prenom: "Ali",
    matricule: 300,
    nom: "TOURE",
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print('-' * 100); // pour afficher une ligne de 100 tirets

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const anne = 2026; // constante de type int

  print("l'année est : $anne");

  print('-' * 10);
  e.moyenne = 18.4; // on modifie la valeur de la variable privée _moyenne grace au setter
  print(
    e.moyenne,
  ); // on affiche la valeur de la variable privée _moyenne grace au getter

  print(e.toString());

  print('-' * 100);
  print(e); // notre instance qui s'appelle e est affichée grace à la methode toString() qui est appelée automatiquement quand on affiche un objet de la classe Etudiant

  // On crée un MAP qui est un objet de type Map<String, dynamic> qui contient les clés et les valeurs de l'objet e de la classe Etudiant.
  Map<String, dynamic> etudiant = {
    "prenom": "Ayouba",
    "nom": "TOURE",
    "matricule": 5500,
    "moyenne": 16.5,
  };

  print('-' * 100);
  print('Affichage du MAP etudiant :');

  print(etudiant['prenom']);
  print(etudiant['nom']);
  print(etudiant['matricule']);
  print(etudiant['moyenne']);

  //creation d'un nouvel objet de la classe Etudiant à partir du MAP etudiant grace au constructeur avec des arguments nommés
  Etudiant e2 = Etudiant(
    prenom: etudiant['prenom'],
    nom: etudiant['nom'],
    matricule: etudiant['matricule'],
    moyenne: etudiant['moyenne'],
  );

  print('-' * 100);
  print('Affichage de l\'objet e2 :');
  print(e2);

  print('-' * 100);
  print('Affichage de l\'objet e3 par la methode fromMap :');
  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 19.5; // on modifie la valeur de la variable privée _moyenne grace au setter"

  print(e3.toString());
  //je vqis creer une liste d'etudiants
  List<Map<String, dynamic>> etudiants = [
    {"prenom": "Salif", "nom": "Ly", "matricule": 500, "moyenne": 13.5},
    {
      "prenom": "Jean Pierre",
      "nom": "Diouf",
      "matricule": 300,
      "moyenne": 15.0,
    },
    {"prenom": "Moussa", "nom": "Diop", "matricule": 400, "moyenne": 18.5},
  ];

  print('|' * 60);

  print('Utilisation de foreach pour afficher la liste des etudiants :');
  etudiants.forEach((e) {
    print(Etudiant.fromMap(e).toString());
  });

  print('|' * 60);
  print("Utilisation de for in  pour afficher la liste des etudiants :");
  var resultat; 
  for (var e in etudiants) { 
    print(Etudiant.fromMap(e).toString());
  }

  final result = await ApiServices.getData("https://jsonplaceholder.typicode.com/users");
  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);
  for (var e in value) {
    print('${e["name"]} ${e["username"]} ${e["email"]}');
  }

  Enseignant ens = Enseignant(
    nom: "Sylla",
    prenom: "Moussa",
    matricule: "126",
    matiere: "Maths",
  );

  print('|' * 60);
  print('Affichage de l\'objet enseignant :');
  print("$ens.nom $ens.prenom $ens.matricule $ens.matiere");
}
