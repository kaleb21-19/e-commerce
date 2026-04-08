// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryModelImpl _$$CategoryModelImplFromJson(Map<String, dynamic> json) =>
    _$CategoryModelImpl(
      id: (json['id'] as num).toInt(),
      name_en: json['name_en'] as String,
      name_am: json['name_am'] as String,
      slug: json['slug'] as String,
      icon: json['icon'] as String?,
      image: _parseImage(json['image']),
      description: json['description'] as String,
      sort_order: (json['sort_order'] as num).toInt(),
      parent_id: (json['parent_id'] as num?)?.toInt(),
      is_active: _intToBool(json['is_active']),
    );

Map<String, dynamic> _$$CategoryModelImplToJson(_$CategoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.name_en,
      'name_am': instance.name_am,
      'slug': instance.slug,
      'icon': instance.icon,
      'image': instance.image,
      'description': instance.description,
      'sort_order': instance.sort_order,
      'parent_id': instance.parent_id,
      'is_active': instance.is_active,
    };
