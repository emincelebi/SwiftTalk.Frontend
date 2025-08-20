import 'package:swifttalk_frontend/features/messages/domain/entities/message_entity.dart';

abstract class MessageState {}

class MessageInitial extends MessageState {}

class MessageLoading extends MessageState {}

class MessageLoaded extends MessageState {
  final List<MessageEntity> messages;

  MessageLoaded({required this.messages});
}

class MessageError extends MessageState {
  final String message;

  MessageError({required this.message});
}
