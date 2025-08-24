import 'package:swifttalk_frontend/features/contacts/domain/entities/contact_entity.dart';

abstract class ContactRepository {
  Future<void> addContact({required String email});
  Future<List<ContactEntity>> getContacts();
}
