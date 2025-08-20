import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// ignore: library_prefixes
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  static final SocketService _instance = SocketService._internal();
  final baseUrl = dotenv.env['API_URL'] ?? '';
  factory SocketService() {
    return _instance;
  }

  late IO.Socket _socket;
  final _storage = const FlutterSecureStorage();

  SocketService._internal() {
    initializeSocket();
  }

  Future<void> initializeSocket() async {
    String token = await _storage.read(key: 'token') ?? '';
    _socket = IO.io(
      baseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setExtraHeaders({'Authorization': 'Bearer $token'})
          .build(),
    );

    _socket.connect();

    _socket.onConnect((_) {
      print('Socket connected ${_socket.id}');
    });

    _socket.onDisconnect((_) {
      print('Socket disconnected');
    });
  }

  IO.Socket get socket => _socket;
}
