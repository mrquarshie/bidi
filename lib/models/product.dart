// models/product.dart
class Product {
  final String id;
  final String type;
  final double pricePerLiter;
  final double availableLiters;

  Product({
    required this.id,
    required this.type,
    required this.pricePerLiter,
    required this.availableLiters,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      type: json['type'],
      pricePerLiter: json['pricePerLiter'].toDouble(),
      availableLiters: json['availableLiters'].toDouble(),
    );
  }
}