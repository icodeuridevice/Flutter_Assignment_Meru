import 'package:contacts_manager/features/contacts/data/models/user_dto.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';

extension UserDtoMapper on UserDto {
  Contact toContact({String? localId}) => Contact(
    id: localId ?? 'remote:$id',
    remoteId: id,
    firstName: firstName,
    lastName: lastName,
    email: email,
    phone: phone,
    image: image,
    age: age,
    gender: gender,
    birthDate: birthDate,
    address: address?.address,
    city: address?.city,
    state: address?.state,
    postalCode: address?.postalCode,
    country: address?.country,
    companyName: company?.name,
    companyTitle: company?.title,
    companyDepartment: company?.department,
  );
}
