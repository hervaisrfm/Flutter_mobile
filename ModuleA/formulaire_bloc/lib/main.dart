import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formulaire_bloc/bloc/inscription_event.dart';
import 'package:formulaire_bloc/bloc/inscription_state.dart';
import 'package:formulaire_bloc/pages/etape2_coordonnees_page.dart';
import 'package:formulaire_bloc/pages/etape3_securite_page.dart';
import 'package:formulaire_bloc/bloc/inscription_bloc.dart';
import 'pages/etape1_personnelle_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulaire Multi-étapes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => InscriptionBloc(),
        child: const InscriptionWrapper(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class InscriptionWrapper extends StatelessWidget {
  const InscriptionWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InscriptionBloc, InscriptionState>(
      listener: (context, state) {
        if (state is InscriptionReussie) {
          _showSuccessDialog(context, state.email);
        } else if (state is InscriptionEchec) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.erreur), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        if (state is InscriptionEtape1) {
          return const Etape1PersonnellePage();
        } else if (state is InscriptionEtape2) {
          return const Etape2CoordonneesPage();
        } else if (state is InscriptionEtape3) {
          return const Etape3SecuritePage();
        } else if (state is InscriptionEnCours) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is InscriptionReussie) {
          return const Etape1PersonnellePage();
        }
        return const Etape1PersonnellePage();
      },
    );
  }

  void _showSuccessDialog(BuildContext context, String email) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Inscription réussie !'),
        content: Text('Bienvenue ! Un email de confirmation a été envoyé à $email.'),
        actions: [
          TextButton(
            onPressed: () {
              context.read<InscriptionBloc>().add(ReinitialiserFormulaire());
              Navigator.pop(ctx);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}