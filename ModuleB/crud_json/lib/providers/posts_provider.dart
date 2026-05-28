import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/post_service.dart';

class PostsProvider extends ChangeNotifier {
  final PostService _service = PostService();

  List<Post> posts = [];
  List<Post> postsFiltres = [];

  bool isLoading = false;
  String? erreur;

  Future<void> chargerPosts() async {
    try {
      isLoading = true;
      erreur = null;
      notifyListeners();

      posts = await _service.chargerPosts();
      postsFiltres = posts;
    } catch (e) {
      erreur = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void rechercher(String valeur) {
    postsFiltres = posts.where((post) {
      return post.titre
          .toLowerCase()
          .contains(valeur.toLowerCase());
    }).toList();

    notifyListeners();
  }

  Future<void> ajouterPost(Post post) async {
    try {
      final nouveau = await _service.ajouterPost(post);

      posts.insert(0, nouveau);
      postsFiltres = posts;

      notifyListeners();
    } catch (e) {
      erreur = e.toString();
      notifyListeners();
    }
  }

  Future<void> modifierPost(Post post) async {
    try {
      final modifie = await _service.modifierPost(post);

      final index =
          posts.indexWhere((p) => p.id == post.id);

      posts[index] = modifie;
      postsFiltres = posts;

      notifyListeners();
    } catch (e) {
      erreur = e.toString();
      notifyListeners();
    }
  }

  Future<void> supprimerPost(int id) async {
    try {
      await _service.supprimerPost(id);

      posts.removeWhere((p) => p.id == id);
      postsFiltres = posts;

      notifyListeners();
    } catch (e) {
      erreur = e.toString();
      notifyListeners();
    }
  }
}