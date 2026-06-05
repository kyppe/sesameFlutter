class Formation {
  int? id;
  String? nom;
  int? duree;

  Formation({this.id, this.nom, this.duree});

  factory Formation.fromMap(Map<String, dynamic> map) {
    return Formation(
      id: map['id'],
      nom: map['nom'],
      duree: map['duree'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'duree': duree,
    };
  }
}
