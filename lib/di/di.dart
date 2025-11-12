import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:interview_code/features/products/data/data_sources/remote_data_source.dart';
import 'package:interview_code/features/products/data/repositories/products_repo_impl.dart';
import 'package:interview_code/features/products/domain/repositories/products_repository.dart';
import 'package:interview_code/features/products/domain/usecases/get_products.dart';
import 'package:interview_code/features/products/presentation/bloc/products_cubit.dart';

final di = GetIt.I;

void resolveDependencies() {
  // data
  di.registerLazySingleton<http.Client>(() => http.Client());

  di.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(client: di.get()),
  );

  // domain
  di.registerLazySingleton<ProductsRepository>(
    () => ProductsRepoImpl(di.get()),
  );

  di.registerLazySingleton<GetProducts>(() => GetProducts(di()));

  // presentation
  di.registerFactory<ProductsCubit>(() => ProductsCubit(di.get()));
}
