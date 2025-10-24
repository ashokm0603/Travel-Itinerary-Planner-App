class Item {
  final String id;
  final String title;
  final String subtitle;
  final String image; // asset path
  final double price;
  final String description;

  Item({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.price,
    required this.description,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      image: json['image'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
    );
  }
}
