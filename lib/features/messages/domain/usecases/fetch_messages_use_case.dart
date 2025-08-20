import 'package:swifttalk_frontend/features/messages/domain/entities/message_entity.dart';
import 'package:swifttalk_frontend/features/messages/domain/repositories/messages_repository.dart';

class FetchMessagesUseCase {
  final MessagesRepository repository;

  FetchMessagesUseCase({required this.repository});

  Future<List<MessageEntity>> call(String conversationId) async {
    return await repository.fetchMessages(conversationId);
  }
}
