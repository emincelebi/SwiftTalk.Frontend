import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:swifttalk_frontend/features/conversation/data/models/conversation_model.dart';

class ConversationsRemoteDataSource {
  final baseUrl = dotenv.env['API_URL'] ?? '';
  final _storage = const FlutterSecureStorage();

  Future<List<ConversationModel>> fetchConversaions() async {
    String token = await _storage.read(key: 'token') ?? '';
    final response = await http.get(
      Uri.parse('$baseUrl/conversations/'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List result = decoded is List ? decoded : decoded['conversations'];
      return result.map((json) => ConversationModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load conversations');
    }
  }
}
