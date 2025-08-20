import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swifttalk_frontend/core/socket_service.dart';
import 'package:swifttalk_frontend/features/conversation/domain/usecases/fetch_conversation_use_case.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/bloc/conversations_event.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/bloc/conversations_state.dart';

class ConversationsBloc extends Bloc<ConversationsEvent, ConversationsState> {
  final FetchConversationUseCase fetchConversationsUseCase;
  final SocketService _socketService = SocketService();

  ConversationsBloc({required this.fetchConversationsUseCase})
    : super(ConversationsInitial()) {
    on<FetchConversations>(_onFetchConversations);
    _initializeSocket();
  }

  void _initializeSocket() {
    try {
      _socketService.socket.on('conversationUpdated', _onConversationUpdate);
    } catch (e) {
      print("Error initializing socket: $e");
    }
  }

  void _onConversationUpdate(data) {
    add(FetchConversations());
  }

  Future<void> _onFetchConversations(
    FetchConversations event,
    Emitter<ConversationsState> emit,
  ) async {
    emit(ConversationsLoading());
    try {
      final conversations = await fetchConversationsUseCase();
      emit(ConversationsLoaded(conversations));
    } catch (e) {
      emit(ConversationsError(e.toString()));
    }
  }
}
