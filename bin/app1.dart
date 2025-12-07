import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';//permet de faire des requetes HTTP
import 'package:app1/models/enseignant.dart';
import 'package:app1/models/personne.dart';

//async permet d'utiliser await pour d'attendre une tache avant de continuer l'execution du code
void main() async {
  print("Salut le monde");

  //Creation d'un objet de la classe Etudiant avec le constructeur
  Etudiant e = Etudiant(
    matricule: 007,
    prenom: "Hamidou",
    nom: "SAMAKE",
    note: 18,
  );
//affichage des attributs de l'objet e
  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print("-" * 27);
  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026;
  print("L'annee est :$annee");

  print(e.toString());

  print("-" * 72);
  print(e);

//Map c'est un objet qui stocke des paires cle/valeur
// Une variable dynamic peut prendre n'importe quel type de valeur
  Map<String, dynamic> etudiant = {
    "prenom": "Abdoul Razack",
    "nom": "ISSAKA",
    "matricule": "5000",
    "moyenne": 18,
    "note": 18.75,
  };
// On peut obtenir le Map qui contient les informations sur un etudiant à partir d'une base de donnees ou d'une API ou d'un backend
//ensuite on faire idratation des valeurs d'un objet du type map
  print("-" * 72);
  print("Affichage du map");

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    matricule: etudiant["matricule"],
    nom: etudiant["nom"],
    prenom: etudiant["prenom"],
    note: etudiant["note"],
  );

  print("|" * 100 );
  print("Methode fromMap du map");
  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 19;
  print(e3.toString());

//Liste de map dst une liste qui contient des maps
  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Abdoul Razack",
      "nom": "ISSAKA",
      "matricule": "5000",
      "moyenne": 18,
      "note": 18.75,
    },
    {
      "prenom": "Hamidou",
      "nom": "SAMAKE",
      "matricule": "7000",
      "moyenne": 17,
      "note": 16.75,
    },
  ];

  print("|" * 72);
  print("Utilisation de FOREACH");
  etudiants.forEach((e) {
    print(Etudiant.fromMap(e).toString());
  });

  print("|" * 72);
  print("Utlisation de FOR IN");
  var resultat; // le type de resultat est dynamic par defaut
//le mot cle var permet de laisser le compilateur determiner le type de la variable 

  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }
 
  //await permet d'attendre la reponse de la requete HTTP avant de continuer l'execution du code
  //elle estutilisé dans les fonctions asynchrones
  final result = await Apiservices.getData("https://jsonplaceholder.typicode.com/users");

//On convertit le dynamic result en liste de map
List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

	for(var e in value){
		print("${e["name"]} ${e["username"]} ${e["email"]}");
	}

  Enseignant en = Enseignant(
		matiere: "IA", 
		prenom: "Moustapha", 	
		nom: "Der", 
		matricule: 0009 

  );

print("${en.matiere} ${en.prenom} ${en.nom} ${en.matricule}");

}
