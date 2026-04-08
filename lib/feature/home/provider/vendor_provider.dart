import 'package:new_app/feature/home/data/product_repository.dart';
import 'package:new_app/feature/home/model/vendor.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'vendor_provider.g.dart';

@riverpod
class VendorProvider extends _$VendorProvider {
  @override
  Future<List<Vendor>> build() async {
    try {
      print("==========Starting vendor fetch============");
      final repository = ref.read(productRepositoryProvider);
      print("==========Fetched vendors provider============: $repository");
      final vendors = await repository.fetchVendors();
      print("==========Fetched vendors data provider=============: $vendors");
      return vendors;
    } catch (e) {
      print("==========Error in vendor provider============: $e");
      rethrow;
    }
  }
}
