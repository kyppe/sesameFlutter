class Etudiant {
  int? id;
  int? codClass;
  String? nom;
  String? prenom;
  String? datNais;

  Etudiant({this.id, this.codClass, this.nom, this.prenom, this.datNais});

  factory Etudiant.fromMap(Map<String, dynamic> map) {
    return Etudiant(
      id: map['id'],
      codClass: map['codClass'],
      nom: map['nom'],
      prenom: map['prenom'],
      datNais: map['datNais'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'codClass': codClass,
      'nom': nom,
      'prenom': prenom,
      'datNais': datNais,
    };
  }
}
