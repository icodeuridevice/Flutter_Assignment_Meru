import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String phone,
    String? image,
    int? age,
    String? gender,
    String? birthDate,
    UserAddressDto? address,
    UserCompanyDto? company,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

@freezed
abstract class UserAddressDto with _$UserAddressDto {
  const factory UserAddressDto({
    String? address,
    String? city,
    String? state,
    String? postalCode,
    String? country,
  }) = _UserAddressDto;

  factory UserAddressDto.fromJson(Map<String, dynamic> json) =>
      _$UserAddressDtoFromJson(json);
}

@freezed
abstract class UserCompanyDto with _$UserCompanyDto {
  const factory UserCompanyDto({
    String? name,
    String? title,
    String? department,
  }) = _UserCompanyDto;

  factory UserCompanyDto.fromJson(Map<String, dynamic> json) =>
      _$UserCompanyDtoFromJson(json);
}

@freezed
abstract class UserPageDto with _$UserPageDto {
  const factory UserPageDto({
    @Default(<UserDto>[]) List<UserDto> users,
    @Default(0) int total,
    @Default(0) int skip,
    @Default(0) int limit,
  }) = _UserPageDto;

  factory UserPageDto.fromJson(Map<String, dynamic> json) =>
      _$UserPageDtoFromJson(json);
}
