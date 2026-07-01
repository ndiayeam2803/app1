class Etudiant {
  // late String prenom;
  // late String nom;
  // late int matricule;
  // late double moyenne; // private :

final String prenom;
final String nom;
final int matricule;
double _moyenne = 0;

  //Constructeur argument positionnel
  //Etudiant(this.prenom, this.nom, this.matricule, this._moyenne);

  //constructeur argument nommé
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this._moyenne,
  });

  //double get moyenne => _moyenne;
  double get moyenne {
    return _moyenne;
  }

  set moyenne(double x){
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("La note doit être comprise entre 0 et 20");
    }
  }

  @override
  String toString() {
    return "Matricule : $matricule $prenom $nom a moyenne: $_moyenne de moyenne";
  }
  static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      moyenne: et["moyenne"],
    );
  }

}
