class Classe {
  int? codClass;
  String? nomClass;
  int? nbreEtud;

  Classe({this.codClass, this.nomClass, this.nbreEtud});

  factory Classe.fromMap(Map<String, dynamic> map) {
    return Classe(
      codClass: map['codClass'],
      nomClass: map['nomClass'],
      nbreEtud: map['nbreEtud'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'codClass': codClass,
      'nomClass': nomClass,
      'nbreEtud': nbreEtud,
    };
  }
}
