import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:swifttalk_frontend/features/contacts/data/models/contact.dart';

class ContactsRemoteDataSources {
  final String baseUrl = dotenv.env['API_URL'] ?? '';
  final _storage = const FlutterSecureStorage();

  Future<List<Contact>> getContacts() async {
    String token = await _storage.read(key: 'token') ?? '';
    print("Token: $token");
    print("Base URL: $baseUrl");
    final response = await http.get(
      Uri.parse('$baseUrl/contacts'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Contact.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load contacts');
    }
  }

  Future<void> addContact({required String email}) async {
    String token = await _storage.read(key: 'token') ?? '';
    print("Token: $token");
    print("Base URL: $baseUrl");
    final response = await http.post(
      Uri.parse('$baseUrl/contacts'),
      body: jsonEncode({'contactEmail': email}),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    print("Response status: ${response.statusCode}");
    print("Response body: ${response.body}");
    if (response.statusCode != 201) {
      throw Exception('Failed to add contact');
    }
  }
}
