import 'package:equatable/equatable.dart';

abstract class InscriptionState extends Equatable {
  const InscriptionState();

  @override
  List<Object?> get props => [];
}

class InscriptionEtape1 extends InscriptionState {
  final Map<String, String>? donneesSauvegardees;

  const InscriptionEtape1({this.donneesSauvegardees});

  @override
  List<Object?> get props => [donneesSauvegardees];
}

class InscriptionEtape2 extends InscriptionState {
  final Map<String, String> donneesEtape1;

  const InscriptionEtape2({required this.donneesEtape1});

  @override
  List<Object?> get props => [donneesEtape1];
}

class InscriptionEtape3 extends InscriptionState {
  final Map<String, String> donneesEtape1;
  final Map<String, String> donneesEtape2;

  const InscriptionEtape3({
    required this.donneesEtape1,
    required this.donneesEtape2,
  });

  @override
  List<Object?> get props => [donneesEtape1, donneesEtape2];
}

class InscriptionEnCours extends InscriptionState {}

class InscriptionReussie extends InscriptionState {
  final String email;

  const InscriptionReussie({required this.email});

  @override
  List<Object?> get props => [email];
}

class InscriptionEchec extends InscriptionState {
  final String erreur;

  const InscriptionEchec({required this.erreur});

  @override
  List<Object?> get props => [erreur];
}