import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';

void main() async {
  print("Bonjour le monde");
  print("Nous apprenons le langage DART");
  print("ICI à l'ISEP");


  //Etudiant e = Etudiant("Ibrahima", "Gueye", 2044, 15.5);

  Etudiant e = Etudiant(
    matricule: 2044,
    prenom: "Ibrahima",
    moyenne: 15.5,
    nom: "Gueye",
    
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);


  print("-" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026;
  print("L'annee est : $annee");

  print("-" * 100);
  print(e);
  Map<String, dynamic> etudiant = {
    "prenom": "Ibrahima",
    "nom": "Gueye",
    "matricule": 2044,
    "moyenne": 15,
    "note": 18.75
  };

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    prenom: etudiant["prenom"],
    nom: etudiant["nom"],
    matricule: etudiant["matricule"],
    moyenne: etudiant["moyenne"],
  );

  print("|" * 100);
  print("La  methode FROM MAP");

  Etudiant e3 = Etudiant.fromMap(etudiant);
  print(e3.toString());

  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Ibrahima",
      "nom": "Gueye",
      "matricule": 2044,
      "moyenne": 15,
      "note": 18.75,
    },
    {
      "prenom": "Moussa",
      "nom": "Sow",
      "matricule": 2045,
      "moyenne": 12.5,
      "note": 18.75,
    },
    {
      "prenom": "Awa",
      "nom": "Diop",
      "matricule": 2046,
      "moyenne": 18.75,
      "note": 18.75,
    },
  ];

  print("|" * 100);

  print("UTILISATEUR DE FOREACH");

  etudiants.forEach((e){
    print(Etudiant.fromMap(e).toString());

  });

  print("|" * 100);

  print("UTILISATEUR DE FOR IN");

  var resultat;

  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }
  final result = await ApiServices.getData("https://jsonplaceholder.typicode.com.users");

  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("|-" * 100);

  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    matiere: "IA",
    prenom: "Ibrahima",
    nom: "Gueye", 
    matricule: 3900,
  );

  print("|-" * 100);
  print("${en.matricule} ${en.nom } ${en.prenom} ${en.matiere}");



}