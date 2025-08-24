import 'package:swifttalk_frontend/features/contacts/domain/entities/contact_entity.dart';

class Contact extends ContactEntity {
  Contact({required super.id, required super.username, required super.email});

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['contact_id'],
      username: json['username'],
      email: json['email'],
    );
  }
}
