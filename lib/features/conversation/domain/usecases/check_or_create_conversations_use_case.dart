import 'package:swifttalk_frontend/features/conversation/domain/repositories/conversation_repository.dart';

class CheckOrCreateConversationsUseCase {
  final ConversationRepository repository;

  CheckOrCreateConversationsUseCase({required this.repository});

  Future<String> call({required String contactId}) async {
    return await repository.checkOrCreateConversation(contactId: contactId);
  }
}
