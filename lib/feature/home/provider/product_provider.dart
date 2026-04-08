import 'package:new_app/feature/home/data/product_repository.dart';
import 'package:new_app/feature/home/model/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'product_provider.g.dart';

@riverpod
class ProductProvider extends _$ProductProvider {
  @override
  FutureOr<List<Product>> build() async {
    print("==============BUILD METHOD CALLED==============");
    return await _fetchProduct();
  }

  Future<List<Product>> _fetchProduct() async {
    print("================Fetching jhdfgjdh products");
    try {
      final repo = ref.watch(productRepositoryProvider);
      final response = await repo.fetchProducts();
      print("==========Fetched productsh wiuiiiiudh=============: $response");
      return response;
    } catch (e) {
      print("==========ERROR IN _fetchProduct=============: $e");
      rethrow;
    }
  }
}
