import 'dart:convert';

import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';

extension ContactPayload on Contact {
  Map<String, Object?> toApiValues() => {
    'firstName': firstName,
    'lastName': lastName,
    'email': email,
    'phone': phone,
    if (image != null) 'image': image,
    if (age != null) 'age': age,
    if (gender != null) 'gender': gender,
    if (birthDate != null) 'birthDate': birthDate,
    if (address != null || city != null || state != null || country != null)
      'address': {
        if (address != null) 'address': address,
        if (city != null) 'city': city,
        if (state != null) 'state': state,
        if (postalCode != null) 'postalCode': postalCode,
        if (country != null) 'country': country,
      },
    if (companyName != null ||
        companyTitle != null ||
        companyDepartment != null)
      'company': {
        if (companyName != null) 'name': companyName,
        if (companyTitle != null) 'title': companyTitle,
        if (companyDepartment != null) 'department': companyDepartment,
      },
  };
}

String encodeContactPayload(Contact contact) =>
    jsonEncode(contact.toApiValues());

Map<String, Object?> decodeContactPayload(String payload) =>
    (jsonDecode(payload) as Map<String, dynamic>).cast<String, Object?>();
