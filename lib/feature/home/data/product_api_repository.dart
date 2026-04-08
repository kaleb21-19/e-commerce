import 'package:dio/dio.dart';
import 'package:new_app/core/error/dio_error_handler.dart';
import 'package:new_app/core/error/failures.dart';

import 'package:new_app/feature/home/data/product_repository.dart';
import 'package:new_app/feature/home/model/category.dart';
import 'package:new_app/feature/home/model/product.dart';
import 'package:new_app/feature/home/model/vendor.dart';

class ProductApiRepository implements ProductRepository {
  final Dio dio;
  ProductApiRepository({required this.dio});

  @override
  Future<List<Product>> fetchProducts() async {
    try {
      print("Fetching products");
      final response = await dio.get('/products');
      print(
        "=============Fetched products kaleb============: ${response.data}",
      );
      final List<dynamic> data = response.data['products'];
      print("=============Fetched products kaleb product============: $data");

      final List<Product> products = data
          .map((e) => Product.fromJson(e))
          .toList();
      print(
        "===============Fetched products Tesfa product===================: ${products}",
      );
      return products;
    } on DioException catch (e) {
      throw DioErrorHandler.toFailure(e); // ← key line
    } catch (e) {
      throw UnexpectedFailure("Unexpected error during product fetching: $e");
    }
  }

  @override
  Future<List<Vendor>> fetchVendors() async {
    try {
      print("=====================featch vendor===========");
      final result = await dio.get("/vendors");
      print("=====================featch result=========== $result");
      final List<dynamic> data = result.data['vendors'];
      print("=====================featch data=========== $data");

      final List<Vendor> vendor = data.map((e) => Vendor.fromJson(e)).toList();
      print("=====================featch vendor data=========== $vendor");
      return vendor;
    } on DioException catch (e) {
      print("=====================Dio error=========== $e");
      throw DioErrorHandler.toFailure(e);
    } catch (e) {
      print("=====================Unexpected error=========== $e");
      throw UnexpectedFailure("Unexpected error during vendor fetching: $e");
    }
  }

  @override
  Future<List<CategoryModel>> fetchCategories() async {
    try {
      print("=====================featch category==========");
      final result = await dio.get("/categories");
      print("=====================featch  Catrgoty result=========== $result");
      final List<dynamic> data = result.data['categories'];
      print(
        "=====================featch  category result data=========== $data",
      );

      final List<CategoryModel> category = data
          .map((e) => CategoryModel.fromJson(e))
          .toList();
      print(
        "=====================featch category data updated=========== $category",
      );
      return category;
    } on DioException catch (e) {
      print("=====================Dio error=========== $e");
      throw DioErrorHandler.toFailure(e);
    } catch (e) {
      print("=====================Unexpected error=========== $e");
      throw UnexpectedFailure("Unexpected error during vendor fetching: $e");
    }
  }
}
