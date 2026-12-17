import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact.freezed.dart';

enum SyncStatus { synced, pending, failed }

@freezed
abstract class Contact with _$Contact {
  const Contact._();

  const factory Contact({
    required String id,
    int? remoteId,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String phone,
    String? image,
    int? age,
    String? gender,
    String? birthDate,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    String? companyName,
    String? companyTitle,
    String? companyDepartment,
    @Default(SyncStatus.synced) SyncStatus syncStatus,
  }) = _Contact;

  String get fullName => '$firstName $lastName'.trim();
}
