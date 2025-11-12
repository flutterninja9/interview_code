import 'package:interview_code/core/usecase/usecase.dart';
import 'package:interview_code/features/products/data/models/product_model.dart';
import 'package:interview_code/features/products/domain/repositories/products_repository.dart';

class GetProducts implements Usecase<List<Product>, NoParams> {
  final ProductsRepository _repository;

  GetProducts(this._repository);

  @override
  Future<List<Product>> call(NoParams params) async {
    return _repository.getProducts();
  }
}
