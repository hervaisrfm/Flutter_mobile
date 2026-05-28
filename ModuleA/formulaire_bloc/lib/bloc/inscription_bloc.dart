import 'package:flutter_bloc/flutter_bloc.dart';
import 'inscription_event.dart';
import 'inscription_state.dart';

class InscriptionBloc extends Bloc<InscriptionEvent, InscriptionState> {
  InscriptionBloc() : super(const InscriptionEtape1()) {
    on<EtapeSuivante>(_onEtapeSuivante);
    on<EtapePrecedente>(_onEtapePrecedente);
    on<SoumettreFormulaire>(_onSoumettreFormulaire);
    on<ReinitialiserFormulaire>(_onReinitialiserFormulaire);
  }

  void _onEtapeSuivante(EtapeSuivante event, Emitter<InscriptionState> emit) {
    if (state is InscriptionEtape1) {
      // Valider étape 1
      final erreurs = _validerEtape1(event.donneesEtape);
      if (erreurs.isNotEmpty) {
        emit(InscriptionEchec(erreur: erreurs.join(', ')));
        return;
      }
      emit(InscriptionEtape2(donneesEtape1: event.donneesEtape));
    } 
    else if (state is InscriptionEtape2) {
      final etat2 = state as InscriptionEtape2;
      // Valider étape 2
      final erreurs = _validerEtape2(event.donneesEtape);
      if (erreurs.isNotEmpty) {
        emit(InscriptionEchec(erreur: erreurs.join(', ')));
        return;
      }
      emit(InscriptionEtape3(
        donneesEtape1: etat2.donneesEtape1,
        donneesEtape2: event.donneesEtape,
      ));
    }
  }

  void _onEtapePrecedente(EtapePrecedente event, Emitter<InscriptionState> emit) {
    if (state is InscriptionEtape2) {
      final etat2 = state as InscriptionEtape2;
      emit(InscriptionEtape1(donneesSauvegardees: etat2.donneesEtape1));
    } 
    else if (state is InscriptionEtape3) {
      final etat3 = state as InscriptionEtape3;
      emit(InscriptionEtape2(donneesEtape1: etat3.donneesEtape1));
    }
  }

  Future<void> _onSoumettreFormulaire(SoumettreFormulaire event, Emitter<InscriptionState> emit) async {
    if (state is! InscriptionEtape3) return;

    final etat3 = state as InscriptionEtape3;
    
    // Valider étape 3
    final erreurs = _validerEtape3(etat3.donneesEtape2);
    if (erreurs.isNotEmpty) {
      emit(InscriptionEchec(erreur: erreurs.join(', ')));
      return;
    }

    emit(InscriptionEnCours());

    // Simuler appel API
    await Future.delayed(const Duration(seconds: 2));

    // Succès
    emit(InscriptionReussie(email: etat3.donneesEtape2['email'] ?? ''));
  }

  void _onReinitialiserFormulaire(ReinitialiserFormulaire event, Emitter<InscriptionState> emit) {
    emit(const InscriptionEtape1());
  }

  List<String> _validerEtape1(Map<String, String> data) {
    final erreurs = <String>[];
    if ((data['prenom'] ?? '').isEmpty) {
      erreurs.add('Prénom requis');
    }
    if ((data['nom'] ?? '').isEmpty) {
      erreurs.add('Nom requis');
    }
    if ((data['dateNaissance'] ?? '').isEmpty) {
      erreurs.add('Date de naissance requise');
    }
    return erreurs;
  }

  List<String> _validerEtape2(Map<String, String> data) {
    final erreurs = <String>[];
    final email = data['email'] ?? '';
    final telephone = data['telephone'] ?? '';
    
    // Validation email
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      erreurs.add('Email invalide');
    }
    
    // Validation téléphone (10 chiffres minimum)
    final phoneDigits = telephone.replaceAll(RegExp(r'[^0-9]'), '');
    if (phoneDigits.length < 10) {
      erreurs.add('Téléphone doit contenir au moins 10 chiffres');
    }
    
    if ((data['adresse'] ?? '').isEmpty) {
      erreurs.add('Adresse requise');
    }
    
    return erreurs;
  }

  List<String> _validerEtape3(Map<String, String> data) {
    final erreurs = <String>[];
    final motDePasse = data['motDePasse'] ?? '';
    final confirmation = data['confirmation'] ?? '';
    
    // Mot de passe : 8 caractères, 1 majuscule, 1 chiffre
    if (motDePasse.length < 8) {
      erreurs.add('Mot de passe doit contenir au moins 8 caractères');
    }
    if (!motDePasse.contains(RegExp(r'[A-Z]'))) {
      erreurs.add('Mot de passe doit contenir au moins 1 majuscule');
    }
    if (!motDePasse.contains(RegExp(r'[0-9]'))) {
      erreurs.add('Mot de passe doit contenir au moins 1 chiffre');
    }
    if (motDePasse != confirmation) {
      erreurs.add('Les mots de passe ne correspondent pas');
    }
    if ((data['questionSecrete'] ?? '').isEmpty) {
      erreurs.add('Question secrète requise');
    }
    
    return erreurs;
  }
}