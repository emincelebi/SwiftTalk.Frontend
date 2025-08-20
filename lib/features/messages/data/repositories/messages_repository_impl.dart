import 'package:swifttalk_frontend/features/messages/data/datasources/message_remote_data_source.dart';
import 'package:swifttalk_frontend/features/messages/domain/entities/message_entity.dart';
import 'package:swifttalk_frontend/features/messages/domain/repositories/messages_repository.dart';

class MessagesRepositoryImpl extends MessagesRepository {
  final MessageRemoteDataSource messageRemoteDataSource;

  MessagesRepositoryImpl({required this.messageRemoteDataSource});

  @override
  Future<List<MessageEntity>> fetchMessages(String conversationId) async {
    return await messageRemoteDataSource.fetchMessages(conversationId);
  }

  @override
  Future<void> sendMessage(MessageEntity message) async {
    return await messageRemoteDataSource.sendMessage(message);
  }
}
