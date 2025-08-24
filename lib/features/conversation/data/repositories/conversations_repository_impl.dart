import 'package:swifttalk_frontend/features/conversation/data/datasources/conversations_remote_data_source.dart';
import 'package:swifttalk_frontend/features/conversation/data/models/conversation_model.dart';
import 'package:swifttalk_frontend/features/conversation/domain/repositories/conversation_repository.dart';

class ConversationsRepositoryImpl implements ConversationRepository {
  final ConversationsRemoteDataSource conversationsRemoteDataSource;

  ConversationsRepositoryImpl({required this.conversationsRemoteDataSource});

  @override
  Future<List<ConversationModel>> fetchConversations() async {
    return await conversationsRemoteDataSource.fetchConversaions();
  }

  @override
  Future<String> checkOrCreateConversation({required String contactId}) async {
    return await conversationsRemoteDataSource.checkOrCreateConversation(
      contactId: contactId,
    );
  }
}
