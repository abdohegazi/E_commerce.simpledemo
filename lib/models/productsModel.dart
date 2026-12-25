class ProductModel {
  final int id;
  final String title;
  final String imageUrl;
  final String brand;
  final String description;
  final double rating;
  final double price;
  final double stock;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.stock,
    required this.brand,
  });

  factory ProductModel.fromApi(Map<String, dynamic> product) {
    return ProductModel(
      id: product['id'] ?? 0,
      title: product['title'] ?? " ",
      description: product['description'] ?? " ",
      price: product['price'].toDouble() ?? 0,
      imageUrl: product['thumbnail'] ?? " ",
      rating: product['rating'].toDouble() ?? 0,
      stock: product['stock'].toDouble() ?? 0,
      brand: product['brand'] ?? " ",
    );
  }
}
