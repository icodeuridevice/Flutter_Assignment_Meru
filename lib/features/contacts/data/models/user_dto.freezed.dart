// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserDto {

 int get id; String get firstName; String get lastName; String get email; String get phone; String? get image; int? get age; String? get gender; String? get birthDate; UserAddressDto? get address; UserCompanyDto? get company;
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDtoCopyWith<UserDto> get copyWith => _$UserDtoCopyWithImpl<UserDto>(this as UserDto, _$identity);

  /// Serializes this UserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.company, _this.company) || other.company == _this.company));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserDto;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.email,_this.phone,_this.image,_this.age,_this.gender,_this.birthDate,_this.address,_this.company);
}

@override
String toString() {
  final _this = this as UserDto;
  return 'UserDto(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, email: ${_this.email}, phone: ${_this.phone}, image: ${_this.image}, age: ${_this.age}, gender: ${_this.gender}, birthDate: ${_this.birthDate}, address: ${_this.address}, company: ${_this.company})';
}


}

/// @nodoc
abstract mixin class $UserDtoCopyWith<$Res>  {
  factory $UserDtoCopyWith(UserDto value, $Res Function(UserDto) _then) = _$UserDtoCopyWithImpl;
@useResult
$Res call({
 int id, String firstName, String lastName, String email, String phone, String? image, int? age, String? gender, String? birthDate, UserAddressDto? address, UserCompanyDto? company
});


$UserAddressDtoCopyWith<$Res>? get address;$UserCompanyDtoCopyWith<$Res>? get company;

}
/// @nodoc
class _$UserDtoCopyWithImpl<$Res>
    implements $UserDtoCopyWith<$Res> {
  _$UserDtoCopyWithImpl(this._self, this._then);

  final UserDto _self;
  final $Res Function(UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? image = freezed,Object? age = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? address = freezed,Object? company = freezed,}) {
  return _then(UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as UserAddressDto?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as UserCompanyDto?,
  ));
}
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $UserAddressDtoCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCompanyDtoCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $UserCompanyDtoCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserDto].
extension UserDtoPatterns on UserDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDto value)  $default,){
final _that = this;
switch (_that) {
case _UserDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String firstName,  String lastName,  String email,  String phone,  String? image,  int? age,  String? gender,  String? birthDate,  UserAddressDto? address,  UserCompanyDto? company)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.phone,_that.image,_that.age,_that.gender,_that.birthDate,_that.address,_that.company);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String firstName,  String lastName,  String email,  String phone,  String? image,  int? age,  String? gender,  String? birthDate,  UserAddressDto? address,  UserCompanyDto? company)  $default,) {final _that = this;
switch (_that) {
case _UserDto():
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.phone,_that.image,_that.age,_that.gender,_that.birthDate,_that.address,_that.company);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String firstName,  String lastName,  String email,  String phone,  String? image,  int? age,  String? gender,  String? birthDate,  UserAddressDto? address,  UserCompanyDto? company)?  $default,) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.phone,_that.image,_that.age,_that.gender,_that.birthDate,_that.address,_that.company);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDto implements UserDto {
  const _UserDto({required this.id, this.firstName = '', this.lastName = '', this.email = '', this.phone = '', this.image, this.age, this.gender, this.birthDate, this.address, this.company});
  factory _UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

@override final  int id;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;
@override final  String? image;
@override final  int? age;
@override final  String? gender;
@override final  String? birthDate;
@override final  UserAddressDto? address;
@override final  UserCompanyDto? company;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDtoCopyWith<_UserDto> get copyWith => __$UserDtoCopyWithImpl<_UserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.image, image) || other.image == image)&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.company, company) || other.company == company));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,email,phone,image,age,gender,birthDate,address,company);
}

@override
String toString() {
    return 'UserDto(id: $id, firstName: $firstName, lastName: $lastName, email: $email, phone: $phone, image: $image, age: $age, gender: $gender, birthDate: $birthDate, address: $address, company: $company)';
}


}

