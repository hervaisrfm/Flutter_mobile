import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formulaire_bloc/bloc/inscription_state.dart';
import '../bloc/inscription_bloc.dart';
import '../bloc/inscription_event.dart';
import '../widgets/progression_indicator.dart';

class Etape1PersonnellePage extends StatefulWidget {
  const Etape1PersonnellePage({super.key});

  @override
  State<Etape1PersonnellePage> createState() => _Etape1PersonnellePageState();
}

class _Etape1PersonnellePageState extends State<Etape1PersonnellePage> {
  final _formKey = GlobalKey<FormState>();
  final _prenomController = TextEditingController();
  final _nomController = TextEditingController();
  DateTime _dateNaissance = DateTime.now();
  
  @override
  void initState() {
    super.initState();
    final state = context.read<InscriptionBloc>().state;
    if (state is InscriptionEtape1 && state.donneesSauvegardees != null) {
      _prenomController.text = state.donneesSauvegardees!['prenom'] ?? '';
      _nomController.text = state.donneesSauvegardees!['nom'] ?? '';
      if (state.donneesSauvegardees!['dateNaissance'] != null) {
        _dateNaissance = DateTime.parse(state.donneesSauvegardees!['dateNaissance']!);
      }
    }
  }
  
  @override
  void dispose() {
    _prenomController.dispose();
    _nomController.dispose();
    super.dispose();
  }
  
  Future<void> _selectionnerDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dateNaissance,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() {
        _dateNaissance = date;
      });
    }
  }
  
  void _suivant() {
    if (_formKey.currentState!.validate()) {
      context.read<InscriptionBloc>().add(EtapeSuivante(
        donneesEtape: {
          'prenom': _prenomController.text,
          'nom': _nomController.text,
          'dateNaissance': _dateNaissance.toIso8601String(),
        },
      ));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscription - Étape 1/3'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const ProgressionIndicator(etapeActuelle: 1, totalEtapes: 3),
              const SizedBox(height: 30),
              TextFormField(
                controller: _prenomController,
                decoration: const InputDecoration(
                  labelText: 'Prénom',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) => value!.isEmpty ? 'Prénom requis' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) => value!.isEmpty ? 'Nom requis' : null,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _selectionnerDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Date de naissance',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.cake),
                  ),
                  child: Text(
                    '${_dateNaissance.day}/${_dateNaissance.month}/${_dateNaissance.year}',
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _suivant,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('SUIVANT'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}