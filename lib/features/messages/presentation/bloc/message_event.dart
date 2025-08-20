abstract class MessageEvent {}

class MessageLoadEvent extends MessageEvent {
  final String conversationId;

  MessageLoadEvent(this.conversationId);
}

class MessageSendEvent extends MessageEvent {
  final String conversationId;
  final String content;

  MessageSendEvent(this.conversationId, this.content);
}

class MessageDeleteEvent extends MessageEvent {
  final String messageId;

  MessageDeleteEvent(this.messageId);
}

class MessageReceiveEvent extends MessageEvent {
  final Map<String, dynamic> message;

  MessageReceiveEvent(this.message);
}
