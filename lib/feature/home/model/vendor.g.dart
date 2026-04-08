// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VendorImpl _$$VendorImplFromJson(Map<String, dynamic> json) => _$VendorImpl(
  id: (json['id'] as num).toInt(),
  user_id: (json['user_id'] as num).toInt(),
  shop_name: json['shop_name'] as String,
  description: json['description'] as String?,
  logo: json['logo'] as String?,
  cover_image: json['cover_image'] as String?,
  phone: json['phone'] as String?,
  address: json['address'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  what3words: json['what3words'] as String?,
  is_active: json['is_active'] as bool,
  is_verified: json['is_verified'] as bool,
  approved_at: json['approved_at'] as String?,
  created_at: json['created_at'] as String?,
  updated_at: json['updated_at'] as String?,
  user: json['user'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$VendorImplToJson(_$VendorImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'shop_name': instance.shop_name,
      'description': instance.description,
      'logo': instance.logo,
      'cover_image': instance.cover_image,
      'phone': instance.phone,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'what3words': instance.what3words,
      'is_active': instance.is_active,
      'is_verified': instance.is_verified,
      'approved_at': instance.approved_at,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'user': instance.user,
    };
