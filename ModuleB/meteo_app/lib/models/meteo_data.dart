class MeteoData {
  final String ville;
  final double temperature;
  final double ressenti;
  final int humidite;
  final int pression;
  final String description;
  final String icone;
  final double vent;
  final int visibilite;

  MeteoData({
    required this.ville,
    required this.temperature,
    required this.ressenti,
    required this.humidite,
    required this.pression,
    required this.description,
    required this.icone,
    required this.vent,
    required this.visibilite,
  });

  factory MeteoData.fromJson(Map<String, dynamic> json) {
    return MeteoData(
      ville: json['name'] ?? 'Inconnu',
      temperature: (json['main']['temp'] as num).toDouble(),
      ressenti: (json['main']['feels_like'] as num).toDouble(),
      humidite: json['main']['humidity'],
      pression: json['main']['pressure'],
      description: json['weather'][0]['description'] ?? '',
      icone: json['weather'][0]['icon'] ?? '',
      vent: (json['wind']['speed'] as num).toDouble(),
      visibilite: json['visibility'] ?? 0,
    );
  }

  String get temperatureFormatee => '${temperature.toStringAsFixed(1)}°C';
  String get ressentiFormate => '${ressenti.toStringAsFixed(1)}°C';
  String get ventFormate => '${vent.toStringAsFixed(1)} km/h';
  String get visibiliteFormate => '${(visibilite / 1000).toStringAsFixed(1)} km';
  
  String get iconeUrl => 'https://openweathermap.org/img/wn/$icone@2x.png';
}