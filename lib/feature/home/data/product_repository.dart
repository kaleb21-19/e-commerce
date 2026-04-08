import 'package:new_app/core/network/dio_clinet.dart';
import 'package:new_app/feature/home/data/product_api_repository.dart';
import 'package:new_app/feature/home/model/category.dart';
import 'package:new_app/feature/home/model/product.dart';
import 'package:new_app/feature/home/model/vendor.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'product_repository.g.dart';

abstract class ProductRepository {
  Future<List<Product>> fetchProducts();
  Future<List<Vendor>> fetchVendors();
  Future<List<CategoryModel>> fetchCategories();
}

@riverpod
ProductRepository productRepository(ProductRepositoryRef ref) {
  final dio = ref.read(dioProvider);
  return ProductApiRepository(dio: dio);
}
