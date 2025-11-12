import 'package:flutter/material.dart';
import 'package:interview_code/di/di.dart';
import 'package:interview_code/features/products/presentation/pages/products_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  resolveDependencies();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Products List', home: ProductsScreen());
  }
}
