import 'package:swifttalk_frontend/features/conversation/domain/entities/conversation_entity.dart';
import 'package:swifttalk_frontend/features/conversation/domain/repositories/conversation_repository.dart';

class FetchConversationUseCase {
  final ConversationRepository conversationRepository;
  FetchConversationUseCase({required this.conversationRepository});

  Future<List<ConversationEntity>> call() async {
    return await conversationRepository.fetchConversations();
  }
}
