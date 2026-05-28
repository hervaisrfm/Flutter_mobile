import 'package:flutter/material.dart';

class ProgressionIndicator extends StatelessWidget {
  final int etapeActuelle;
  final int totalEtapes;

  const ProgressionIndicator({
    super.key,
    required this.etapeActuelle,
    required this.totalEtapes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LinearProgressIndicator(
          value: etapeActuelle / totalEtapes,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          minHeight: 8,
        ),
        const SizedBox(height: 8),
        Text(
          'Étape $etapeActuelle / $totalEtapes',
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}