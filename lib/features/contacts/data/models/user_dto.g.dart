// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String? ?? '',
  lastName: json['lastName'] as String? ?? '',
  email: json['email'] as String? ?? '',
  phone: json['phone'] as String? ?? '',
  image: json['image'] as String?,
  age: (json['age'] as num?)?.toInt(),
  gender: json['gender'] as String?,
  birthDate: json['birthDate'] as String?,
  address: json['address'] == null
      ? null
      : UserAddressDto.fromJson(json['address'] as Map<String, dynamic>),
  company: json['company'] == null
      ? null
      : UserCompanyDto.fromJson(json['company'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'email': instance.email,
  'phone': instance.phone,
  'image': instance.image,
  'age': instance.age,
  'gender': instance.gender,
  'birthDate': instance.birthDate,
  'address': instance.address,
  'company': instance.company,
};

_UserAddressDto _$UserAddressDtoFromJson(Map<String, dynamic> json) =>
    _UserAddressDto(
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      postalCode: json['postalCode'] as String?,
      country: json['country'] as String?,
    );

Map<String, dynamic> _$UserAddressDtoToJson(_UserAddressDto instance) =>
    <String, dynamic>{
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'postalCode': instance.postalCode,
      'country': instance.country,
    };

_UserCompanyDto _$UserCompanyDtoFromJson(Map<String, dynamic> json) =>
    _UserCompanyDto(
      name: json['name'] as String?,
      title: json['title'] as String?,
      department: json['department'] as String?,
    );

Map<String, dynamic> _$UserCompanyDtoToJson(_UserCompanyDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'title': instance.title,
      'department': instance.department,
    };

_UserPageDto _$UserPageDtoFromJson(Map<String, dynamic> json) => _UserPageDto(
  users:
      (json['users'] as List<dynamic>?)
          ?.map((e) => UserDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <UserDto>[],
  total: (json['total'] as num?)?.toInt() ?? 0,
  skip: (json['skip'] as num?)?.toInt() ?? 0,
  limit: (json['limit'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UserPageDtoToJson(_UserPageDto instance) =>
    <String, dynamic>{
      'users': instance.users,
      'total': instance.total,
      'skip': instance.skip,
      'limit': instance.limit,
    };
