class Article {
  final String id;
  final String nom;
  final double prix;
  final String imageUrl;
  final String categorie;

  Article({
    required this.id,
    required this.nom,
    required this.prix,
    required this.imageUrl,
    required this.categorie,
  });

  // Pour les articles fictifs
  static List<Article> articlesFictifs() {
    return [
      Article(
        id: '1',
        nom: 'Smartphone XYZ',
        prix: 699.99,
        imageUrl: 'https://picsum.photos/id/0/200/200',
        categorie: 'Électronique',
      ),
      Article(
        id: '2',
        nom: 'Casque Audio Pro',
        prix: 129.99,
        imageUrl: 'https://picsum.photos/id/1/200/200',
        categorie: 'Audio',
      ),
      Article(
        id: '3',
        nom: 'Montre Connectée',
        prix: 249.99,
        imageUrl: 'https://picsum.photos/id/2/200/200',
        categorie: 'Montres',
      ),
      Article(
        id: '4',
        nom: 'Sac à Dos',
        prix: 49.99,
        imageUrl: 'https://picsum.photos/id/3/200/200',
        categorie: 'Mode',
      ),
      Article(
        id: '5',
        nom: 'Lampe LED',
        prix: 29.99,
        imageUrl: 'https://picsum.photos/id/4/200/200',
        categorie: 'Maison',
      ),
      Article(
        id: '6',
        nom: 'Enceinte Bluetooth',
        prix: 89.99,
        imageUrl: 'https://picsum.photos/id/5/200/200',
        categorie: 'Audio',
      ),
    ];
  }
}