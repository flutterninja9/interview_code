import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview_code/core/usecase/usecase.dart';
import 'package:interview_code/features/products/domain/usecases/get_products.dart';
import 'package:interview_code/features/products/presentation/bloc/products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetProducts _getProducts;

  ProductsCubit(this._getProducts) : super(ProductsInitial());

  Future<void> fetchProducts() async {
    try {
      emit(ProductsLoading());
      final products = await _getProducts(NoParams());
      emit(ProductsLoaded(products: products));
    } catch (e) {
      emit(
        ProductsFailure(
          message: kDebugMode ? e.toString() : "Something went wrong!",
        ),
      );
    }
  }
}
