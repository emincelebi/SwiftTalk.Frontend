import 'package:swifttalk_frontend/features/contacts/domain/entities/contact_entity.dart';
import 'package:swifttalk_frontend/features/contacts/domain/repositories/contact_repository.dart';

class GetContactsUseCase {
  final ContactRepository repository;

  GetContactsUseCase({required this.repository});

  Future<List<ContactEntity>> call() async {
    return await repository.getContacts();
  }
}
