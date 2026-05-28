import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formulaire_bloc/bloc/inscription_state.dart';
import '../bloc/inscription_bloc.dart';
import '../bloc/inscription_event.dart';
import '../widgets/progression_indicator.dart';

class Etape2CoordonneesPage extends StatefulWidget {
  const Etape2CoordonneesPage({super.key});

  @override
  State<Etape2CoordonneesPage> createState() => _Etape2CoordonneesPageState();
}

class _Etape2CoordonneesPageState extends State<Etape2CoordonneesPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _adresseController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    final state = context.read<InscriptionBloc>().state;
    if (state is InscriptionEtape2) {
      _emailController.text = state.donneesEtape1['email'] ?? '';
      _telephoneController.text = state.donneesEtape1['telephone'] ?? '';
      _adresseController.text = state.donneesEtape1['adresse'] ?? '';
    }
  }
  
  @override
  void dispose() {
    _emailController.dispose();
    _telephoneController.dispose();
    _adresseController.dispose();
    super.dispose();
  }
  
  void _precedent() {
    context.read<InscriptionBloc>().add(EtapePrecedente());
  }
  
  void _suivant() {
    if (_formKey.currentState!.validate()) {
      context.read<InscriptionBloc>().add(EtapeSuivante(
        donneesEtape: {
          'email': _emailController.text,
          'telephone': _telephoneController.text,
          'adresse': _adresseController.text,
        },
      ));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscription - Étape 2/3'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const ProgressionIndicator(etapeActuelle: 2, totalEtapes: 3),
              const SizedBox(height: 30),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value!.isEmpty) return 'Email requis';
                  final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (!regex.hasMatch(value)) return 'Email invalide';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _telephoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Téléphone',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                validator: (value) {
                  if (value!.isEmpty) return 'Téléphone requis';
                  final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
                  if (digits.length < 10) return 'Au moins 10 chiffres';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _adresseController,
                decoration: const InputDecoration(
                  labelText: 'Adresse',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) => value!.isEmpty ? 'Adresse requise' : null,
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _precedent,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 50),
                      ),
                      child: const Text('PRÉCÉDENT'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _suivant,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 50),
                      ),
                      child: const Text('SUIVANT'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}