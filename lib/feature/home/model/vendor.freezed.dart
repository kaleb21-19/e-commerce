// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Vendor _$VendorFromJson(Map<String, dynamic> json) {
  return _Vendor.fromJson(json);
}

/// @nodoc
mixin _$Vendor {
  int get id => throw _privateConstructorUsedError;
  int get user_id => throw _privateConstructorUsedError;
  String get shop_name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get logo => throw _privateConstructorUsedError;
  String? get cover_image => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  String? get what3words => throw _privateConstructorUsedError;
  bool get is_active => throw _privateConstructorUsedError;
  bool get is_verified => throw _privateConstructorUsedError;
  String? get approved_at => throw _privateConstructorUsedError;
  String? get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;
  Map<String, dynamic>? get user => throw _privateConstructorUsedError;

  /// Serializes this Vendor to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VendorCopyWith<Vendor> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VendorCopyWith<$Res> {
  factory $VendorCopyWith(Vendor value, $Res Function(Vendor) then) =
      _$VendorCopyWithImpl<$Res, Vendor>;
  @useResult
  $Res call({
    int id,
    int user_id,
    String shop_name,
    String? description,
    String? logo,
    String? cover_image,
    String? phone,
    String? address,
    double? latitude,
    double? longitude,
    String? what3words,
    bool is_active,
    bool is_verified,
    String? approved_at,
    String? created_at,
    String? updated_at,
    Map<String, dynamic>? user,
  });
}

/// @nodoc
class _$VendorCopyWithImpl<$Res, $Val extends Vendor>
    implements $VendorCopyWith<$Res> {
  _$VendorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? shop_name = null,
    Object? description = freezed,
    Object? logo = freezed,
    Object? cover_image = freezed,
    Object? phone = freezed,
    Object? address = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? what3words = freezed,
    Object? is_active = null,
    Object? is_verified = null,
    Object? approved_at = freezed,
    Object? created_at = freezed,
    Object? updated_at = freezed,
    Object? user = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as int,
            shop_name: null == shop_name
                ? _value.shop_name
                : shop_name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            logo: freezed == logo
                ? _value.logo
                : logo // ignore: cast_nullable_to_non_nullable
                      as String?,
            cover_image: freezed == cover_image
                ? _value.cover_image
                : cover_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            what3words: freezed == what3words
                ? _value.what3words
                : what3words // ignore: cast_nullable_to_non_nullable
                      as String?,
            is_active: null == is_active
                ? _value.is_active
                : is_active // ignore: cast_nullable_to_non_nullable
                      as bool,
            is_verified: null == is_verified
                ? _value.is_verified
                : is_verified // ignore: cast_nullable_to_non_nullable
                      as bool,
            approved_at: freezed == approved_at
                ? _value.approved_at
                : approved_at // ignore: cast_nullable_to_non_nullable
                      as String?,
            created_at: freezed == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String?,
            updated_at: freezed == updated_at
                ? _value.updated_at
                : updated_at // ignore: cast_nullable_to_non_nullable
                      as String?,
            user: freezed == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VendorImplCopyWith<$Res> implements $VendorCopyWith<$Res> {
  factory _$$VendorImplCopyWith(
    _$VendorImpl value,
    $Res Function(_$VendorImpl) then,
  ) = __$$VendorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int user_id,
    String shop_name,
    String? description,
    String? logo,
    String? cover_image,
    String? phone,
    String? address,
    double? latitude,
    double? longitude,
    String? what3words,
    bool is_active,
    bool is_verified,
    String? approved_at,
    String? created_at,
    String? updated_at,
    Map<String, dynamic>? user,
  });
}

