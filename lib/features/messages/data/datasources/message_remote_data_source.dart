import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:swifttalk_frontend/features/messages/data/models/message.dart';
import 'package:swifttalk_frontend/features/messages/domain/entities/message_entity.dart';

class MessageRemoteDataSource {
  final baseUrl = dotenv.env['API_URL'] ?? '';
  final _storage = const FlutterSecureStorage();

  Future<List<MessageEntity>> fetchMessages(String conversationId) async {
    final token = await _storage.read(key: "token") ?? '';

    final response = await http.get(
      Uri.parse('$baseUrl/messages/$conversationId'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => Message.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load messages');
    }
  }

  Future<void> sendMessage(MessageEntity message) async {}
}
