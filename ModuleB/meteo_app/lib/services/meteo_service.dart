import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meteo_data.dart';

class MeteoService {
  // Remplacez par votre clé API OpenWeatherMap
  static const String _apiKey = 'eb6ca5becc81f459b1fec6d434185188';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<MeteoData> getMeteo(String ville) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/weather?q=$ville&appid=$_apiKey&units=metric&lang=fr'
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MeteoData.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Ville introuvable');
      } else {
        throw Exception('Erreur: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<List<dynamic>> getPrevisions(String ville) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/forecast?q=$ville&appid=$_apiKey&units=metric&lang=fr&cnt=40'
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['list'];
      } else {
        throw Exception('Erreur chargement prévisions');
      }
    } catch (e) {
      throw Exception('Erreur: $e');
    }
  }
}