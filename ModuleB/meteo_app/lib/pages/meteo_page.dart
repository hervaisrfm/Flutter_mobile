import 'package:flutter/material.dart';
import '../services/meteo_service.dart';
import '../services/historique_service.dart';
import '../models/meteo_data.dart';
import '../widgets/meteo_card.dart';

class MeteoPage extends StatefulWidget {
  const MeteoPage({super.key});

  @override
  State<MeteoPage> createState() => _MeteoPageState();
}

class _MeteoPageState extends State<MeteoPage> {
  final MeteoService _meteoService = MeteoService();
  final HistoriqueService _historiqueService = HistoriqueService();
  
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  
  List<String> _historique = [];
  bool _isLoading = false;
  String? _erreur;
  MeteoData? _meteo;
  
  @override
  void initState() {
    super.initState();
    _chargerHistorique();
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }
  
  Future<void> _chargerHistorique() async {
    final historique = await _historiqueService.getHistorique();
    setState(() {
      _historique = historique;
    });
  }
  
  Future<void> _rechercherMeteo(String ville) async {
    if (ville.trim().isEmpty) return;
    
    setState(() {
      _isLoading = true;
      _erreur = null;
    });
    
    try {
      final meteo = await _meteoService.getMeteo(ville);
      await _historiqueService.ajouterVille(ville);
      
      setState(() {
        _meteo = meteo;
        _isLoading = false;
      });
      
      await _chargerHistorique();
      _searchController.clear();
      _searchFocusNode.unfocus();
      
    } catch (e) {
      setState(() {
        _erreur = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }
  
  void _rechercherDepuisHistorique(String ville) {
    _rechercherMeteo(ville);
  }
  
  void _effacerHistorique() async {
    await _historiqueService.effacerHistorique();
    await _chargerHistorique();
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Historique effacé')),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Météo'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Barre de recherche
          _buildSearchBar(),
          
          // Contenu principal
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  decoration: InputDecoration(
                    hintText: 'Entrez un nom de ville...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (value) => _rechercherMeteo(value),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () => _rechercherMeteo(_searchController.text),
                style: ElevatedButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Colors.blue.shade700,
                ),
                child: const Icon(Icons.search, color: Colors.white),
              ),
            ],
          ),
          
          // Historique
          if (_historique.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Dernières recherches:',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                TextButton(
                  onPressed: _effacerHistorique,
                  child: const Text('Effacer', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 5),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _historique.map((ville) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(ville),
                      onSelected: (_) => _rechercherDepuisHistorique(ville),
                      backgroundColor: Colors.white,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Chargement des données météo...'),
          ],
        ),
      );
    }
    
    if (_erreur != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
            const SizedBox(height: 16),
            Text(
              _erreur!,
              style: const TextStyle(fontSize: 16, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _rechercherMeteo(_searchController.text),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }
    
    if (_meteo != null) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: MeteoCard(meteo: _meteo!),
      );
    }
    
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_queue, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Recherchez une ville\npour voir la météo',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}