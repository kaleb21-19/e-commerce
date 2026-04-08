import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required int id,
    required String name_en,
    required String name_am,
    required String slug,
    String? icon,
    @JsonKey(fromJson: _parseImage) String? image,
    required String description,
    required int sort_order,
    int? parent_id,
    @JsonKey(fromJson: _intToBool) required bool is_active,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
}

bool _intToBool(dynamic value) {
  return value == 1;
}

String? _parseImage(dynamic imageJson) {
  if (imageJson == null) return null;

  // Handle case where imageJson is already a String (could be URL or JSON string)
  if (imageJson is String) {
    // If it's already a full URL, return as is
    if (imageJson.startsWith('http')) return imageJson;

    // Try to parse it as JSON first
    try {
      final parsed = jsonDecode(imageJson) as Map<String, dynamic>?;
      if (parsed != null) {
        final mainImage = parsed['main'] as String?;
        if (mainImage == null) return null;
        if (mainImage.startsWith('http')) return mainImage;
        return 'https://supermoral-raymond-nonirradiated.ngrok-free.dev/storage/$mainImage';
      }
    } catch (e) {
      // If JSON parsing fails, treat it as a relative path
      return 'https://supermoral-raymond-nonirradiated.ngrok-free.dev/storage/$imageJson';
    }
  }

  // Handle case where imageJson is already a Map
  if (imageJson is Map<String, dynamic>) {
    final mainImage = imageJson['main'] as String?;
    if (mainImage == null) return null;
    if (mainImage.startsWith('http')) return mainImage;
    return 'https://supermoral-raymond-nonirradiated.ngrok-free.dev/storage/$mainImage';
  }

  return null;
}
