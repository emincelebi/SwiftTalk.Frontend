import 'package:swifttalk_frontend/features/messages/domain/entities/message_entity.dart';

class Message extends MessageEntity {
  // ignore: use_super_parameters
  Message({
    required id,
    required conversationId,
    required senderId,
    required content,
    required createdAt,
  }) : super(
         id: id,
         conversationId: conversationId,
         senderId: senderId,
         content: content,
         createdAt: createdAt,
       );

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      conversationId: json['conversation_id'],
      senderId: json['sender_id'],
      content: json['content'],
      createdAt: json['created_at'],
    );
  }
}
