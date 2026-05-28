import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/inscription_bloc.dart';
import '../bloc/inscription_event.dart';
import '../widgets/progression_indicator.dart';

class Etape3SecuritePage extends StatefulWidget {
  const Etape3SecuritePage({super.key});

  @override
  State<Etape3SecuritePage> createState() => _Etape3SecuritePageState();
}

class _Etape3SecuritePageState extends State<Etape3SecuritePage> {
  final _formKey = GlobalKey<FormState>();
  final _motDePasseController = TextEditingController();
  final _confirmationController = TextEditingController();
  final _questionController = TextEditingController();
  bool _showPassword = false;
  
  @override
  void dispose() {
    _motDePasseController.dispose();
    _confirmationController.dispose();
    _questionController.dispose();
    super.dispose();
  }
  
  void _precedent() {
    context.read<InscriptionBloc>().add(EtapePrecedente());
  }
  
  void _suivant() {
    if (_formKey.currentState!.validate()) {
      context.read<InscriptionBloc>().add(SoumettreFormulaire());
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscription - Étape 3/3'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const ProgressionIndicator(etapeActuelle: 3, totalEtapes: 3),
              const SizedBox(height: 30),
              TextFormField(
                controller: _motDePasseController,
                obscureText: !_showPassword,
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(_showPassword ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _showPassword = !_showPassword),
                  ),
                ),
                validator: (value) {
                  if (value!.length < 8) return '8 caractères minimum';
                  if (!value.contains(RegExp(r'[A-Z]'))) return '1 majuscule requise';
                  if (!value.contains(RegExp(r'[0-9]'))) return '1 chiffre requis';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _confirmationController,
                obscureText: !_showPassword,
                decoration: const InputDecoration(
                  labelText: 'Confirmer mot de passe',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (value) {
                  if (value != _motDePasseController.text) {
                    return 'Les mots de passe ne correspondent pas';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _questionController,
                decoration: const InputDecoration(
                  labelText: 'Question secrète',
                  hintText: 'Quel est le nom de votre premier animal ?',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.question_answer),
                ),
                validator: (value) => value!.isEmpty ? 'Question secrète requise' : null,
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
                        backgroundColor: Colors.green,
                      ),
                      child: const Text('VALIDER'),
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