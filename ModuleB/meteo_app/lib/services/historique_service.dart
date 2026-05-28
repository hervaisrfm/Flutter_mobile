import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoriqueService {
  static const String _cleHistorique = 'historique_recherches';
  
  Future<List<String>> getHistorique() async {
    final prefs = await SharedPreferences.getInstance();
    final historique = prefs.getStringList(_cleHistorique) ?? [];
    return historique;
  }
  
  Future<void> ajouterVille(String ville) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historique = prefs.getStringList(_cleHistorique) ?? [];
    
    // Supprimer si déjà présente
    historique.remove(ville);
    // Ajouter au début
    historique.insert(0, ville);
    // Garder seulement les 5 dernières
    if (historique.length > 5) {
      historique = historique.sublist(0, 5);
    }
    
    await prefs.setStringList(_cleHistorique, historique);
  }
  
  Future<void> effacerHistorique() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cleHistorique);
  }
}