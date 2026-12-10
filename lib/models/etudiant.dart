class Etudiant {

   String prenom;  // Variable publique si on avait mis late devant 
   String nom;    // Variable publique
   int matricule;  // Variable publique
   double _moyenne=0; // Variable privée grace à l'underscore (_) au début du nom de la variable
   
// on peut aussi utiliser final pour rendre la variable privée et constante, mais dans ce cas, on ne pourra pas modifier sa valeur après l'initialisation

  // Constructeur argument positionnel de la classe Etudiant
  //Etudiant(this.prenom, this.nom, this.matricule , this._moyenne);


  // constructeur avec des arguments nommés de la classe Etudiant : utilisé dans 90% des cas, car il est plus lisible et plus facile à utiliser 
  // à l'appel des arguments, on peut les passer dans n'importe quel ordre, contrairement au constructeur positionnel où l'ordre est important
  Etudiant({
    required this.prenom, // Quand on utilise des arguments nommés, on doit utiliser le mot clé "required" pour indiquer que l'argument est obligatoire
    required this.nom,
    required this.matricule,
    required double moyenne,
  }) : _moyenne = moyenne;

 // getter pour la variable privée _moyenne
 //double get moyenne => _moyenne; :c une fonction qui retourne la valeur de la variable privée _moyenne .=> correspond à return 
 //On peut aussi l'ecrire de cette manière :
  double get moyenne {
    return _moyenne;
  }

  // setter pour la variable privée _moyenne : ça sert à modifier la valeur de la variable privée _moyenne
  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
    _moyenne = x;
    }   else {
          print("La moyenne doit être comprise entre 0 et 20");
    }
}

// toString() : est une methode hérité de la classe Object utilisée pour afficher les informations d'un objet de la classe Etudiant sous forme de chaîne de caractères.
@override
  String toString() {
    return "matricule: $matricule $prenom $nom a une moyenne de $_moyenne";
  }
  //instancié un objet de la classe objet avec fromMap() : c'est une méthode qui permet de créer un objet de la classe Etudiant à partir d'un MAP.
  
   // une methode static est une methode qui appartient à la classe et non à l'objet. On peut l'appeler sans instancier un objet de la classe. On peut l'appeler avec le nom de la classe suivi du nom de la methode : Etudiant.fromMap(etudiant); 
  static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
    prenom: et['prenom'],
    nom: et['nom'],
    matricule: et['matricule'],
    moyenne: (et['moyenne'] as num).toDouble(),
  );
  }
}