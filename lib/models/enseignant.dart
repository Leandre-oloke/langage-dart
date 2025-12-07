import 'personne.dart';
class Enseignant extends Personne{

	final String matiere;

	Enseignant({
		//required si l'attribut est obligatoire
		required super.prenom,
		required super.nom,
		required super.matricule,
		required this.matiere,

	});

//Methode pour obtenir le prenom de l'enseignant
	String getPrenom(){
		return this.prenom;
    }

	String getNom(){
		return this.nom;
	}
}