// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Contact {

 String get id; int? get remoteId; String get firstName; String get lastName; String get email; String get phone; String? get image; int? get age; String? get gender; String? get birthDate; String? get address; String? get city; String? get state; String? get postalCode; String? get country; String? get companyName; String? get companyTitle; String? get companyDepartment; SyncStatus get syncStatus;
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCopyWith<Contact> get copyWith => _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Contact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.remoteId, _this.remoteId) || other.remoteId == _this.remoteId)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.postalCode, _this.postalCode) || other.postalCode == _this.postalCode)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.companyTitle, _this.companyTitle) || other.companyTitle == _this.companyTitle)&&(identical(other.companyDepartment, _this.companyDepartment) || other.companyDepartment == _this.companyDepartment)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus));
}


@override
int get hashCode {
  final _this = this as Contact;
  return Object.hashAll([runtimeType,_this.id,_this.remoteId,_this.firstName,_this.lastName,_this.email,_this.phone,_this.image,_this.age,_this.gender,_this.birthDate,_this.address,_this.city,_this.state,_this.postalCode,_this.country,_this.companyName,_this.companyTitle,_this.companyDepartment,_this.syncStatus]);
}

@override
String toString() {
  final _this = this as Contact;
  return 'Contact(id: ${_this.id}, remoteId: ${_this.remoteId}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, email: ${_this.email}, phone: ${_this.phone}, image: ${_this.image}, age: ${_this.age}, gender: ${_this.gender}, birthDate: ${_this.birthDate}, address: ${_this.address}, city: ${_this.city}, state: ${_this.state}, postalCode: ${_this.postalCode}, country: ${_this.country}, companyName: ${_this.companyName}, companyTitle: ${_this.companyTitle}, companyDepartment: ${_this.companyDepartment}, syncStatus: ${_this.syncStatus})';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
 String id, int? remoteId, String firstName, String lastName, String email, String phone, String? image, int? age, String? gender, String? birthDate, String? address, String? city, String? state, String? postalCode, String? country, String? companyName, String? companyTitle, String? companyDepartment, SyncStatus syncStatus
});




}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? remoteId = freezed,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? image = freezed,Object? age = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? postalCode = freezed,Object? country = freezed,Object? companyName = freezed,Object? companyTitle = freezed,Object? companyDepartment = freezed,Object? syncStatus = null,}) {
  return _then(Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as int?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,companyTitle: freezed == companyTitle ? _self.companyTitle : companyTitle // ignore: cast_nullable_to_non_nullable
as String?,companyDepartment: freezed == companyDepartment ? _self.companyDepartment : companyDepartment // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contact value)  $default,){
final _that = this;
switch (_that) {
case _Contact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contact value)?  $default,){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int? remoteId,  String firstName,  String lastName,  String email,  String phone,  String? image,  int? age,  String? gender,  String? birthDate,  String? address,  String? city,  String? state,  String? postalCode,  String? country,  String? companyName,  String? companyTitle,  String? companyDepartment,  SyncStatus syncStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.remoteId,_that.firstName,_that.lastName,_that.email,_that.phone,_that.image,_that.age,_that.gender,_that.birthDate,_that.address,_that.city,_that.state,_that.postalCode,_that.country,_that.companyName,_that.companyTitle,_that.companyDepartment,_that.syncStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int? remoteId,  String firstName,  String lastName,  String email,  String phone,  String? image,  int? age,  String? gender,  String? birthDate,  String? address,  String? city,  String? state,  String? postalCode,  String? country,  String? companyName,  String? companyTitle,  String? companyDepartment,  SyncStatus syncStatus)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.id,_that.remoteId,_that.firstName,_that.lastName,_that.email,_that.phone,_that.image,_that.age,_that.gender,_that.birthDate,_that.address,_that.city,_that.state,_that.postalCode,_that.country,_that.companyName,_that.companyTitle,_that.companyDepartment,_that.syncStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int? remoteId,  String firstName,  String lastName,  String email,  String phone,  String? image,  int? age,  String? gender,  String? birthDate,  String? address,  String? city,  String? state,  String? postalCode,  String? country,  String? companyName,  String? companyTitle,  String? companyDepartment,  SyncStatus syncStatus)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.remoteId,_that.firstName,_that.lastName,_that.email,_that.phone,_that.image,_that.age,_that.gender,_that.birthDate,_that.address,_that.city,_that.state,_that.postalCode,_that.country,_that.companyName,_that.companyTitle,_that.companyDepartment,_that.syncStatus);case _:
  return null;

}
}

}

/// @nodoc


class _Contact extends Contact {
  const _Contact({required this.id, this.remoteId, this.firstName = '', this.lastName = '', this.email = '', this.phone = '', this.image, this.age, this.gender, this.birthDate, this.address, this.city, this.state, this.postalCode, this.country, this.companyName, this.companyTitle, this.companyDepartment, this.syncStatus = SyncStatus.synced}): super._();
  

@override final  String id;
@override final  int? remoteId;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;
@override final  String? image;
@override final  int? age;
@override final  String? gender;
@override final  String? birthDate;
@override final  String? address;
@override final  String? city;
@override final  String? state;
@override final  String? postalCode;
@override final  String? country;
@override final  String? companyName;
@override final  String? companyTitle;
@override final  String? companyDepartment;
@override@JsonKey() final  SyncStatus syncStatus;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCopyWith<_Contact> get copyWith => __$ContactCopyWithImpl<_Contact>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.id, id) || other.id == id)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.image, image) || other.image == image)&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.country, country) || other.country == country)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.companyTitle, companyTitle) || other.companyTitle == companyTitle)&&(identical(other.companyDepartment, companyDepartment) || other.companyDepartment == companyDepartment)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,remoteId,firstName,lastName,email,phone,image,age,gender,birthDate,address,city,state,postalCode,country,companyName,companyTitle,companyDepartment,syncStatus]);
}

@override
String toString() {
    return 'Contact(id: $id, remoteId: $remoteId, firstName: $firstName, lastName: $lastName, email: $email, phone: $phone, image: $image, age: $age, gender: $gender, birthDate: $birthDate, address: $address, city: $city, state: $state, postalCode: $postalCode, country: $country, companyName: $companyName, companyTitle: $companyTitle, companyDepartment: $companyDepartment, syncStatus: $syncStatus)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
 String id, int? remoteId, String firstName, String lastName, String email, String phone, String? image, int? age, String? gender, String? birthDate, String? address, String? city, String? state, String? postalCode, String? country, String? companyName, String? companyTitle, String? companyDepartment, SyncStatus syncStatus
});




}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? remoteId = freezed,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? image = freezed,Object? age = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? postalCode = freezed,Object? country = freezed,Object? companyName = freezed,Object? companyTitle = freezed,Object? companyDepartment = freezed,Object? syncStatus = null,}) {
  return _then(_Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as int?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,companyTitle: freezed == companyTitle ? _self.companyTitle : companyTitle // ignore: cast_nullable_to_non_nullable
as String?,companyDepartment: freezed == companyDepartment ? _self.companyDepartment : companyDepartment // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,
  ));
}


}

// dart format on
