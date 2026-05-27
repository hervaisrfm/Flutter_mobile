import 'package:flutter/material.dart';
import '../models/article.dart';
import '../models/article_panier.dart';

class PanierProvider extends ChangeNotifier {
  final Map<String, ArticlePanier> _articles = {};

  List<ArticlePanier> get articles => _articles.values.toList();
  
  int get nombreTotalArticles {
    return _articles.values.fold(0, (sum, item) => sum + item.quantite);
  }
  
  double get montantTotal {
    return _articles.values.fold(0, (sum, item) => sum + item.sousTotal);
  }

  void ajouterArticle(Article article) {
    if (_articles.containsKey(article.id)) {
      _articles[article.id]!.quantite++;
    } else {
      _articles[article.id] = ArticlePanier(article: article);
    }
    notifyListeners();
  }

  void retirerArticle(String id) {
    if (_articles.containsKey(id)) {
      if (_articles[id]!.quantite > 1) {
        _articles[id]!.quantite--;
      } else {
        _articles.remove(id);
      }
      notifyListeners();
    }
  }

  void viderPanier() {
    _articles.clear();
    notifyListeners();
  }

  bool estDansPanier(String id) {
    return _articles.containsKey(id);
  }

  int quantiteDansLePanier(String id) {
    return _articles[id]?.quantite ?? 0;
  }
}