/// @nodoc
abstract mixin class _$UserDtoCopyWith<$Res> implements $UserDtoCopyWith<$Res> {
  factory _$UserDtoCopyWith(_UserDto value, $Res Function(_UserDto) _then) = __$UserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String firstName, String lastName, String email, String phone, String? image, int? age, String? gender, String? birthDate, UserAddressDto? address, UserCompanyDto? company
});


@override $UserAddressDtoCopyWith<$Res>? get address;@override $UserCompanyDtoCopyWith<$Res>? get company;

}
/// @nodoc
class __$UserDtoCopyWithImpl<$Res>
    implements _$UserDtoCopyWith<$Res> {
  __$UserDtoCopyWithImpl(this._self, this._then);

  final _UserDto _self;
  final $Res Function(_UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? image = freezed,Object? age = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? address = freezed,Object? company = freezed,}) {
  return _then(_UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as UserAddressDto?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as UserCompanyDto?,
  ));
}

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $UserAddressDtoCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCompanyDtoCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $UserCompanyDtoCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}


/// @nodoc
mixin _$UserAddressDto {

 String? get address; String? get city; String? get state; String? get postalCode; String? get country;
/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<UserAddressDto> get copyWith => _$UserAddressDtoCopyWithImpl<UserAddressDto>(this as UserAddressDto, _$identity);

  /// Serializes this UserAddressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserAddressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserAddressDto&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.postalCode, _this.postalCode) || other.postalCode == _this.postalCode)&&(identical(other.country, _this.country) || other.country == _this.country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserAddressDto;
  return Object.hash(runtimeType,_this.address,_this.city,_this.state,_this.postalCode,_this.country);
}

@override
String toString() {
  final _this = this as UserAddressDto;
  return 'UserAddressDto(address: ${_this.address}, city: ${_this.city}, state: ${_this.state}, postalCode: ${_this.postalCode}, country: ${_this.country})';
}


}

/// @nodoc
abstract mixin class $UserAddressDtoCopyWith<$Res>  {
  factory $UserAddressDtoCopyWith(UserAddressDto value, $Res Function(UserAddressDto) _then) = _$UserAddressDtoCopyWithImpl;
@useResult
$Res call({
 String? address, String? city, String? state, String? postalCode, String? country
});




}
/// @nodoc
class _$UserAddressDtoCopyWithImpl<$Res>
    implements $UserAddressDtoCopyWith<$Res> {
  _$UserAddressDtoCopyWithImpl(this._self, this._then);

  final UserAddressDto _self;
  final $Res Function(UserAddressDto) _then;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? postalCode = freezed,Object? country = freezed,}) {
  return _then(UserAddressDto(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserAddressDto].
extension UserAddressDtoPatterns on UserAddressDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserAddressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserAddressDto value)  $default,){
final _that = this;
switch (_that) {
case _UserAddressDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserAddressDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? address,  String? city,  String? state,  String? postalCode,  String? country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that.address,_that.city,_that.state,_that.postalCode,_that.country);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? address,  String? city,  String? state,  String? postalCode,  String? country)  $default,) {final _that = this;
switch (_that) {
case _UserAddressDto():
return $default(_that.address,_that.city,_that.state,_that.postalCode,_that.country);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? address,  String? city,  String? state,  String? postalCode,  String? country)?  $default,) {final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that.address,_that.city,_that.state,_that.postalCode,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserAddressDto implements UserAddressDto {
  const _UserAddressDto({this.address, this.city, this.state, this.postalCode, this.country});
  factory _UserAddressDto.fromJson(Map<String, dynamic> json) => _$UserAddressDtoFromJson(json);

@override final  String? address;
@override final  String? city;
@override final  String? state;
@override final  String? postalCode;
@override final  String? country;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserAddressDtoCopyWith<_UserAddressDto> get copyWith => __$UserAddressDtoCopyWithImpl<_UserAddressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserAddressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAddressDto&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,address,city,state,postalCode,country);
}

