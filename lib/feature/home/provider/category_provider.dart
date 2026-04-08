import 'package:new_app/feature/home/data/product_repository.dart';
import 'package:new_app/feature/home/model/category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'category_provider.g.dart';

@riverpod
class Category extends _$Category {
  @override
  Future<List<CategoryModel>> build() async {
    return fetchCategories();
  }

  Future<List<CategoryModel>> fetchCategories() async {
    try {
      print("================Fetching categories products");
      final result = await ref
          .read(productRepositoryProvider)
          .fetchCategories();
      print("================Fetched cateRgories products $result");
      return result;
    } catch (e) {
      print("================Fetched error categories products");
      rethrow;
    }
  }
}
