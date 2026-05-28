import 'package:flutter/material.dart';
import '../models/meteo_data.dart';

class MeteoCard extends StatelessWidget {
  final MeteoData meteo;

  const MeteoCard({super.key, required this.meteo});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade400,
              Colors.blue.shade700,
            ],
          ),
        ),
        child: Column(
          children: [
            // Ville
            Text(
              meteo.ville,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            
            // Icône météo
            Image.network(
              meteo.iconeUrl,
              width: 100,
              height: 100,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.cloud, size: 80, color: Colors.white);
              },
            ),
            
            // Température
            Text(
              meteo.temperatureFormatee,
              style: const TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            // Description
            Text(
              meteo.description,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),
            
            const SizedBox(height: 20),
            const Divider(color: Colors.white54),
            const SizedBox(height: 20),
            
            // Détails
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _DetailItem(
                  icon: Icons.thermostat,
                  label: 'Ressenti',
                  value: meteo.ressentiFormate,
                ),
                _DetailItem(
                  icon: Icons.water_drop,
                  label: 'Humidité',
                  value: '${meteo.humidite}%',
                ),
                _DetailItem(
                  icon: Icons.air,
                  label: 'Vent',
                  value: meteo.ventFormate,
                ),
              ],
            ),
            
            const SizedBox(height: 15),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _DetailItem(
                  icon: Icons.speed,
                  label: 'Pression',
                  value: '${meteo.pression} hPa',
                ),
                _DetailItem(
                  icon: Icons.visibility,
                  label: 'Visibilité',
                  value: meteo.visibiliteFormate,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}