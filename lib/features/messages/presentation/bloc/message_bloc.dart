import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:swifttalk_frontend/core/socket_service.dart';
import 'package:swifttalk_frontend/features/messages/domain/entities/message_entity.dart';
import 'package:swifttalk_frontend/features/messages/domain/usecases/fetch_messages_use_case.dart';
import 'package:swifttalk_frontend/features/messages/presentation/bloc/message_event.dart';
import 'package:swifttalk_frontend/features/messages/presentation/bloc/message_state.dart';

class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final FetchMessagesUseCase fetchMessagesUseCase;
  final SocketService _socketService = SocketService();
  final List<MessageEntity> _messages = [];
  final _storage = const FlutterSecureStorage();

  MessageBloc({required this.fetchMessagesUseCase}) : super(MessageLoading()) {
    on<MessageLoadEvent>(_onLoadMessages);
    on<MessageSendEvent>(_onSendMessage);
    on<MessageReceiveEvent>(_onReceiveMessage);
  }

  Future<void> _onLoadMessages(
    MessageLoadEvent event,
    Emitter<MessageState> emit,
  ) async {
    emit(MessageLoading());
    try {
      final messages = await fetchMessagesUseCase(event.conversationId);
      _messages.clear();
      _messages.addAll(messages);
      emit(MessageLoaded(messages: List.from(_messages)));

      _socketService.socket.off('newMessage');

      _socketService.socket.emit('joinConversation', event.conversationId);
      _socketService.socket.on('newMessage', (data) {
        add(MessageReceiveEvent(data));
      });
    } catch (e) {
      emit(MessageError(message: e.toString()));
    }
  }

  Future<void> _onSendMessage(
    MessageSendEvent event,
    Emitter<MessageState> emit,
  ) async {
    String userId = await _storage.read(key: 'userId') ?? '';
    final newMessage = {
      'conversationId': event.conversationId,
      'senderId': userId,
      'content': event.content,
    };
    _socketService.socket.emit('sendMessage', newMessage);
  }

  Future<void> _onReceiveMessage(
    MessageReceiveEvent event,
    Emitter<MessageState> emit,
  ) async {
    final message = MessageEntity(
      id: event.message['id'],
      conversationId: event.message['conversation_id'],
      senderId: event.message['sender_id'],
      content: event.message['content'],
      createdAt: event.message['created_at'],
    );

    _messages.add(message);
    emit(MessageLoaded(messages: _messages));
  }
}
