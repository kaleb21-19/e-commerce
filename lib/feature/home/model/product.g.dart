// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: (json['id'] as num).toInt(),
      vendor_id: (json['vendor_id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
      price: _toDouble(json['price']),
      image: json['image'] as String?,
      category: json['category'] as String?,
      is_available: json['is_available'] as bool,
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vendor_id': instance.vendor_id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'image': instance.image,
      'category': instance.category,
      'is_available': instance.is_available,
    };