@override
String toString() {
    return 'UserAddressDto(address: $address, city: $city, state: $state, postalCode: $postalCode, country: $country)';
}


}

/// @nodoc
abstract mixin class _$UserAddressDtoCopyWith<$Res> implements $UserAddressDtoCopyWith<$Res> {
  factory _$UserAddressDtoCopyWith(_UserAddressDto value, $Res Function(_UserAddressDto) _then) = __$UserAddressDtoCopyWithImpl;
@override @useResult
$Res call({
 String? address, String? city, String? state, String? postalCode, String? country
});




}
/// @nodoc
class __$UserAddressDtoCopyWithImpl<$Res>
    implements _$UserAddressDtoCopyWith<$Res> {
  __$UserAddressDtoCopyWithImpl(this._self, this._then);

  final _UserAddressDto _self;
  final $Res Function(_UserAddressDto) _then;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? postalCode = freezed,Object? country = freezed,}) {
  return _then(_UserAddressDto(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UserCompanyDto {

 String? get name; String? get title; String? get department;
/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCompanyDtoCopyWith<UserCompanyDto> get copyWith => _$UserCompanyDtoCopyWithImpl<UserCompanyDto>(this as UserCompanyDto, _$identity);

  /// Serializes this UserCompanyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserCompanyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserCompanyDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.department, _this.department) || other.department == _this.department));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserCompanyDto;
  return Object.hash(runtimeType,_this.name,_this.title,_this.department);
}

@override
String toString() {
  final _this = this as UserCompanyDto;
  return 'UserCompanyDto(name: ${_this.name}, title: ${_this.title}, department: ${_this.department})';
}


}

/// @nodoc
abstract mixin class $UserCompanyDtoCopyWith<$Res>  {
  factory $UserCompanyDtoCopyWith(UserCompanyDto value, $Res Function(UserCompanyDto) _then) = _$UserCompanyDtoCopyWithImpl;
@useResult
$Res call({
 String? name, String? title, String? department
});




}
/// @nodoc
class _$UserCompanyDtoCopyWithImpl<$Res>
    implements $UserCompanyDtoCopyWith<$Res> {
  _$UserCompanyDtoCopyWithImpl(this._self, this._then);

  final UserCompanyDto _self;
  final $Res Function(UserCompanyDto) _then;

/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? title = freezed,Object? department = freezed,}) {
  return _then(UserCompanyDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserCompanyDto].
extension UserCompanyDtoPatterns on UserCompanyDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserCompanyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserCompanyDto value)  $default,){
final _that = this;
switch (_that) {
case _UserCompanyDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserCompanyDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? title,  String? department)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that.name,_that.title,_that.department);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? title,  String? department)  $default,) {final _that = this;
switch (_that) {
case _UserCompanyDto():
return $default(_that.name,_that.title,_that.department);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? title,  String? department)?  $default,) {final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that.name,_that.title,_that.department);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserCompanyDto implements UserCompanyDto {
  const _UserCompanyDto({this.name, this.title, this.department});
  factory _UserCompanyDto.fromJson(Map<String, dynamic> json) => _$UserCompanyDtoFromJson(json);

@override final  String? name;
@override final  String? title;
@override final  String? department;

/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCompanyDtoCopyWith<_UserCompanyDto> get copyWith => __$UserCompanyDtoCopyWithImpl<_UserCompanyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserCompanyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserCompanyDto&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.department, department) || other.department == department));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,title,department);
}

@override
String toString() {
    return 'UserCompanyDto(name: $name, title: $title, department: $department)';
}


}

