import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
class Product with _$Product {
  const factory Product({
    required int id,
    required int vendor_id,
    required String name,
    String? description,

    @JsonKey(fromJson: _toDouble) required double price,

    String? image,
    String? category,
    required bool is_available,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

double _toDouble(dynamic value) {
  if (value is int) return value.toDouble();
  if (value is double) return value;
  return double.parse(value.toString());
}
