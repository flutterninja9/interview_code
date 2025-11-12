import 'package:interview_code/features/products/data/data_sources/remote_data_source.dart';
import 'package:interview_code/features/products/data/models/product_model.dart';
import 'package:interview_code/features/products/domain/repositories/products_repository.dart';

class ProductsRepoImpl implements ProductsRepository {
  final RemoteDataSource _remoteDataSource;

  ProductsRepoImpl(this._remoteDataSource);

  @override
  Future<List<Product>> getProducts() async {
    return _remoteDataSource.getProducts();
  }
}