/// @nodoc
abstract mixin class _$UserCompanyDtoCopyWith<$Res> implements $UserCompanyDtoCopyWith<$Res> {
  factory _$UserCompanyDtoCopyWith(_UserCompanyDto value, $Res Function(_UserCompanyDto) _then) = __$UserCompanyDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? title, String? department
});




}
/// @nodoc
class __$UserCompanyDtoCopyWithImpl<$Res>
    implements _$UserCompanyDtoCopyWith<$Res> {
  __$UserCompanyDtoCopyWithImpl(this._self, this._then);

  final _UserCompanyDto _self;
  final $Res Function(_UserCompanyDto) _then;

/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? title = freezed,Object? department = freezed,}) {
  return _then(_UserCompanyDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UserPageDto {

 List<UserDto> get users; int get total; int get skip; int get limit;
/// Create a copy of UserPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPageDtoCopyWith<UserPageDto> get copyWith => _$UserPageDtoCopyWithImpl<UserPageDto>(this as UserPageDto, _$identity);

  /// Serializes this UserPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserPageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPageDto&&const DeepCollectionEquality().equals(other.users, _this.users)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.skip, _this.skip) || other.skip == _this.skip)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserPageDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.users),_this.total,_this.skip,_this.limit);
}

@override
String toString() {
  final _this = this as UserPageDto;
  return 'UserPageDto(users: ${_this.users}, total: ${_this.total}, skip: ${_this.skip}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $UserPageDtoCopyWith<$Res>  {
  factory $UserPageDtoCopyWith(UserPageDto value, $Res Function(UserPageDto) _then) = _$UserPageDtoCopyWithImpl;
@useResult
$Res call({
 List<UserDto> users, int total, int skip, int limit
});




}
/// @nodoc
class _$UserPageDtoCopyWithImpl<$Res>
    implements $UserPageDtoCopyWith<$Res> {
  _$UserPageDtoCopyWithImpl(this._self, this._then);

  final UserPageDto _self;
  final $Res Function(UserPageDto) _then;

/// Create a copy of UserPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? users = null,Object? total = null,Object? skip = null,Object? limit = null,}) {
  return _then(UserPageDto(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<UserDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPageDto].
extension UserPageDtoPatterns on UserPageDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPageDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPageDto value)  $default,){
final _that = this;
switch (_that) {
case _UserPageDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserPageDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<UserDto> users,  int total,  int skip,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPageDto() when $default != null:
return $default(_that.users,_that.total,_that.skip,_that.limit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<UserDto> users,  int total,  int skip,  int limit)  $default,) {final _that = this;
switch (_that) {
case _UserPageDto():
return $default(_that.users,_that.total,_that.skip,_that.limit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<UserDto> users,  int total,  int skip,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _UserPageDto() when $default != null:
return $default(_that.users,_that.total,_that.skip,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserPageDto implements UserPageDto {
  const _UserPageDto({ List<UserDto> users = const <UserDto>[], this.total = 0, this.skip = 0, this.limit = 0}): _users = users;
  factory _UserPageDto.fromJson(Map<String, dynamic> json) => _$UserPageDtoFromJson(json);

 final  List<UserDto> _users;
@override@JsonKey() List<UserDto> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int skip;
@override@JsonKey() final  int limit;

/// Create a copy of UserPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPageDtoCopyWith<_UserPageDto> get copyWith => __$UserPageDtoCopyWithImpl<_UserPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPageDto&&const DeepCollectionEquality().equals(other.users, _users)&&(identical(other.total, total) || other.total == total)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_users),total,skip,limit);
}

@override
String toString() {
    return 'UserPageDto(users: $users, total: $total, skip: $skip, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$UserPageDtoCopyWith<$Res> implements $UserPageDtoCopyWith<$Res> {
  factory _$UserPageDtoCopyWith(_UserPageDto value, $Res Function(_UserPageDto) _then) = __$UserPageDtoCopyWithImpl;
@override @useResult
$Res call({
 List<UserDto> users, int total, int skip, int limit
});




}
/// @nodoc
class __$UserPageDtoCopyWithImpl<$Res>
    implements _$UserPageDtoCopyWith<$Res> {
  __$UserPageDtoCopyWithImpl(this._self, this._then);

  final _UserPageDto _self;
  final $Res Function(_UserPageDto) _then;

/// Create a copy of UserPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? users = null,Object? total = null,Object? skip = null,Object? limit = null,}) {
  return _then(_UserPageDto(
users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
