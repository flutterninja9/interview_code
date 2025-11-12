import 'package:interview_code/features/products/data/models/product_model.dart';

abstract class ProductsState {}

class ProductsInitial implements ProductsState {}

class ProductsLoading implements ProductsState {}

class ProductsLoaded implements ProductsState {
  final List<Product> products;

  ProductsLoaded({required this.products});
}

class ProductsFailure implements ProductsState {
  final String message;

  ProductsFailure({required this.message});
}
