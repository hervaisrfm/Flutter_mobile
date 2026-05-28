class InscriptionData {
  final String prenom;
  final String nom;
  final DateTime dateNaissance;
  final String email;
  final String telephone;
  final String adresse;
  final String motDePasse;
  final String questionSecrete;

  const InscriptionData({
    this.prenom = '',
    this.nom = '',
    required this.dateNaissance,
    this.email = '',
    this.telephone = '',
    this.adresse = '',
    this.motDePasse = '',
    this.questionSecrete = '',
  });

  InscriptionData copyWith({
    String? prenom,
    String? nom,
    DateTime? dateNaissance,
    String? email,
    String? telephone,
    String? adresse,
    String? motDePasse,
    String? questionSecrete,
  }) {
    return InscriptionData(
      prenom: prenom ?? this.prenom,
      nom: nom ?? this.nom,
      dateNaissance: dateNaissance ?? this.dateNaissance,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      adresse: adresse ?? this.adresse,
      motDePasse: motDePasse ?? this.motDePasse,
      questionSecrete: questionSecrete ?? this.questionSecrete,
    );
  }

  Map<String, String> toMap() {
    return {
      'prenom': prenom,
      'nom': nom,
      'dateNaissance': dateNaissance.toIso8601String(),
      'email': email,
      'telephone': telephone,
      'adresse': adresse,
      'motDePasse': motDePasse,
      'questionSecrete': questionSecrete,
    };
  }
}