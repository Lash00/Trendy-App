import 'package:flutter/foundation.dart';

class ProductIteam {
  final int id;
  final String title;
  final String imgUrl;
  final double price;
  final String description;
  final String Category;
  int quantity;
  double? rate;
  ProductIteam({
    required this.id,
    required this.imgUrl,
    required this.price,
    required this.title,
    required this.description,
    required this.Category,
    this.rate,
    this.quantity = 1,
  });

  factory ProductIteam.fromJson(Map<String, dynamic> json) {
    return ProductIteam(
        id: json['id'],
        title: json['title'] ?? 'not have a title',
        // imgUrl: json['thumbnail'] ?? 'NOt have an image',
        imgUrl: (json['images'] != null && json['images'].isNotEmpty)
            ? json['images'][0]
            : (json['image'] ?? 'https://via.placeholder.com/150'),
        price: (json['price'] as num).toDouble(),
        description: json["description"] ?? 'lash',
        rate: (json.containsKey('rating') &&
                json['rating'] is Map &&
                json['rating'].containsKey('rate') &&
                json['rating']['rate'] != null)
            ? (json['rating']['rate'] as num).toDouble()
            : 3.5,
        Category: json['category'],
        quantity: 1);
  }

  @override
  String toString() {
    return 'ProductIteam(id: $id, title: $title, imgUrl: $imgUrl, price: $price, category: $Category, quantity: $quantity)';
  }
}
