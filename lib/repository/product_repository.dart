import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mob_app_test/model/product_model.dart';

class ProductRepository {
  static Future<ProductModel> getProducts() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    if (response.statusCode == 200) {
      return ProductModel.fromJson(jsonDecode(response.body));
    }

    throw Exception('Failed to load products');
  }
}
