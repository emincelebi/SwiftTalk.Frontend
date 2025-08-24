import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:swifttalk_frontend/features/messages/presentation/bloc/message_bloc.dart';
import 'package:swifttalk_frontend/features/messages/presentation/bloc/message_event.dart';
import 'package:swifttalk_frontend/features/messages/presentation/bloc/message_state.dart';

class MessagePage extends StatefulWidget {
  final String conversationId;
  final String userName;
  const MessagePage({
    super.key,
    required this.conversationId,
    required this.userName,
  });

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final TextEditingController _messageController = TextEditingController();
  final _storage = const FlutterSecureStorage();
  String userId = '';

  @override
  void initState() {
    super.initState();

    BlocProvider.of<MessageBloc>(
      context,
    ).add(MessageLoadEvent(widget.conversationId));
    _fetchUserId();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final content = _messageController.text.trim();
    if (content.isNotEmpty) {
      BlocProvider.of<MessageBloc>(
        context,
      ).add(MessageSendEvent(widget.conversationId, content));
      _messageController.clear();
    }
  }

  _fetchUserId() async {
    String? userid = await _storage.read(key: 'userId');
    setState(() {
      userId = userid ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ClipOval(
              child: Image.network(
                'https://picsum.photos/200/300',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),
            Text(
              widget.userName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Search button action
            },
            icon: const Icon(Icons.search, size: 30),
          ),
          IconButton(
            onPressed: () {
              // Profile button action
            },
            icon: const Icon(Icons.more_vert, size: 30),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<MessageBloc, MessageState>(
              builder: (context, state) {
                if (state is MessageLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is MessageLoaded) {
                  return ListView.builder(
                    itemCount: state.messages.length,
                    itemBuilder: (context, index) {
                      final message = state.messages[index];
                      return message.senderId == userId
                          ? _buildSentMessages(context, message.content)
                          : _buildReceviedMessages(context, message.content);
                    },
                  );
                } else if (state is MessageError) {
                  return Center(child: Text(state.message));
                }
                return Center(
                  child: Text(
                    'No messages yet',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                );
              },
            ),
          ),
          _buildMessageInput(context),
        ],
      ),
    );
  }

  Widget _buildReceviedMessages(BuildContext context, String message) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ),
    );
  }

  Widget _buildSentMessages(BuildContext context, String message) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ),
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0, left: 8, right: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: const Icon(Icons.attach_file, size: 30),
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Type a message',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
          BlocConsumer<MessageBloc, MessageState>(
            builder: (context, state) {
              print(state);
              if (state is MessageLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return IconButton(
                onPressed: _sendMessage,
                icon: const Icon(Icons.send, size: 30),
              );
            },
            listener: (context, state) {
              if (state is MessageError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
        ],
      ),
    );
  }
}
