import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor.freezed.dart';
part 'vendor.g.dart';

@freezed
class Vendor with _$Vendor {
  const factory Vendor({
    required int id,
    required int user_id,
    required String shop_name,
    String? description,
    String? logo,
    String? cover_image,
    String? phone,
    String? address,
    double? latitude,
    double? longitude,
    String? what3words,
    required bool is_active,
    required bool is_verified,
    String? approved_at,
    String? created_at,
    String? updated_at,
    Map<String, dynamic>? user,
  }) = _Vendor;

  factory Vendor.fromJson(Map<String, dynamic> json) => _$VendorFromJson(json);
}
