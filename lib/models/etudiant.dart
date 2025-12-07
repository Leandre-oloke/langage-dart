class Etudiant {
  //late String prenom; //le late permet de dire que la variable sera initialisee obligatoirement avant son utilisation
  //late String nom;
  //late int matricule;
  //late double _moyenne; //Attribut privee en mettant le underscore _

//90% des wegts qui sont dans flutter ont des attributs avec le mot clé final 
// car ils ne changent pas apres l'initialisation
  //final String prenom; // 
  //final String nom;
  //final int matricule;
  //double _moyenne = 0;

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note = 0;

  //Constructeur avec des arguments positionnel
  // Etudiant(this.prenom, this.nom,this.matricule,this._moyenne); : exemple de constructeur avec argument positionnel 

   
  //Constructeur avec argument nommee, on met {} dans le constructeur
  // On utilise le mot clée required pour dire que l'argument est obligatoire
  //les arguments nommee sont plus utilises que les arguments positionnels
  Etudiant({
    required this.prenom, 
    required this.nom,
    required this.matricule,
    required this.note,
  });

  //double get moyenne => _moyenne; /equivalente a celle en bas

  double get moyenne {
    return _moyenne;
  }

  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("La moyenne doit etre entre 0 et 20");
    }
  }

  @override //la methode toString permet de retourner une representation textuelle de l'objet
  //c'est une methode hereditee de la classe Object
  String toString() {
    // TODO: implement toString
    return "$matricule  $prenom $nom a $_moyenne de moyenne";
  }

//Methode statique fromMap pour creer un objet Etudiant a partir d'un map
// La methode statique appartient a la classe et non a l'objet
 static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
);
}
}