class Product {
  final String id;
  final String title;
  final String subtitle;
  final double price;
  final String imageUrl;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    this.rating = 4.7,
  });
}