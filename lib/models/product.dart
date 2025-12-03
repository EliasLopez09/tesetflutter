/// Modelo de producto para accesorios de mascotas
class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.stock,
  });

  /// Crea una copia del producto con valores actualizados
  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? category,
    int? stock,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      category: category ?? this.category,
      stock: stock ?? this.stock,
    );
  }

  /// Convierte el producto a un mapa
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'category': category,
      'stock': stock,
    };
  }

  /// Crea un producto desde un mapa
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      stock: json['stock'] as int,
    );
  }
}