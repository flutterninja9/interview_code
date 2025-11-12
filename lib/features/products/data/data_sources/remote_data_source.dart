import 'dart:convert';

import 'package:interview_code/features/products/data/models/product_model.dart';
import 'package:http/http.dart' as http;

abstract class RemoteDataSource {
  Future<List<Product>> getProducts();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final http.Client client;

  RemoteDataSourceImpl({required this.client});

  @override
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    if (response.statusCode == 200) {
      return (jsonDecode(response.body) as List<dynamic>)
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    return [];
  }
}