/// @nodoc
class __$$VendorImplCopyWithImpl<$Res>
    extends _$VendorCopyWithImpl<$Res, _$VendorImpl>
    implements _$$VendorImplCopyWith<$Res> {
  __$$VendorImplCopyWithImpl(
    _$VendorImpl _value,
    $Res Function(_$VendorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? shop_name = null,
    Object? description = freezed,
    Object? logo = freezed,
    Object? cover_image = freezed,
    Object? phone = freezed,
    Object? address = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? what3words = freezed,
    Object? is_active = null,
    Object? is_verified = null,
    Object? approved_at = freezed,
    Object? created_at = freezed,
    Object? updated_at = freezed,
    Object? user = freezed,
  }) {
    return _then(
      _$VendorImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as int,
        shop_name: null == shop_name
            ? _value.shop_name
            : shop_name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        logo: freezed == logo
            ? _value.logo
            : logo // ignore: cast_nullable_to_non_nullable
                  as String?,
        cover_image: freezed == cover_image
            ? _value.cover_image
            : cover_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        what3words: freezed == what3words
            ? _value.what3words
            : what3words // ignore: cast_nullable_to_non_nullable
                  as String?,
        is_active: null == is_active
            ? _value.is_active
            : is_active // ignore: cast_nullable_to_non_nullable
                  as bool,
        is_verified: null == is_verified
            ? _value.is_verified
            : is_verified // ignore: cast_nullable_to_non_nullable
                  as bool,
        approved_at: freezed == approved_at
            ? _value.approved_at
            : approved_at // ignore: cast_nullable_to_non_nullable
                  as String?,
        created_at: freezed == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String?,
        updated_at: freezed == updated_at
            ? _value.updated_at
            : updated_at // ignore: cast_nullable_to_non_nullable
                  as String?,
        user: freezed == user
            ? _value._user
            : user // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VendorImpl implements _Vendor {
  const _$VendorImpl({
    required this.id,
    required this.user_id,
    required this.shop_name,
    this.description,
    this.logo,
    this.cover_image,
    this.phone,
    this.address,
    this.latitude,
    this.longitude,
    this.what3words,
    required this.is_active,
    required this.is_verified,
    this.approved_at,
    this.created_at,
    this.updated_at,
    final Map<String, dynamic>? user,
  }) : _user = user;

  factory _$VendorImpl.fromJson(Map<String, dynamic> json) =>
      _$$VendorImplFromJson(json);

  @override
  final int id;
  @override
  final int user_id;
  @override
  final String shop_name;
  @override
  final String? description;
  @override
  final String? logo;
  @override
  final String? cover_image;
  @override
  final String? phone;
  @override
  final String? address;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final String? what3words;
  @override
  final bool is_active;
  @override
  final bool is_verified;
  @override
  final String? approved_at;
  @override
  final String? created_at;
  @override
  final String? updated_at;
  final Map<String, dynamic>? _user;
  @override
  Map<String, dynamic>? get user {
    final value = _user;
    if (value == null) return null;
    if (_user is EqualUnmodifiableMapView) return _user;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'Vendor(id: $id, user_id: $user_id, shop_name: $shop_name, description: $description, logo: $logo, cover_image: $cover_image, phone: $phone, address: $address, latitude: $latitude, longitude: $longitude, what3words: $what3words, is_active: $is_active, is_verified: $is_verified, approved_at: $approved_at, created_at: $created_at, updated_at: $updated_at, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VendorImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.shop_name, shop_name) ||
                other.shop_name == shop_name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.logo, logo) || other.logo == logo) &&
            (identical(other.cover_image, cover_image) ||
                other.cover_image == cover_image) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.what3words, what3words) ||
                other.what3words == what3words) &&
            (identical(other.is_active, is_active) ||
                other.is_active == is_active) &&
            (identical(other.is_verified, is_verified) ||
                other.is_verified == is_verified) &&
            (identical(other.approved_at, approved_at) ||
                other.approved_at == approved_at) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.updated_at, updated_at) ||
                other.updated_at == updated_at) &&
            const DeepCollectionEquality().equals(other._user, _user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    user_id,
    shop_name,
    description,
    logo,
    cover_image,
    phone,
    address,
    latitude,
    longitude,
    what3words,
    is_active,
    is_verified,
    approved_at,
    created_at,
    updated_at,
    const DeepCollectionEquality().hash(_user),
  );

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VendorImplCopyWith<_$VendorImpl> get copyWith =>
      __$$VendorImplCopyWithImpl<_$VendorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VendorImplToJson(this);
  }
}

abstract class _Vendor implements Vendor {
  const factory _Vendor({
    required final int id,
    required final int user_id,
    required final String shop_name,
    final String? description,
    final String? logo,
    final String? cover_image,
    final String? phone,
    final String? address,
    final double? latitude,
    final double? longitude,
    final String? what3words,
    required final bool is_active,
    required final bool is_verified,
    final String? approved_at,
    final String? created_at,
    final String? updated_at,
    final Map<String, dynamic>? user,
  }) = _$VendorImpl;

  factory _Vendor.fromJson(Map<String, dynamic> json) = _$VendorImpl.fromJson;

  @override
  int get id;
  @override
  int get user_id;
  @override
  String get shop_name;
  @override
  String? get description;
  @override
  String? get logo;
  @override
  String? get cover_image;
  @override
  String? get phone;
  @override
  String? get address;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  String? get what3words;
  @override
  bool get is_active;
  @override
  bool get is_verified;
  @override
  String? get approved_at;
  @override
  String? get created_at;
  @override
  String? get updated_at;
  @override
  Map<String, dynamic>? get user;

  /// Create a copy of Vendor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VendorImplCopyWith<_$VendorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
