import 'package:interview_code/features/products/data/models/product_model.dart';

abstract class ProductsRepository {
  Future<List<Product>> getProducts();
}
