import 'package:equatable/equatable.dart';

abstract class InscriptionEvent extends Equatable {
  const InscriptionEvent();

  @override
  List<Object?> get props => [];
}

class EtapeSuivante extends InscriptionEvent {
  final Map<String, String> donneesEtape;

  const EtapeSuivante({required this.donneesEtape});

  @override
  List<Object?> get props => [donneesEtape];
}

class EtapePrecedente extends InscriptionEvent {}

class SoumettreFormulaire extends InscriptionEvent {}

class ReinitialiserFormulaire extends InscriptionEvent {}