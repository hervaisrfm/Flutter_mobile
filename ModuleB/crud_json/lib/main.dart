import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/posts_provider.dart';
import 'pages/posts_liste_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PostsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CRUD Posts',
      home: PostsListePage(),
    );
  }
}