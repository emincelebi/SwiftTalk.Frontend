import 'package:swifttalk_frontend/features/contacts/data/datasources/contacts_remote_data_sources.dart';
import 'package:swifttalk_frontend/features/contacts/domain/entities/contact_entity.dart';
import 'package:swifttalk_frontend/features/contacts/domain/repositories/contact_repository.dart';

class ContactRepositoryImpl extends ContactRepository {
  final ContactsRemoteDataSources remoteDataSources;

  ContactRepositoryImpl({required this.remoteDataSources});

  @override
  Future<void> addContact({required String email}) async {
    return await remoteDataSources.addContact(email: email);
  }

  @override
  Future<List<ContactEntity>> getContacts() async {
    return await remoteDataSources.getContacts();
  }
}
