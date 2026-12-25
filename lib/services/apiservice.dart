import 'dart:convert';

import 'package:e_commerce_ui_demo/models/productsModel.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<ProductModel>> fetchproducts() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final products = data['products'] as List;
        return products
            .map((product) => ProductModel.fromApi(product))
            .toList(); // بتعمل mapping لكل عنصر جوه list تحطه في productModelو خليها .toListعشان  هي بترجع قيمه iterable
      }
    } catch (e) {
      return throw Exception('check your wifi: $e');
    }
    return throw Exception('Failed to load products');
  } //function that bring data remoute from API

  Future<List<ProductModel>> searchproducts(String query) async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products/search?q=$query'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final products = data['products'] as List;
        return products
            .map((product) => ProductModel.fromApi(product))
            .toList();
      }
    } catch (e) {
      return throw Exception('check your wifi: $e');
    }
    return throw Exception('Failed to load products');
  }
}
